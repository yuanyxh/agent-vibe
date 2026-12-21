---
id: protocol/meta
version: 1
updated: 2026-12-21
review_by: 2027-06-21
status: active
summary: 协议文档的必备元数据与章节
applies_when: { project.type: any }
load: on-demand
trigger: 创建、修改或审查协议时
---

# 协议模板

本元协议定义如何编写与维护协议文档，适用于 `protocols/` 下的所有文件以及由能力生成的项目级协议。

## 元数据

每份协议以如下 front matter 开头，各项值按 `protocols/zh/evolve.md` 保持最新。

```yaml
---
id: protocol/<name>
version: 1
updated: YYYY-MM-DD
review_by: YYYY-MM-DD
status: active | deprecated | superseded
supersedes: protocol/<name>
summary: 一句话说明保证的结果
applies_when: { project.type: any }
load: on-demand
trigger: 何时需要加载本协议
---
```

仅当协议替代旧协议时保留 `supersedes`。

## 必备章节

章节按以下顺序组织；某节不适用时写“不适用”并说明原因。

| 章节 | 要回答的问题 |
| --- | --- |
| 目的 | 本协议保证什么结果？ |
| 触发条件 | 何时进入、何时跳过？ |
| 状态与迁移 | 有状态时列出状态、迁移、触发者与终态 |
| 数据与位置 | 给出格式、ID 规则、存放位置、保留与归档策略 |
| 机制与降级 | 列出机制类别、首选机制、降级链与降级标记 |
| 验证 | 说明可观察的检查项或命令 |
| 禁止事项 | 列出永远不允许的行为 |
| 引用 | 关联能力、技能、规则与适配器落点 |

## 规则

- 一个关注点只有一份协议；其他文档引用协议，不复制细节。
- 历史只追加：旧条目标记 `superseded` 或 `deprecated`，禁止原地删除或覆盖。
- 状态变更必须显式；每个状态与迁移都有触发条件与验证路径。
- 依赖机制前先声明降级；不得宣称环境不存在的自动机制。
- 分类、维度与机制保持开放，通过配置、参数或新增条目扩展。
- 协议变更时更新元数据、同步另一语言树，并在影响平台映射时更新 `adapters/`。
- 生命周期复核与版本变更按 `protocols/zh/evolve.md` 执行。

## 禁止事项

- 为一次性或假设需求创建协议。
- 把协议细节复制进技能、能力或提示词。
- 删除历史或静默改变状态语义。
- 声明机制却没有降级路径。

## 验证

- 每份协议具备完整元数据与全部必备章节。
- 每个能力或技能要么消费一份协议，要么不存在共享状态或多机制需求。
- 移除首选机制后仍遵循声明的降级路径。
- 被替代与废弃的协议指向替代者并保持可追溯。
