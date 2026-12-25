<#
  自动更新前的安全校验脚本 (不通过则以非 0 退出码中止, 阻止推送)
  1. 校验所有托管的 Surge / Clash 规则集均存在且非空
  2. 校验与上次提交 (HEAD) 相比, 单个规则集条数未异常暴跌 (>40%)
  3. 校验核心域名分流断言全部命中预期策略组
#>
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$utf8 = New-Object System.Text.UTF8Encoding($false)

$expected = @(
    'Reject', 'DouYin', 'TikTok', 'YouTube', 'AI', 'Proxy', 'Porn',
    'GlobalMedia', 'Music', 'Telegram', 'Apple', 'Game',
    'Speedtest', 'Finance', 'Microsoft', 'Google',
    'Block', 'Usenet', 'PrivateTracker', 'China', 'Direct',
    'ChinaMax_Domain', 'ASN.China'
)

$errors = New-Object System.Collections.Generic.List[string]

# 1. 文件存在性 & 非空 & 条数防暴跌校验
foreach ($name in $expected) {
    $sPath = Join-Path $root "Rule/Surge/$name/$name.list"
    $cPath = Join-Path $root "Rule/Clash/$name/$name.yaml"
    if (-not (Test-Path $sPath)) { $errors.Add("缺少 Surge 文件: $sPath"); continue }
    if (-not (Test-Path $cPath)) { $errors.Add("缺少 Clash 文件: $cPath"); continue }

    $sLines = [IO.File]::ReadAllLines($sPath, $utf8)
    $sCount = @($sLines | Where-Object { $_ -and -not $_.StartsWith('#') }).Count
    $badTld = @($sLines | Where-Object { $_ -match '^DOMAIN-SUFFIX,[a-zA-Z]{2}$' })
    if ($badTld.Count -gt 0) { $errors.Add("规则集 $name 含裸 2 字母顶级域名污染: $($badTld -join ', ')") }
    $cLines = [IO.File]::ReadAllLines($cPath, $utf8)
    $cCount = @($cLines | Where-Object { $_ -match '^\s*-\s+' }).Count

    if ($sCount -eq 0) { $errors.Add("Surge 规则集为空: $name") }
    if ($cCount -eq 0) { $errors.Add("Clash 规则集为空: $name") }
    if (-not ($cLines -contains 'payload:')) { $errors.Add("Clash YAML 缺少 payload: $name") }

    # 与 HEAD 对比, 防止上游 404/故障导致规则暴跌超过 40%
    $oldEap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    $prev = git -C $root show "HEAD:Rule/Surge/$name/$name.list" 2>$null
    $gitCode = $LASTEXITCODE
    $ErrorActionPreference = $oldEap
    if ($gitCode -eq 0 -and $prev) {
        $prevCount = @($prev | Where-Object { $_ -and -not $_.StartsWith('#') }).Count
        if ($prevCount -ge 20 -and $sCount -lt [math]::Floor($prevCount * 0.6)) {
            $errors.Add("规则集 $name 条数异常暴跌: $prevCount -> $sCount (跌幅超过 40%)")
        }
    }
}

# 1.5 专项防回归校验: ASN.China 不含 no-resolve; Egern 原生 DOMAIN-SET 存在且非空
$asnPath = Join-Path $root 'Rule/Surge/ASN.China/ASN.China.list'
if (Test-Path $asnPath) {
    $asnNoRes = @([IO.File]::ReadAllLines($asnPath, $utf8) | Where-Object { $_ -and -not $_.StartsWith('#') -and $_ -match ',no-resolve\b' }).Count
    if ($asnNoRes -gt 0) { $errors.Add("ASN.China 含 $asnNoRes 条带 no-resolve 的规则 (会导致域名请求跳过 ASN 匹配)") }
}
$egernCmPath = Join-Path $root 'Rule/Surge/ChinaMax_Domain/ChinaMax_Domain_Egern.yaml'
if (-not (Test-Path $egernCmPath)) {
    $errors.Add("缺少 Egern 原生规则集: $egernCmPath")
} else {
    $egernCount = @([IO.File]::ReadAllLines($egernCmPath, $utf8) | Where-Object { $_ -match '^\s*-\s+' }).Count
    if ($egernCount -eq 0) { $errors.Add("Egern 原生规则集为空: ChinaMax_Domain_Egern.yaml") }
}

