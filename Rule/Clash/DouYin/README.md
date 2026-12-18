# DouYin (Clash / Mihomo)

- **策略组**：`DIRECT`
- **Behavior**：`classical`
- **规则总数**：111 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/DouYin/DouYin.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  DouYin:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/DouYin/DouYin.yaml"
    path: ./ruleset/DouYin.yaml
    interval: 86400

rules:
  - RULE-SET,DouYin,DIRECT
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 8 |
| DOMAIN-KEYWORD | 9 |
| DOMAIN-SUFFIX | 94 |
| **TOTAL** | **111** |

