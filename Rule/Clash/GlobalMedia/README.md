# GlobalMedia (Clash / Mihomo)

- **策略组**：`环球影视`
- **Behavior**：`classical`
- **规则总数**：2640 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/GlobalMedia/GlobalMedia.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  GlobalMedia:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/GlobalMedia/GlobalMedia.yaml"
    path: ./ruleset/GlobalMedia.yaml
    interval: 86400

rules:
  - RULE-SET,GlobalMedia,环球影视
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 74 |
| DOMAIN-KEYWORD | 13 |
| DOMAIN-SUFFIX | 922 |
| DOMAIN-WILDCARD | 6 |
| IP-CIDR | 1415 |
| IP-CIDR6 | 199 |
| PROCESS-NAME | 11 |
| **TOTAL** | **2640** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **25** 条。

