# PrismRule

自用精简合并分流规则库（当前提供 **Surge** 规则集，后续可扩展 Clash / Mihomo 等多端规则）。

- 原 154 个零散规则集按策略组合并精简为 **21** 个（本库托管 20 个 + 外部直链 1 个）。
- 三大厂规则（Apple / Microsoft / Google）已自动剔除已拆分的子服务规则（AppleMusic、AppleTV、YouTube、Gemini、Copilot、GitHub、Xbox）。
- 完整 [Rule] 配置见 [surge_rule.conf](./surge_rule.conf)，详细合并与剔除明细见 [REPORT.md](./REPORT.md)。

## Surge 规则集目录

| 规则集 | 策略组 | 类型 | 规则数 | 目录 | Raw 链接 |
|---|---|---|---:|---|---|
| Reject | REJECT-NO-DROP | RULE-SET | 49 | [查看](./Rule/Surge/Reject) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Reject/Reject.list) |
| DouYin | DIRECT | RULE-SET | 111 | [查看](./Rule/Surge/DouYin) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/DouYin/DouYin.list) |
| TikTok | 国外抖音 | RULE-SET | 76 | [查看](./Rule/Surge/TikTok) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/TikTok/TikTok.list) |
| YouTube | 油管视频 | RULE-SET | 196 | [查看](./Rule/Surge/YouTube) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/YouTube/YouTube.list) |
| AI | 人工智能 | RULE-SET | 615 | [查看](./Rule/Surge/AI) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/AI/AI.list) |
| Proxy | 节点选择 | RULE-SET | 1201 | [查看](./Rule/Surge/Proxy) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Proxy/Proxy.list) |
| GlobalMedia | 环球影视 | RULE-SET | 2665 | [查看](./Rule/Surge/GlobalMedia) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/GlobalMedia/GlobalMedia.list) |
| Music | 无损音乐 | RULE-SET | 105 | [查看](./Rule/Surge/Music) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Music/Music.list) |
| Telegram | 电报信息 | RULE-SET | 78 | [查看](./Rule/Surge/Telegram) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Telegram/Telegram.list) |
| Apple | 苹果服务 | RULE-SET | 1820 | [查看](./Rule/Surge/Apple) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Apple/Apple.list) |
| Game | 数字游戏 | RULE-SET | 1527 | [查看](./Rule/Surge/Game) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Game/Game.list) |
| Speedtest | 测速软件 | RULE-SET | 9 | [查看](./Rule/Surge/Speedtest) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Speedtest/Speedtest.list) |
| Finance | 金融交易 | RULE-SET | 801 | [查看](./Rule/Surge/Finance) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Finance/Finance.list) |
| Microsoft | 微软服务 | RULE-SET | 1051 | [查看](./Rule/Surge/Microsoft) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Microsoft/Microsoft.list) |
| Google | 谷歌服务 | RULE-SET | 861 | [查看](./Rule/Surge/Google) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Google/Google.list) |
| Block | 全球拦截 | RULE-SET | 137 | [查看](./Rule/Surge/Block) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Block/Block.list) |
| Usenet | Usenet | RULE-SET | 11 | [查看](./Rule/Surge/Usenet) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Usenet/Usenet.list) |
| PrivateTracker | PT下载 | RULE-SET | 632 | [查看](./Rule/Surge/PrivateTracker) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/PrivateTracker/PrivateTracker.list) |
| Direct | 全球直连 | RULE-SET | 7535 | [查看](./Rule/Surge/Direct) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Direct/Direct.list) |
| ChinaMax_Domain | 全球直连 | DOMAIN-SET | 110426 | [查看](./Rule/Surge/ChinaMax_Domain) | [raw](https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/ChinaMax_Domain/ChinaMax_Domain.list) |
| ASN.China | DIRECT | RULE-SET | 5076 | 外部直链 | [link](https://raw.githubusercontent.com/VirgilClyne/GetSomeFries/main/ruleset/ASN.China.list) |
