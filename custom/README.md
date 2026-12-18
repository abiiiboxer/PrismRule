# Custom Rules (自定义规则)

在这里添加你自己的手动规则，**不要直接修改 `Rule/` 目录下的文件**（会被自动更新覆盖）。

## 使用方法

1. 在本目录下新建或编辑与规则集同名的 `.list` 文件，例如：
   - `custom/AI.list`（归入人工智能）
   - `custom/Proxy.list`（归入节点选择）
   - `custom/Direct.list`（归入全球直连）
   - `custom/GlobalMedia.list`（归入环球影视）
   - `custom/Music.list`（归入无损音乐）
   - `custom/Reject.list`（归入广告拦截）
2. 每行写一条标准 Surge 规则，例如：
   ```text
   DOMAIN-SUFFIX,example.com
   DOMAIN,api.example.com
   DOMAIN-KEYWORD,mykeyword
   IP-CIDR,1.2.3.4/32,no-resolve
   ```
3. 提交到 `main` 分支后，GitHub Actions 会自动触发：
   - 将你的自定义规则同步合并进对应的 `Rule/Surge/<Name>/<Name>.list` 和 `Rule/Clash/<Name>/<Name>.yaml`
   - 自动更新对应的 `README.md` 和 `REPORT.md`
   - 后续每日自动更新上游规则时，这里的自定义规则也会永久保留。
