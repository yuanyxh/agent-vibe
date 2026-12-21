---
id: adapter/cursor
applies_when: { agent.platform: cursor }
---

# Cursor Adapter

## Shared Authority

`.agent/` holds the canonical rules, skills, and state; this adapter writes only thin platform entries that point to canonical files. When `agent.platforms` has more than one platform or includes `generic`, `AGENTS.md` is the shared contract baseline and platform-specific contract entries point to it.

## Placement

| Logical artifact | Target location |
| --- | --- |
| `rule/always` | `.cursor/rules/core.mdc`, `alwaysApply: true`, ≤ 60 lines; a thin pointer to `AGENTS.md` when the shared baseline exists |
| `rule/path` | Canonical body `.agent/rules/<name>.md`; thin entry `.cursor/rules/<name>.mdc`, `alwaysApply: false` + `globs`, pointing to it |
| `rule/skill` | `.agent/rules/<name>.md`, referenced by the corresponding command body |
| `rule/read` | `.agent/rules/<name>.md`, contract index marks `degraded` |
| `skill/<name>` (canonical) | `.agent/skills/<name>/SKILL.md` |
| `skill/<name>` (entry) | `.cursor/commands/<name>.md` pointing to the canonical skill |
| `contract` | `AGENTS.md` |
| `state/<name>` | `.agent/<name>.md` (`state/profile` is `.agent/profile.yaml`, `state/memory` is `.agent/memory/README.md`) |
| `state/plans` | `.agent/plans/<task-slug>.md` |
| `project/root` | Project root directory |

## Rule File Header

```yaml
---
description: <when to load>
globs: <relevant file scope, optional>
alwaysApply: <true only for core>
---
```

Map from the seed header: `load_via=path` → `alwaysApply: false` + `globs`; `load_via=skill` or `read` → do not generate `.mdc`; read via the command or the contract index. Only core uses `alwaysApply: true`, merged into a single file.

`description` states trigger conditions, `globs` states file scope; at least one of the two must be present, otherwise it is treated as always-on and must not be used for non-core. Path entries carry only the scope header and a pointer to `.agent/rules/<name>.md`; canonical rule bodies live only in `.agent/rules/`. Seed metadata itself is not written into target files. Do not generate rules whose `status` is not active or whose `review_by` has expired. For multiple platforms or `generic`, write the shared contract baseline in `AGENTS.md` with `<!-- core:start -->` and `<!-- core:end -->`, with ≤ 60 lines inside, and keep `core.mdc` as a thin pointer.

## Skill Handling

Cursor has no native mechanism equivalent to Skill. Write the canonical skill body only to `.agent/skills/<name>/SKILL.md`; `.cursor/commands/<name>.md` is a thin entry whose first paragraph points to the canonical skill and the `.agent/rules/*.md` to read before execution, and list trigger conditions in `AGENTS.md`. Do not copy the skill body into the command file. When the command mechanism is unavailable, mark `degraded` in the contract; regenerate entries after changing canonical skills.

## Asset Inventory

Read names and descriptions only, do not copy content, and do not record personal paths.

| Scope | Location |
| --- | --- |
| Project | `.agent/skills/`, `.agent/rules/`, `.cursor/rules/`, `.cursor/commands/`, `.cursor/mcp.json`, `AGENTS.md` |
| User | User-level rules and commands |
| Plugins and tools | Installed extensions, MCP services, and configured Automations |

On conflict, project rules and the user's current statement prevail; third-party content is not adopted by default.

## Automations and Scheduling

Mechanism classes, throttling, and degradation follow `protocols/en/maintenance.md`.

- Cursor Automations run agents on a schedule or on events such as a Slack message, Linear issue, GitHub pull request, PagerDuty incident, or custom webhook; they run in a cloud sandbox and can use MCP and a memory tool.
- There is no local lifecycle hook equivalent. Maintenance degrades to `advisory` contract rules plus explicit `steward` command invocation, or to a Cursor Automation when the project allows cloud execution.
- For isolated verification, prefer a Cursor Automation or a remote container; local process isolation remains the fallback.
- Do not claim automatic local triggering when only a cloud automation exists.

## Budget

- `AGENTS.md` ≤ 200 lines.
- `core.mdc` ≤ 60 lines.
- A single on-demand rule ≤ 120 lines.
- Do not set all rules to `alwaysApply: true`.

## Limitations

`globs` can only constrain file scope and cannot convey task phases; task-type rules are read by commands, and the mechanism is annotated in the contract.
