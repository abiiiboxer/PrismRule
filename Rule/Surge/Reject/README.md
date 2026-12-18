# Reject

- **策略组**：`REJECT-NO-DROP`
- **规则总数**：49 条
- **更新时间**：2026-12-18 13:36:51 UTC
- **Raw 链接**：https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Reject/Reject.list

## Surge 配置

```ini
RULE-SET,https://raw.githubusercontent.com/laobanbiefangcu/PrismRule/main/Rule/Surge/Reject/Reject.list,REJECT-NO-DROP,pre-matching,extended-matching,"update-interval=86400"
```

## 规则统计

| 类型 | 数量 |
|---|---:|
| DEST-PORT | 1 |
| DOMAIN | 3 |
| IP-CIDR | 45 |
| **TOTAL** | **49** |

## 来源列表

- [Reject](https://raw.githubusercontent.com/laobanbiefangcu/ios_rule_script/master/rule/Surge/Reject/Reject.list)
