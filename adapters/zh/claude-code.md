---
id: adapter/claude-code
applies_when: { agent.platform: claude-code }
---

# Claude Code 适配

## 共享权威

`.agent/` 保存权威规则、技能与状态；本适配器只写指向权威文件的薄平台入口。`agent.platforms` 包含多个平台或包含 `generic` 时，`AGENTS.md` 为共享契约基线，`CLAUDE.md` 为指向它的薄入口。

## 落点

| 逻辑产物 | 目标位置 |
| --- | --- |
| `skill/<name>`（权威） | `.agent/skills/<name>/SKILL.md` |
| `skill/<name>`（入口） | `.claude/skills/<name>/SKILL.md`，头部 `name`/`description` 加指向权威文件的指针 |
| `rule/always` | 内联进契约，不单独成文件 |
| `rule/path` | 权威正文 `.agent/rules/<name>.md`；薄入口 `.claude/rules/<name>.md`，仅含 `paths` 并指向权威正文 |
| `rule/skill` | `.agent/rules/<name>.md`，由对应技能正文指向 |
| `rule/read` | `.agent/rules/<name>.md`，契约索引标记降级 |
| `contract` | `CLAUDE.md`；多平台或包含 `generic` 时为 `AGENTS.md` 共享基线加薄 `CLAUDE.md` 入口 |
| `state/<name>` | `.agent/<name>.md`（`state/profile` 为 `.agent/profile.yaml`，`state/memory` 为 `.agent/memory/README.md`） |
| `state/plans` | `.agent/plans/<task-slug>.md` |
| `project/root` | 项目根目录 |
| 权限与钩子 | `.claude/settings.json` |

## 技能格式

权威技能正文只放在 `.agent/skills/<name>/SKILL.md`，正文写目标与完成条件，随后写步骤、产物与禁止事项。技能内引用的其他文件使用相对路径，并说明加载时机。

`.claude/skills/<name>/SKILL.md` 入口只保留以下头部与指针正文：

```yaml
---
name: <kebab-case>
description: 何时触发，包含用户可能的说法
---
```

```text
执行前读取 `.agent/skills/<name>/SKILL.md` 并遵循。
```

种子头部的 `id`、`kind`、`version`、`updated`、`review_by`、`status`、`load`、`load_via`、`path_scope`、`skills`、`trigger`、`summary`、`applies_when`、`requires`、`grow`、`emits`、`verify` 只用于生长时匹配，**不得写入目标文件**。目标 `SKILL.md` 只保留 `name` 与 `description`；路径规则只保留平台字段 `paths`，其余规则只写 `.agent/rules/` 下的正文。

## 规则格式

- `rule/always`：合并内联到契约，每条压成一行摘要（编号 + 行为 + 禁止项），总行数 ≤ 60；完整正文不进项目。
- `rule/path`：权威正文写入 `.agent/rules/<name>.md`；`.claude/rules/<name>.md` 作为薄范围入口，YAML 头部只允许 `paths`，值为 glob 列表，正文指向权威文件。
- `rule/skill`：写入 `.agent/rules/<name>.md`，由技能正文要求执行前读取。
- `rule/read`：写入 `.agent/rules/<name>.md`，在契约索引标记 `degraded`。

`.claude/rules/` 中**没有 `paths` 的文件会在每次会话加载**。因此除核心外不得生成无范围规则；核心已经内联，不再生成 `core.md`。

## 启动契约

`CLAUDE.md` 必须包含：

1. 项目一句话、形态、技术栈与质量预算。
2. 加载策略：内容、层级、触发条件、实际机制。
3. 技能索引：名称与触发条件。
4. 工作循环与验证命令。
5. 运行时约定：自检、事实优先、授权边界、输出、文件、工具、记忆、计划台账、平台中立。
6. 自学习位置与断点规则。

`agent.platforms` 包含多个平台或包含 `generic` 时，把完整契约写入 `AGENTS.md`，`CLAUDE.md` 只做指向 `AGENTS.md` 的薄入口并记录 Claude 特有的加载映射与钩子说明；否则 `CLAUDE.md` 即契约。契约只写索引与摘要，不复制规则、画像、状态、决策或技能正文。核心内联块用 `<!-- core:start -->` 与 `<!-- core:end -->` 包裹，块内 ≤ 60 行。

## 钩子与调度

机制类别、节流与降级遵循 `protocols/zh/maintenance.md`。

- 钩子写在 `.claude/settings.json`；钩子脚本放在 `.claude/hooks/`。
- 可用于维护的生命周期事件：`SessionStart`、`SessionEnd`、`UserPromptSubmit`、`Stop`、`StopFailure`、`PreToolUse`、`PostToolUse`。
- 默认使用 `SessionStart`：运行维护钩子，在 `.agent/agent-health.md` 缺失或过期时注入一行简短提醒。
- `Stop` 可用 `decision: block` 与理由阻塞结束，但必须由用户显式开启；每个会话最多阻塞一次，同一待办不重复阻塞。
- 钩子输出会进入上下文；只保留一行，禁止包含密钥。
- 会话内定时使用 `CronCreate`；持久任务写入 `.claude/scheduled_tasks.json`，仅在 REPL 空闲时触发，循环任务 7 天后过期。长期节奏使用操作系统调度或 CI。
- 技能由模型按 `description` 触发；会话技能清单有预算，可能截断描述。描述要短且以触发条件为主；适用时用 `paths` 做确定性激活，用 `/name` 显式调用。

## 资产盘点

只读名称与描述，不复制内容，不记录个人路径。

| 范围 | 位置 |
| --- | --- |
| 项目 | `.agent/skills/`、`.agent/rules/`、`.claude/skills/`、`.claude/rules/`、`.claude/agents/`、`.claude/commands/`、`.claude/hooks/`、`.claude/settings.json`、`.claude/scheduled_tasks.json`、`CLAUDE.md`、`AGENTS.md` |
| 用户 | `~/.claude/skills/`、`~/.claude/agents/`、`~/.claude/CLAUDE.md` |
| 插件与工具 | 已安装插件、MCP 服务列表 |

冲突时以项目规则和用户当前说明为准；第三方内容默认不采纳。

## 加载策略

| 层 | 机制 | 触发 |
| --- | --- | --- |
| L0 | `CLAUDE.md` | 每次会话 |
| L1 | `.claude/rules/*.md` 的 `paths` | 操作匹配文件时自动加载 |
| L2 | 薄 `.claude/skills/*/SKILL.md` 入口读取权威 `.agent/skills/*/SKILL.md` 与 `.agent/rules/*.md` | 技能被调用时 |
| L3 | 契约索引指向 `.agent/` 文件 | 命中触发时显式读取 |

- 禁止用 `@import` 引入按需规则；导入内容与引用文件同时加载。
- 常驻总量控制在 200 行以内；超出时把低频内容降到 L1~L3。
- 技能 `description` 只写触发条件；权威正文写步骤与要读取的规则路径，平台入口只指向它。
- 修改 `.agent/` 内容后重新生成 `.claude/skills/` 与 `.claude/rules/` 入口，不得手改生成入口。
- 生成后用 `/context` 核对 Memory files，用 `InstructionsLoaded` 钩子核对懒加载原因。
- `status` 非 `active` 的规则不生成；`review_by` 过期先按 `protocols/zh/evolve.md` 复核。
