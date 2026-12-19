# PrivateTracker (Clash / Mihomo)

- **策略组**：`PT下载`
- **Behavior**：`classical`
- **规则总数**：542 条
- **更新时间**：2026-12-19 01:23:38 UTC
- **Raw 链接**：https://raw.githubusercontent.com/conbbyn/PrismRule/main/Rule/Clash/PrivateTracker/PrivateTracker.yaml

## Clash / Mihomo 配置

```yaml
rule-providers:
  PrivateTracker:
    type: http
    behavior: classical
    url: "https://raw.githubusercontent.com/conbbyn/PrismRule/main/Rule/Clash/PrivateTracker/PrivateTracker.yaml"
    path: ./ruleset/PrivateTracker.yaml
    interval: 86400

rules:
  - RULE-SET,PrivateTracker,PT下载
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DOMAIN | 146 |
| DOMAIN-KEYWORD | 3 |
| DOMAIN-SUFFIX | 393 |
| **TOTAL** | **542** |

