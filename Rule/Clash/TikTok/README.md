# TikTok (Clash / Mihomo)

- **策略组**：`国外抖音`
- **Behavior**：`classical`
- **规则总数**：75 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/TikTok/TikTok.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  TikTok:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/TikTok/TikTok.yaml"
    path: ./ruleset/TikTok.yaml
    interval: 86400

rules:
  - RULE-SET,TikTok,国外抖音
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 8 |
| DOMAIN-KEYWORD | 4 |
| DOMAIN-SUFFIX | 62 |
| PROCESS-NAME | 1 |
| **TOTAL** | **75** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **1** 条。

