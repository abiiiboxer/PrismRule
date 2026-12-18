# Music (Clash / Mihomo)

- **策略组**：`无损音乐`
- **Behavior**：`classical`
- **规则总数**：99 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Music/Music.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  Music:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/Music/Music.yaml"
    path: ./ruleset/Music.yaml
    interval: 86400

rules:
  - RULE-SET,Music,无损音乐
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 13 |
| DOMAIN-KEYWORD | 4 |
| DOMAIN-SUFFIX | 76 |
| IP-CIDR | 4 |
| PROCESS-NAME | 2 |
| **TOTAL** | **99** |

> 已自动过滤 Clash/Mihomo rule-provider 不支持的 Surge 专属规则（USER-AGENT / URL-REGEX / 复合 OR）共 **6** 条。

