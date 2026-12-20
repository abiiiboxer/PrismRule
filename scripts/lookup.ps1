<#
  查询域名会命中合并后的哪个规则集 (按 surge_rule.conf 顺序, 仅域名类规则)
  用法: powershell -File scripts/lookup.ps1 youtube.com gemini.google.com
#>
param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Domains)
$root = Split-Path $PSScriptRoot -Parent
$utf8 = New-Object System.Text.UTF8Encoding($false)
$conf = [IO.File]::ReadAllLines((Join-Path $root 'Config/surge_rule.conf'), $utf8)
$sets = @()
foreach ($l in $conf) {
    if ($l -match '^(RULE-SET|DOMAIN-SET),([^,]+),([^,]+)') {
        $type = $Matches[1]; $url = $Matches[2]; $pol = $Matches[3]
        $name = [IO.Path]::GetFileName($url)
        $base = [IO.Path]::GetFileNameWithoutExtension($url)
        $path = Join-Path $root "Rule/Surge/$base/$name"
        if (-not (Test-Path $path)) { $path = Join-Path $root "Rule/Surge/$name" }
        if (-not (Test-Path $path)) { continue }
        $dom = New-Object 'System.Collections.Generic.HashSet[string]'
        $suf = New-Object 'System.Collections.Generic.HashSet[string]'
        $kw = @()
        foreach ($r in [IO.File]::ReadAllLines($path, $utf8)) {
            if (-not $r -or $r.StartsWith('#')) { continue }
            if ($type -eq 'DOMAIN-SET') { if ($r.StartsWith('.')) { [void]$suf.Add($r.Substring(1)) } else { [void]$dom.Add($r) }; continue }
            $p = $r.Split(',')
            switch ($p[0]) { 'DOMAIN' { [void]$dom.Add($p[1].ToLower()) } 'DOMAIN-SUFFIX' { [void]$suf.Add($p[1].ToLower()) } 'DOMAIN-KEYWORD' { $kw += $p[1].ToLower() } }
        }
        $sets += [pscustomobject]@{ Name = $name; Policy = $pol; Dom = $dom; Suf = $suf; Kw = $kw }
    }
}
foreach ($d in $Domains) {
    $d = $d.ToLower(); $hit = $null
    foreach ($s in $sets) {
        if ($s.Dom.Contains($d)) { $hit = "$($s.Name) -> $($s.Policy)  [DOMAIN,$d]"; break }
        $x = $d; $found = $null
        while ($x) { if ($s.Suf.Contains($x)) { $found = $x; break }; $i = $x.IndexOf('.'); if ($i -lt 0) { break }; $x = $x.Substring($i + 1) }
        if ($found) { $hit = "$($s.Name) -> $($s.Policy)  [DOMAIN-SUFFIX,$found]"; break }
        foreach ($k in $s.Kw) { if ($d.Contains($k)) { $found = $k; break } }
        if ($found) { $hit = "$($s.Name) -> $($s.Policy)  [DOMAIN-KEYWORD,$found]"; break }
    }
    if (-not $hit) { $hit = '(未命中域名规则, 走 GEOIP/FINAL)' }
    '{0,-32} {1}' -f $d, $hit
}
