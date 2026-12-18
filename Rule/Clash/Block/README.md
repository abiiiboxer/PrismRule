# Block (Clash / Mihomo)

- **策略组**：`全球拦截`
- **Behavior**：`classical`
- **规则总数**：137 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Block/Block.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Block:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Block/Block.yaml"
    path: ./ruleset/Block.yaml
    interval: 86400

rules:
  - RULE-SET,Block,全球拦截
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 1 |
| DOMAIN-KEYWORD | 1 |
| DOMAIN-SUFFIX | 135 |
| **TOTAL** | **137** |

