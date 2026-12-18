# Telegram (Clash / Mihomo)

- **策略组**：`电报信息`
- **Behavior**：`classical`
- **规则总数**：77 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Telegram/Telegram.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Telegram:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Telegram/Telegram.yaml"
    path: ./ruleset/Telegram.yaml
    interval: 86400

rules:
  - RULE-SET,Telegram,电报信息
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 3 |
| DOMAIN-KEYWORD | 2 |
| DOMAIN-SUFFIX | 27 |
| IP-ASN | 5 |
| IP-CIDR | 26 |
| IP-CIDR6 | 8 |
| PROCESS-NAME | 6 |
| **TOTAL** | **77** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **1** 条。

