---
id: adapter/cursor
applies_when: { agent.platform: cursor }
---

# Cursor 适配

## 共享权威

`.agent/` 保存权威规则、技能与状态；本适配器只写指向权威文件的薄平台入口。`agent.platforms` 包含多个平台或包含 `generic` 时，`AGENTS.zh.md` 为共享契约基线，平台特有契约入口指向它。

## 落点

| 逻辑产物 | 目标位置 |
| --- | --- |
| `rule/always` | `.cursor/rules/core.mdc`，`alwaysApply: true`，≤ 60 行；存在共享基线时为指向 `AGENTS.zh.md` 的薄指针 |
| `rule/path` | 权威正文 `.agent/rules/<name>.md`；薄入口 `.cursor/rules/<name>.mdc`，`alwaysApply: false` + `globs` 并指向权威正文 |
| `rule/skill` | `.agent/rules/<name>.md`，由对应 command 正文指向 |
| `rule/read` | `.agent/rules/<name>.md`，契约索引标记 `degraded` |
| `skill/<name>`（权威） | `.agent/skills/<name>/SKILL.md` |
| `skill/<name>`（入口） | `.cursor/commands/<name>.md`，指向权威技能 |
| `contract` | `AGENTS.zh.md` |
| `state/<name>` | `.agent/<name>.md`（`state/profile` 为 `.agent/profile.yaml`，`state/memory` 为 `.agent/memory/README.md`） |
| `state/plans` | `.agent/plans/<task-slug>.md` |
| `project/root` | 项目根目录 |

## 规则文件头部

```yaml
---
description: <何时加载>
globs: <相关文件范围，可省略>
alwaysApply: <true 仅用于 core>
---
```

按种子头部映射：`load_via=path` → `alwaysApply: false` + `globs`；`load_via=skill` 或 `read` → 不生成 `.mdc`，由 command 或契约索引读取。只有核心使用 `alwaysApply: true`，且合并为单个文件。

`description` 写触发条件，`globs` 写文件范围；两者必须至少有一个，否则视为常驻，禁止用于非核心。路径入口只含范围头部与指向 `.agent/rules/<name>.md` 的指针；权威规则正文只放在 `.agent/rules/`。种子元数据本身不写入目标文件。`status` 非 active 或 `review_by` 过期的规则不生成。多平台或包含 `generic` 时，共享契约基线写入 `AGENTS.zh.md`，核心块用 `<!-- core:start -->` 与 `<!-- core:end -->` 包裹，块内 ≤ 60 行，`core.mdc` 只做薄指针。

## 技能处理

Cursor 没有与 Skill 等价的原生机制。权威技能正文只写入 `.agent/skills/<name>/SKILL.md`；`.cursor/commands/<name>.md` 为薄入口，首段指向权威技能与执行前要读取的 `.agent/rules/*.md`，并在 `AGENTS.zh.md` 中列出触发条件。不得把技能正文复制进命令文件。命令机制不可用时，在契约中标记 `degraded`；修改权威技能后重新生成入口。

## 资产盘点

只读名称与描述，不复制内容，不记录个人路径。

| 范围 | 位置 |
| --- | --- |
| 项目 | `.agent/skills/`、`.agent/rules/`、`.cursor/rules/`、`.cursor/commands/`、`.cursor/mcp.json`、`AGENTS.zh.md` |
| 用户 | 用户级规则与命令 |
| 插件与工具 | 已安装扩展、MCP 服务与已配置的 Automations |

冲突时以项目规则和用户当前说明为准；第三方内容默认不采纳。

## 自动化与调度

机制类别、节流与降级遵循 `protocols/zh/maintenance.md`。

- Cursor Automations 按计划或事件运行 agent，事件包括 Slack 消息、Linear issue、GitHub PR、PagerDuty 事件或自定义 Webhook；运行在云端沙箱，可使用 MCP 与记忆工具。
- 本地没有等价的生命周期钩子。维护降级为 `advisory` 契约规则加显式 `steward` 命令调用，或在项目允许云端执行时使用 Cursor Automation。
- 隔离验证优先使用 Cursor Automation 或远程容器；本地进程隔离作为兜底。
- 只有云端自动化时，不得声称本地自动触发。

## 预算

- `AGENTS.zh.md` ≤ 200 行。
- `core.mdc` ≤ 60 行。
- 单个按需规则 ≤ 120 行。
- 禁止把所有规则设为 `alwaysApply: true`。

## 限制

`globs` 只能约束文件范围，不能表达任务阶段；任务型规则交由 command 读取，并在契约中标注机制。
