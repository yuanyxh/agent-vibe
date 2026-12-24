---
id: protocol/methodology-refresh
version: 1
updated: 2026-12-24
review_by: 2027-03-24
status: active
summary: 周期性复核种子与研究结论所依赖的外部标准，并把更新送入确认流程
applies_when: { project.type: any }
load: on-demand
trigger: review_by 或来源核对日期到期、上游标准变更、种子发布前
---

# 方法论刷新协议

## 目的

让种子方法与项目研究结论持续对齐当前官方标准，而不是在缺少证据的情况下让复核日期自然过期。

## 触发条件

- `review_by` 进入预警窗口或已过期。
- 已登记来源超过下次核对日期。
- 上游标准、RFC 或安全基线发布影响种子规则或知识包的变更。
- `.agent/research.md` 超过 `agent.research_review_days` 未复核。
- 种子发布（`SEEDS_VERSION`）前。
- 用户或维护者报告某项做法可能过时。

## 状态与迁移

| 状态 | 含义 | 下一状态 |
| --- | --- | --- |
| current | 来源已核对，结论有效 | due |
| due | 到达核对日期或预警窗口 | reviewing |
| reviewing | 用当前事实比对已存结论 | current 或 updated |
| updated | 版本、日期与变更记录已刷新 | current |
| retired | 标记 deprecated 或 superseded 并指向替代者 | 终态 |

## 数据与位置

- 种子仓库登记表：`UPSTREAM_SOURCES.md` 与 `UPSTREAM_SOURCES.zh.md`。
- 项目登记表：`.agent/upstream-sources.md`，由 `seeds/zh/docs/upstream-sources.md` 生成。
- 研究简报：`.agent/research.md`；每条含来源、版本与查询日期。
- 复核周期：种子 `review_by`；项目 `agent.research_review_days`（默认 90）。
- 结果记录：种子 `CHANGELOG.md` 与受影响的种子文件；项目 `.agent/research.md`、`.agent/decisions.md` 与 `.agent/backlog.md`。

## 机制与降级

- 首选：定时 CI 或 agent 节奏运行仓库自检并发起刷新任务。
- 降级：`scripts/verify-seeds.sh --strict` 与 `scripts/verify-instantiation.sh` 在过期或缺少证据时失败；维护者按同一流程人工复核。
- 来源可达性：`scripts/verify-seeds.sh --check-links` 按需检查已声明的 URL；无法访问时记录失败并降级为人工核对，不得直接声明来源有效。

## 验证

- `scripts/verify-seeds.sh --strict` 在复核窗口内告警，对过期的 `review_by`、空的 `sources` 或过期的登记表条目失败。
- `scripts/verify-instantiation.sh <项目路径>` 按 `agent.research_review_days` 校验 `.agent/upstream-sources.md` 与研究查询日期。
- 每次刷新结果要么更新日期，要么记录决策；没有来源与日期不得标记为已复核。

## 禁止事项

- 依据模型记忆、博客或未验证摘要刷新规则。
- 未经用户确认自动导入外部规则库或重写种子。
- 静默删除历史；应标记 deprecated 或 superseded。
- 不存在调度器或 CI 任务时声称具备自动调度。

## 引用

- `protocols/zh/research.md`
- `protocols/zh/evolve.md`
- `protocols/zh/maintenance.md`
- `seeds/zh/capabilities/best-practices.md`
- `seeds/zh/capabilities/knowledge.md`
- `seeds/zh/skills/steward/SKILL.md`
- `seeds/zh/docs/upstream-sources.md`
