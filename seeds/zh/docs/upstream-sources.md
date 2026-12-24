---
id: seed/doc/upstream-sources
kind: doc
summary: 项目研究与规则所依赖的外部来源登记
applies_when: { project.type: any }
requires: []
grow: on-init
emits: state/upstream-sources
verify: 每个已登记来源都有检查频率与未过期的上次核对日期
---

# 上游来源

登记项目依赖的官方来源，让研究结论到期时留下证据，而不是默认仍然有效。

| 来源 | 范围 | 检查频率 | 上次核对 |
| --- | --- | --- | --- |
| <官方文档、变更记录或标准> | <版本、支持、安全或迁移事实> | <天数>d | YYYY-MM-DD |

## 规则

- 使用官方文档、发布说明、标准与安全公告；记录来源名称或 URL。
- 「检查频率」为整数天数加 `d`；下次核对日期为「上次核对」加上该频率。
- 每次核对后更新「上次核对」；结论变化时同步更新 `.agent/research.md`、受影响的规则或配置，以及 `.agent/decisions.md`。
- 研究结论的复核周期由 `.agent/profile.yaml` 中的 `agent.research_review_days` 配置，默认 90 天。
- 到期条目必须创建待办；没有来源与日期不得标记为已核对。
