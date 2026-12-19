# Proxy (Clash / Mihomo)

- **策略组**：`节点选择`
- **Behavior**：`classical`
- **规则总数**：1130 条
- **更新时间**：2026-12-19 15:22:15 UTC
- **Raw 链接**：https://raw.githubusercontent.com/conbbyn/PrismRule/main/Rule/Clash/Proxy/Proxy.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Proxy:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/conbbyn/PrismRule/main/Rule/Clash/Proxy/Proxy.yaml"
    path: ./ruleset/Proxy.yaml
    interval: 86400

rules:
  - RULE-SET,Proxy,节点选择
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 13 |
| DOMAIN-KEYWORD | 13 |
| DOMAIN-SUFFIX | 1063 |
| IP-ASN | 1 |
| IP-CIDR | 40 |
| **TOTAL** | **1130** |

