# Direct (Clash / Mihomo)

- **策略组**：`全球直连`
- **Behavior**：`classical`
- **规则总数**：7491 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Direct/Direct.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Direct:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Direct/Direct.yaml"
    path: ./ruleset/Direct.yaml
    interval: 86400

rules:
  - RULE-SET,Direct,全球直连
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 240 |
| DOMAIN-KEYWORD | 283 |
| DOMAIN-SUFFIX | 6601 |
| IP-ASN | 1 |
| IP-CIDR | 222 |
| IP-CIDR6 | 93 |
| PROCESS-NAME | 51 |
| **TOTAL** | **7491** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **44** 条。

