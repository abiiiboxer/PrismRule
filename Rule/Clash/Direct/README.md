# Direct (Clash / Mihomo)

- **策略组**：`全球直连`
- **Behavior**：`classical`
- **规则总数**：126 条
- **更新时间**：2026-12-19 00:47:58 UTC
- **Raw 链接**：https://raw.githubusercontent.com/conbbyn/PrismRule/main/Rule/Clash/Direct/Direct.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Direct:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/conbbyn/PrismRule/main/Rule/Clash/Direct/Direct.yaml"
    path: ./ruleset/Direct.yaml
    interval: 86400

rules:
  - RULE-SET,Direct,全球直连
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 26 |
| DOMAIN-KEYWORD | 10 |
| DOMAIN-SUFFIX | 85 |
| IP-CIDR | 5 |
| **TOTAL** | **126** |

