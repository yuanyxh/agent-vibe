# 文档受众分层实施计划

**目标：** 让种子显式区分面向人类的文档与面向 Agent 的文档，并为共享事实建立单一权威源。
**背景：** 现有种子只在产物与加载机制上分开两条线，文档规则与 documentation capability 的受众仍只有 users、contributors、maintainers，没有 Agent 读者，也没有两类文档之间的权威源与引用约束。
**架构：** 扩展 documentation capability 的问答、产物与验证；在文档规则中新增 DOC-15、DOC-16；同步 en/zh 镜像、版本徽章与变更记录；用仓库既有脚本验收。
**技术栈：** Markdown 种子、Bash 校验脚本、Python 3（verify-seeds.sh 内嵌）。
**计划状态：** 已批准
**依据：** 用户 2026-12-11 要求按上一轮现状分析实施；仓库约定见 `AGENTS.md`；现状证据见 `seeds/en/capabilities/documentation.md:10`、`seeds/en/rules/by-concern/documentation.md:22`、`protocols/en/loading.md:5`。

## 非目标

- 不新增文档模板文件（如 README 模板）。
- 不修改 `init`、`build`、`review` 的技能步骤；documentation 规则已由 `learn` 读取。
- 不修改 `scripts/verify-seeds.sh` 的校验逻辑。
- 不升级已有规则的分类体系；DOC-01 的四类文档保持不变。
- 不提交代码；提交需用户单独授权。

## 全局约束

- `seeds/en/` 不得出现具体技术栈、个人路径、平台路径（含 `CLAUDE.md`、`.claude/`、`.agents/`）。
- `seeds/en/` 与 `seeds/zh/` 文件结构、标题、列表数量保持对齐。
- 规则编号全局唯一，格式为 `[A-Z][A-Z0-9]+-\d+`。
- 规则 frontmatter 的 `version` 为整数，`updated`、`review_by` 为 `YYYY-MM-DD`。
- 版本按语义化：新增规则为 minor，`SEEDS_VERSION` 从 `1.6.1` 升到 `1.7.0`。
- 计划目录为 `.agent/plans/`。

## 复杂度追踪

无。

## 假设

- 假设用户接受新增规则按 minor 版本发布；若不成立，改为 `1.6.2`，其余步骤不变。
- 假设本次不要求为生成项目提供升级迁移；新增规则只影响后续生成。
- 若用户要求同时改 `init` 或 `build`，本计划的文件范围会扩大，需要重新拆任务。

## 取舍

| 决策 | 代价 | 什么证据会让我改主意 |
|---|---|---|
| 新增 DOC-15、DOC-16，而不是改写 DOC-01 四类 | 规则数量增加，读者要区分“用途分型”和“受众分工” | 用户认为四类体系应直接吸收受众维度 |
| 用 capability 的问答与验证承载 Agent 读者 | capability 只描述保证，不写实现，落地仍依赖 init 判断 | 用户要求 init 强制生成 Agent 契约 |
| 只更新根 CAPABILITIES 的文档行，不改 README | 根 README 不会直接体现新规则 | 用户要求 README 也说明受众分层 |

## 交付分档

| 阶段 | 范围 | 交付标准 |
| --- | --- | --- |
| MVP | 任务 1-2 | en/zh capability 与规则更新，`verify-seeds.sh --strict` 通过 |
| 完整版 | 任务 1-3 | 版本、变更记录、徽章、能力导航同步，三条脚本全部通过 |
| 增强 | 后续 | 为生成项目增加升级迁移说明或文档模板 |

## 存储与迁移

不涉及持久化数据格式；本次只改种子文本，回到旧版本即恢复旧行为。

## 性能与资源预算

| 项 | 上限 | 超限行为 | 验收基线 |
|---|---|---|---|
| 单条规则正文 | 120 行 | 拆分或下沉加载层 | `verify-seeds.sh --strict` 不报告预算问题 |
| 启动契约 | 200 行 | 不改契约，本次不涉及 | 现有校验保持通过 |

## 文件结构

