# Custom Rules (自定义规则收件箱)

在这里**新增**或**删除**规则，**不要直接修改 `Rule/` 目录下的文件**（会被自动更新覆盖）。

## 工作方式（自动清空收件箱 + 永久生效）

- `custom/<Name>.list` 本身**永远不会被删除**，仅作为「指令收件箱」。
- 你在这里写完规则并提交后，GitHub Actions 会自动：
  1. 将新增/删除指令同步到 `Rule/Surge/<Name>/` 和 `Rule/Clash/<Name>/`；
  2. 将你的长期增删记录持久化保存在 `custom/.state/` 目录下（**每日自动更新上游时永久保留，不会被覆盖**）；
  3. **自动清空 `custom/<Name>.list` 中刚写过的规则**，只保留顶部的注释模板，方便下次继续直接添加。

## 新增规则

直接打开对应规则集的 `.list` 文件（例如 `custom/Proxy.list`、`custom/AI.list`、`custom/Direct.list`），在末尾按行写入规则并提交：

```text
DOMAIN-SUFFIX,nodeseek.org
DOMAIN,api.example.com
DOMAIN-KEYWORD,mykeyword
IP-CIDR,1.2.3.4/32,no-resolve
```

- `ChinaMax_Domain.list` 是 `DOMAIN-SET` 格式，直接写域名即可（不需要写 `DOMAIN-SUFFIX,`）：
  ```text
  .example.com
  sub.example.com
  ```
- `ASN.China.list` 写 `IP-ASN,4134`。

## 删除规则（支持删自己加过的，也支持删上游自带的）

在要删除的规则**最前面加一个减号 `-`**，写入对应的 `custom/<Name>.list` 并提交：

```text
-DOMAIN-SUFFIX,nodeseek.org
-DOMAIN,api.example.com
```

- `ChinaMax_Domain.list` 删除示例：`-.example.com` 或 `-sub.example.com`
- `ASN.China.list` 删除示例：`-IP-ASN,4134`

提交后 Actions 会自动从 `Rule/Surge/` 和 `Rule/Clash/` 中剔除该规则（且后续每日追新上游时也不会再被加回来），同时清空 `custom/<Name>.list`。如果以后想恢复这条规则，重新写一遍不带 `-` 的规则提交即可。

> - **容错保护**：不小心写了中文逗号 `，` 或中文减号 `－` 会自动修正；无法识别的无效格式不会被静默吞掉，而是会留在对应 `custom/*.list` 底部并标注 `# [格式无效未生效]` 提醒。
> - **汇总与冲突检查**：每次更新后可在根目录的 [REPORT.md](../REPORT.md) 末尾直接查看所有生效中的自定义增删清单，以及是否被排在更前面的规则集提前命中；也可以直接查看 `custom/.state/` 下的 `<Name>.add.list` 和 `<Name>.del.list`。

## 新增全新的独立规则集

- **有上游链接**：在仓库根目录的 `sources.txt` 加一行 `RULE-SET,<上游链接>,<策略名>,"update-interval=86400"`，提交后会自动生成 `Rule/Surge/<Name>/` 和 `Rule/Clash/<Name>/` 并每日定时拉取更新；如想再额外补充手动规则，同步在 `custom/<Name>.list` 里加即可。
- **纯自己手写（无上游链接）**：直接在 `custom/` 下新建 `新名字.list`（例如 `custom/Emby.list`），第一行可选写 `# POLICY: 影视服务` 指定策略组名，下面写规则并提交，Actions 会自动为它生成独立的 Surge & Clash 目录、README 以及配置条目。
