# Speedtest (Clash / Mihomo)

- **策略组**：`测速软件`
- **Behavior**：`classical`
- **规则总数**：8 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Speedtest/Speedtest.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Speedtest:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Speedtest/Speedtest.yaml"
    path: ./ruleset/Speedtest.yaml
    interval: 86400

rules:
  - RULE-SET,Speedtest,测速软件
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN-KEYWORD | 1 |
| DOMAIN-SUFFIX | 7 |
| **TOTAL** | **8** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **1** 条。