| 文件 | 动作 | 职责 |
| --- | --- | --- |
| `seeds/en/capabilities/documentation.md` | 修改 | 增加 Agent 读者、契约产物与单一权威源验证 |
| `seeds/zh/capabilities/documentation.md` | 修改 | 英文能力的镜像 |
| `seeds/en/rules/by-concern/documentation.md` | 修改 | 新增 DOC-15、DOC-16 |
| `seeds/zh/rules/by-concern/documentation.md` | 修改 | 英文规则的镜像 |
| `SEEDS_VERSION` | 修改 | 升到 1.7.0 |
| `CHANGELOG.md` | 修改 | 英文变更记录 |
| `CHANGELOG.zh.md` | 修改 | 中文变更记录 |
| `README.md` | 修改 | 种子版本徽章 |
| `README.zh.md` | 修改 | 种子版本徽章 |
| `CAPABILITIES.md` | 修改 | 文档能力行 |
| `CAPABILITIES.zh.md` | 修改 | 文档能力行 |

## 依赖图

```mermaid
flowchart TD
    T1[任务 1 capability] --> T3[任务 3 版本与导航]
    T2[任务 2 规则] --> T3
    T3 --> T4[任务 4 验证]
    T4 --> T5[任务 5 记录与交付]
```

## 任务

### 任务 1：扩展 documentation capability

**文件**

- 修改：`seeds/en/capabilities/documentation.md:4-24`、`35-38`
- 修改：`seeds/zh/capabilities/documentation.md:4-24`、`35-38`

**接口**

- 消费：现有 `id: capability/documentation` 与 `generates`、`verify` 字段。
- 产出：`questions` 含 Agent 读者与权威源问题；`generates` 含 Agent 契约产物；`verify` 含人机双侧验收。

**验收**

- [x] 英文 `questions` 包含 Agent 读者与共享事实权威源两类问题。
- [x] 英文 `generates` 的文档示例包含 Agent 契约索引。
- [x] 中文镜像逐项对应，列表数量一致。

**验证**

- 命令：`scripts/verify-seeds.sh --strict`
- 期望：`checked <N> seeds | 0 errors | 0 warnings`

**依赖 / 规模**：无 / S

- [x] 步骤 1：修改英文 frontmatter 的 `summary`、`questions`、`generates`、`verify`。
- [x] 步骤 2：修改英文正文“Generation principles”，增加按受众拆分与单一权威源两条。
- [x] 步骤 3：同步中文镜像，逐项对应。

### 任务 2：新增 DOC-15 与 DOC-16

**文件**

- 修改：`seeds/en/rules/by-concern/documentation.md:4-12`，并在 `DOC-14` 之后追加
- 修改：`seeds/zh/rules/by-concern/documentation.md:4-12`，并在 `DOC-14` 之后追加

**接口**

- 消费：现有规则编号 `DOC-01` 至 `DOC-14`。
- 产出：`DOC-15` 人类文档与 Agent 文档分工；`DOC-16` 共享事实单一权威源。

**验收**

- [x] 两个新规则各含“规则 / 禁止 / 验证”三段。
- [x] frontmatter 的 `version` 升为 `3`，`updated` 为 `2026-12-11`，`review_by` 为 `2027-03-11`。
- [x] 英文与中文的规则编号、标题层级、段落数量一致。

**验证**

- 命令：`scripts/verify-seeds.sh --strict`
- 期望：`checked <N> seeds | 0 errors | 0 warnings`，且无 `duplicate rule id`。

**依赖 / 规模**：任务 1 可并行 / S

- [x] 步骤 1：更新英文 frontmatter 的 `version`、`updated`、`review_by`、`trigger`、`summary`。
- [x] 步骤 2：在 `DOC-14` 后追加 `DOC-15` 与 `DOC-16`，按现有“规则 / 禁止 / 验证”格式书写。
- [x] 步骤 3：同步中文镜像，规则编号与段落一一对应。

### 任务 3：同步版本、变更记录与能力导航

**文件**

- 修改：`SEEDS_VERSION:1`
- 修改：`CHANGELOG.md:5` 之前插入 `1.7.0` 段
- 修改：`CHANGELOG.zh.md:5` 之前插入 `1.7.0` 段
- 修改：`README.md:5`、`README.zh.md:5`
- 修改：`CAPABILITIES.md:66`、`CAPABILITIES.zh.md:66`

**接口**

- 消费：任务 1、任务 2 的最终文本。
- 产出：版本号、变更记录、徽章、能力导航与种子内容一致。

**验收**

