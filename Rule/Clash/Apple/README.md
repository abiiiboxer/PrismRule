# Apple (Clash / Mihomo)

- **策略组**：`苹果服务`
- **Behavior**：`classical`
- **规则总数**：1800 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Apple/Apple.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Apple:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Apple/Apple.yaml"
    path: ./ruleset/Apple.yaml
    interval: 86400

rules:
  - RULE-SET,Apple,苹果服务
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 109 |
| DOMAIN-KEYWORD | 9 |
| DOMAIN-SUFFIX | 1642 |
| DOMAIN-WILDCARD | 15 |
| IP-CIDR | 10 |
| IP-CIDR6 | 4 |
| PROCESS-NAME | 11 |
| **TOTAL** | **1800** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **20** 条。

