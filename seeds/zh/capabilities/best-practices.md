---
id: capability/best-practices
kind: capability
summary: 技术栈确定后查证当前最佳实践，避免固化过时用法
triggers:
  - 技术栈、运行时或主要依赖确定后
  - 引入新框架或大版本升级前
  - 研究简报或已登记上游来源到期时
questions:
  - 团队是否已有必须沿用的规范
  - 是否必须兼容既有版本或运行环境
research:
  - 官方当前稳定版、LTS 与支持窗口
  - 弃用项、破坏性变更与迁移指南
  - 官方推荐的工程化组合与项目结构
  - 来源登记与复核周期
generates:
  - { 类型: 文档, examples: [.agent/research.md, 决策日志条目] }
  - { 类型: 文档, examples: [.agent/upstream-sources.md] }
verify:
  - 每条结论有来源、版本与查询日期
  - 采纳项能映射到生成物或决策
  - 查询日期在 `agent.research_review_days` 内且已登记来源未过期
---

# 最佳实践研究

## 要保证的结果

生成基座时使用的是当前可验证的实践，而不是种子作者的记忆或过时教程。

## 判断标准

- 版本与支持范围来自官方来源，不是搜索结果摘要。
- 推荐做法说明适用条件，不把大厂方案直接套到小项目。
- 与种子默认值不同的地方有记录，不静默覆盖。

## 实例化步骤

1. 从画像提取技术栈、运行时、目标平台与规模约束。
2. 按 `protocols/zh/research.md` 查证版本、弃用、结构与工程化组合。
3. 把结论写入 `.agent/research.md`，标注采纳或拒绝。
4. 把影响基座生成的结论并入确认摘要。
5. 生成后把来源与查询时间登记到 `.agent/status.md`。
6. 把官方来源登记到 `.agent/upstream-sources.md`，并按 `protocols/zh/methodology-refresh.md` 以配置周期复核。

## 反例

- 直接写“使用最新版本”，没有版本号与来源。
- 把官方示例的目录结构套到规模不匹配的项目。
- 研究结论没有进入生成物，只留在对话里。