- [x] `SEEDS_VERSION` 为 `1.7.0`，两个 CHANGELOG 都有 `## 1.7.0 - 2026-12-11`。
- [x] 两个 README 的 `seeds-1.7.0` 徽章与文件一致。
- [x] CAPABILITIES 的文档行同时提到人类与 Agent，表格仍为 4 列。

**验证**

- 命令：`scripts/verify-seeds.sh --strict`
- 期望：无 `missing changelog entry for 1.7.0`。

**依赖 / 规模**：任务 1、2 / S

- [x] 步骤 1：写入 `SEEDS_VERSION`。
- [x] 步骤 2：在两个 CHANGELOG 顶部插入 `1.7.0` 段，条目覆盖新增规则、能力扩展与徽章同步。
- [x] 步骤 3：替换两个 README 的版本徽章。
- [x] 步骤 4：更新两个 CAPABILITIES 的文档能力行。

### 任务 4：运行仓库校验

**文件**

- 修改：无
- 测试：`scripts/check-format.sh`、`scripts/verify-seeds.sh`、`scripts/test-fixtures.sh`

**接口**

- 消费：任务 1-3 的全部改动。
- 产出：三条校验的通过输出。

**验收**

- [x] `scripts/check-format.sh` 返回 0。
- [x] `scripts/verify-seeds.sh --strict` 返回 0，错误与警告均为 0。
- [x] `scripts/test-fixtures.sh` 返回 0。

**验证**

- 命令：`scripts/check-format.sh && scripts/verify-seeds.sh --strict && scripts/test-fixtures.sh`
- 期望：三条命令依次通过，末行输出 `OK` 或 `0 errors | 0 warnings`。

**依赖 / 规模**：任务 3 / XS

- [x] 步骤 1：运行 `scripts/check-format.sh`。
- [x] 步骤 2：运行 `scripts/verify-seeds.sh --strict`。
- [x] 步骤 3：运行 `scripts/test-fixtures.sh`。
- [x] 步骤 4：任何失败先定位原因，修复后重跑；不得跳过失败项。

### 任务 5：记录结果并交付

**文件**

- 修改：无

**接口**

- 消费：任务 4 的校验输出。
- 产出：记忆记录、改动清单、待授权提交提示。

**验收**

- [x] 记忆包含本次规则编号、能力改动、校验结果。
- [x] 回复列出改动文件与校验结果，并说明未提交。

**验证**

- 命令：`git status --porcelain`
- 期望：只列出本计划涉及的文件，无验证残留。

**依赖 / 规模**：任务 4 / XS

- [x] 步骤 1：用 `remember_batch` 记录规则与进度。
- [x] 步骤 2：输出改动清单与校验结果。
- [x] 步骤 3：不执行提交，等待用户授权。

## 检查点

### 检查点 A（任务 1-2 后）

- [x] `scripts/verify-seeds.sh --strict` 通过。
- [x] en/zh 规则编号与段落数量一一对应。

### 检查点 B（任务 3-4 后）

- [x] 三条脚本全部通过。
- [x] `git diff` 只包含计划内文件。

## 未覆盖输入类

| 输入或条件 | 期望行为 | 对应测试任务 |
|---|---|---|
| 规则编号与既有规则重复 | 校验失败并停止 | 任务 4 |
| en/zh 文件缺失镜像 | 校验失败并停止 | 任务 4 |
| 种子文本误写平台路径 | 校验失败并停止 | 任务 4 |
| 版本号与 CHANGELOG 不一致 | 校验失败并停止 | 任务 4 |

## 风险与回滚

| 风险 | 影响 | 缓解 | 回滚 |
|---|---|---|---|
| 新规则与 DOC-01 语义重叠 | 中 | DOC-15/16 只讲受众与权威源，不改四类分型 | `git checkout -- seeds/` 并删除新增段落 |
| en/zh 内容漂移 | 中 | 逐段对照翻译，校验脚本查文件镜像 | 按英文重译对应段 |
| 版本号升级引发实例化夹具预期变化 | 低 | 先跑 `test-fixtures.sh`，失败时定位夹具 | `git checkout -- SEEDS_VERSION CHANGELOG*.md README*.md` |
| 误把平台文件名写进种子 | 高 | 新文本只用“agent-facing contract”抽象表述 | 删除命中文本并重跑校验 |

## 开放问题

- 无。

## 批准记录

- 状态：已批准
- 批准人：用户
- 批准时间：2026-12-11