# 2. 核心域名分流断言
$assertions = [ordered]@{
    'douyin.com'            = 'DIRECT'
    'tiktok.com'            = '国外抖音'
    'youtube.com'           = '油管视频'
    'gemini.google.com'     = '人工智能'
    'copilot.microsoft.com' = '人工智能'
    'tv.apple.com'          = '环球影视'
    'tv.applemusic.com'     = '环球影视'
    'music.apple.com'       = '无损音乐'
    'aod.itunes.apple.com'  = '无损音乐'
    'apple.com'             = '苹果服务'
    'xbox.com'              = '数字游戏'
    'github.com'            = '节点选择'
    'pornhub.com'           = '节点选择'
    'outlook.com'           = '微软服务'
    'www.google.com'        = '谷歌服务'
    'easynews.com'          = 'Usenet'
    'myanonamouse.net'      = 'PT下载'
    'taobao.com'            = '全球直连'
}

$conf = [IO.File]::ReadAllLines((Join-Path $root 'Config/surge_rule.conf'), $utf8)
$sets = @()
foreach ($l in $conf) {
    if ($l -match '^(RULE-SET|DOMAIN-SET),([^,]+),([^,]+)') {
        $type = $Matches[1]; $url = $Matches[2]; $pol = $Matches[3]
        $file = [IO.Path]::GetFileName($url)
        $base = [IO.Path]::GetFileNameWithoutExtension($file)
        $path = Join-Path $root "Rule/Surge/$base/$file"
        if (-not (Test-Path $path)) { continue }
        $dom = New-Object 'System.Collections.Generic.HashSet[string]'
        $suf = New-Object 'System.Collections.Generic.HashSet[string]'
        $kw  = @()
        foreach ($r in [IO.File]::ReadAllLines($path, $utf8)) {
            if (-not $r -or $r.StartsWith('#')) { continue }
            if ($type -eq 'DOMAIN-SET') {
                if ($r.StartsWith('.')) { [void]$suf.Add($r.Substring(1).ToLower()) } else { [void]$dom.Add($r.ToLower()) }
                continue
            }
            $p = $r.Split(',')
            switch ($p[0]) {
                'DOMAIN'         { [void]$dom.Add($p[1].ToLower()) }
                'DOMAIN-SUFFIX'  { [void]$suf.Add($p[1].ToLower()) }
                'DOMAIN-KEYWORD' { $kw += $p[1].ToLower() }
            }
        }
        $sets += [pscustomobject]@{ Name = $base; Policy = $pol; Dom = $dom; Suf = $suf; Kw = $kw }
    }
}

foreach ($d in $assertions.Keys) {
    $want = $assertions[$d]
    $got  = '(未命中)'
    foreach ($s in $sets) {
        if ($s.Dom.Contains($d)) { $got = $s.Policy; break }
        $x = $d; $matched = $false
        while ($x) {
            if ($s.Suf.Contains($x)) { $matched = $true; break }
            $idx = $x.IndexOf('.'); if ($idx -lt 0) { break }
            $x = $x.Substring($idx + 1)
        }
        if ($matched) { $got = $s.Policy; break }
        foreach ($k in $s.Kw) { if ($d.Contains($k)) { $matched = $true; break } }
        if ($matched) { $got = $s.Policy; break }
    }
    if ($got -ne $want) {
        $errors.Add("分流断言失败: $d 期望 [$want], 实际 [$got]")
    }
}

if ($errors.Count -gt 0) {
    Write-Error ("校验未通过 (共 $($errors.Count) 项):`n- " + ($errors -join "`n- "))
    exit 1
}

Write-Output "VERIFY OK: $($expected.Count) Surge + $($expected.Count) Clash rulesets & $($assertions.Count) routing assertions all passed."
