# Microsoft (Clash / Mihomo)

- **策略组**：`微软服务`
- **Behavior**：`classical`
- **规则总数**：1048 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Microsoft/Microsoft.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Microsoft:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Microsoft/Microsoft.yaml"
    path: ./ruleset/Microsoft.yaml
    interval: 86400

rules:
  - RULE-SET,Microsoft,微软服务
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 7 |
| DOMAIN-KEYWORD | 49 |
| DOMAIN-SUFFIX | 989 |
| DOMAIN-WILDCARD | 1 |
| PROCESS-NAME | 2 |
| **TOTAL** | **1048** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **3** 条。

