# PrivateTracker (Clash / Mihomo)

- **策略组**：`PT下载`
- **Behavior**：`classical`
- **规则总数**：632 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/PrivateTracker/PrivateTracker.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  PrivateTracker:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Clash/PrivateTracker/PrivateTracker.yaml"
    path: ./ruleset/PrivateTracker.yaml
    interval: 86400

rules:
  - RULE-SET,PrivateTracker,PT下载
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 223 |
| DOMAIN-KEYWORD | 6 |
| DOMAIN-SUFFIX | 400 |
| IP-CIDR | 3 |
| **TOTAL** | **632** |

