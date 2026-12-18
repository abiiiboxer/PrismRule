# Usenet (Clash / Mihomo)

- **策略组**：`Usenet`
- **Behavior**：`classical`
- **规则总数**：11 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Usenet/Usenet.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Usenet:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Usenet/Usenet.yaml"
    path: ./ruleset/Usenet.yaml
    interval: 86400

rules:
  - RULE-SET,Usenet,Usenet
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN-KEYWORD | 2 |
| DOMAIN-SUFFIX | 9 |
| **TOTAL** | **11** |

