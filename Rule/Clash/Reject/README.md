# Reject (Clash / Mihomo)

- **策略组**：`REJECT-NO-DROP`
- **Behavior**：`classical`
- **规则总数**：49 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Reject/Reject.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Reject:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Reject/Reject.yaml"
    path: ./ruleset/Reject.yaml
    interval: 86400

rules:
  - RULE-SET,Reject,REJECT-NO-DROP
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 3 |
| DST-PORT | 1 |
| IP-CIDR | 45 |
| **TOTAL** | **49** |

