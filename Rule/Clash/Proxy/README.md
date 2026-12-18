# Proxy (Clash / Mihomo)

- **策略组**：`节点选择`
- **Behavior**：`classical`
- **规则总数**：1201 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Proxy/Proxy.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Proxy:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Proxy/Proxy.yaml"
    path: ./ruleset/Proxy.yaml
    interval: 86400

rules:
  - RULE-SET,Proxy,节点选择
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 13 |
| DOMAIN-KEYWORD | 15 |
| DOMAIN-SUFFIX | 1132 |
| IP-ASN | 1 |
| IP-CIDR | 40 |
| **TOTAL** | **1201** |

