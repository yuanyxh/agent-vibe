---
id: adapter/claude-code
applies_when: { agent.platform: claude-code }
---

# Claude Code Adapter

## Shared Authority

`.agent/` holds the canonical rules, skills, and state; this adapter writes only thin platform entries that point to canonical files. When `agent.platforms` has more than one platform or includes `generic`, `AGENTS.md` is the shared contract baseline and `CLAUDE.md` is a thin entry pointing to it.

## Placement

| Logical artifact | Target location |
| --- | --- |
| `skill/<name>` (canonical) | `.agent/skills/<name>/SKILL.md` |
| `skill/<name>` (entry) | `.claude/skills/<name>/SKILL.md`, header `name`/`description` plus a pointer to the canonical file |
| `rule/always` | Inlined into the contract, not a separate file |
| `rule/path` | Canonical body `.agent/rules/<name>.md`; thin entry `.claude/rules/<name>.md` with `paths` pointing to it |
| `rule/skill` | `.agent/rules/<name>.md`, referenced by the corresponding skill body |
| `rule/read` | `.agent/rules/<name>.md`, contract index marks degraded |
| `contract` | `CLAUDE.md`; shared `AGENTS.md` baseline plus thin `CLAUDE.md` entry for multiple platforms or `generic` |
| `state/<name>` | `.agent/<name>.md` (`state/profile` is `.agent/profile.yaml`, `state/memory` is `.agent/memory/README.md`) |
| `state/plans` | `.agent/plans/<task-slug>.md` |
| `project/root` | Project root directory |
| Permissions and hooks | `.claude/settings.json` |

## Skill Format

The canonical skill body lives only in `.agent/skills/<name>/SKILL.md`. Its body states the goal and completion conditions, followed by steps, artifacts, and prohibitions. Other files referenced within a skill use relative paths, with loading timing stated.

The `.claude/skills/<name>/SKILL.md` entry keeps only the following header and a pointer body:

```yaml
---
name: <kebab-case>
description: When to trigger, including phrasings the user may use
---
```

```text
Read `.agent/skills/<name>/SKILL.md` before executing and follow it.
```

Seed header fields `id`, `kind`, `version`, `updated`, `review_by`, `status`, `load`, `load_via`, `path_scope`, `skills`, `trigger`, `summary`, `applies_when`, `requires`, `grow`, `emits`, and `verify` are used only for matching during growing and **must not be written into target files**. Target `SKILL.md` keeps only `name` and `description`; path rules keep only the platform field `paths`, and other rules write only the body in `.agent/rules/`.

## Rule Format

- `rule/always`: merged and inlined into the contract, each compressed into a one-line summary (number + behavior + prohibition), total lines ≤ 60; the full body does not enter the project.
- `rule/path`: write the canonical body to `.agent/rules/<name>.md`; write `.claude/rules/<name>.md` as a thin scope entry whose YAML header allows only `paths`, with a glob list as the value, and whose body points to the canonical file.
- `rule/skill`: write to `.agent/rules/<name>.md`, required to be read before execution by the skill body.
- `rule/read`: write to `.agent/rules/<name>.md`, mark `degraded` in the contract index.

**Files in `.claude/rules/` without `paths` are loaded in every session.** Therefore, apart from core, do not generate unscoped rules; core is already inlined, so do not generate `core.md`.

## Bootstrap Contract

`CLAUDE.md` must contain:

1. A one-sentence project description, form, technology stack, and quality budget.
2. Loading strategy: content, layer, trigger conditions, actual mechanism.
3. Skill index: names and trigger conditions.
4. Work loop and verification commands.
5. Runtime conventions: self-check, facts first, authorization boundaries, output, files, tools, memory, plan ledger, platform neutrality.
6. Self-learning locations and breakpoint rules.

When `agent.platforms` has multiple platforms or includes `generic`, write this full contract to `AGENTS.md` and make `CLAUDE.md` a thin entry that points to `AGENTS.md` and records only Claude-specific loading mappings and hook notes; otherwise `CLAUDE.md` is the contract. The contract writes only the index and summaries, not copying rule bodies, profiles, status, decisions, or skill bodies. Wrap the core inline block with `<!-- core:start -->` and `<!-- core:end -->`, with ≤ 60 lines inside.

## Hooks and Scheduling

Mechanism classes, throttling, and degradation follow `protocols/en/maintenance.md`.

- Hooks live in `.claude/settings.json`; hook scripts live under `.claude/hooks/`.
- Lifecycle events usable for maintenance: `SessionStart`, `SessionEnd`, `UserPromptSubmit`, `Stop`, `StopFailure`, `PreToolUse`, `PostToolUse`.
- Use `SessionStart` by default: run the maintenance hook and inject one short reminder when `.agent/agent-health.md` is missing or stale.
- `Stop` may block termination with `decision: block` and a reason, but only when the user opts in; block at most once per session and never for the same pending item.
- Hook output becomes context; keep it to one line and never include secrets.
- Session-bound scheduling uses `CronCreate`; durable jobs persist in `.claude/scheduled_tasks.json`, fire only while the REPL is idle, and recurring jobs expire after 7 days. For long-term cadence, use an operating-system scheduler or CI.
- Skill triggering is model-invoked through `description`; the session skill listing has a budget and may truncate descriptions. Keep descriptions short and trigger-focused, use `paths` for deterministic activation when applicable, and use `/name` for explicit invocation.

## Asset Inventory

Read names and descriptions only, do not copy content, and do not record personal paths.

| Scope | Location |
| --- | --- |
| Project | `.agent/skills/`, `.agent/rules/`, `.claude/skills/`, `.claude/rules/`, `.claude/agents/`, `.claude/commands/`, `.claude/hooks/`, `.claude/settings.json`, `.claude/scheduled_tasks.json`, `CLAUDE.md`, `AGENTS.md` |
| User | `~/.claude/skills/`, `~/.claude/agents/`, `~/.claude/CLAUDE.md` |
| Plugins and tools | Installed plugins, MCP service list |

On conflict, project rules and the user's current statement prevail; third-party content is not adopted by default.

## Loading Strategy

| Layer | Mechanism | Trigger |
| --- | --- | --- |
| L0 | `CLAUDE.md` | Every session |
| L1 | `paths` of `.claude/rules/*.md` | Automatically loaded when matching files are operated on |
| L2 | Thin `.claude/skills/*/SKILL.md` entries read canonical `.agent/skills/*/SKILL.md` and `.agent/rules/*.md` | When the skill is invoked |
| L3 | Contract index points to `.agent/` files | Explicitly read when a trigger is hit |

- Do not use `@import` to pull in on-demand rules; imported content and the referencing file load simultaneously.
- Keep the always-on total within 200 lines; when exceeded, move low-frequency content down to L1 to L3.
- Skill `description` states only trigger conditions; the canonical body states steps and the rule paths to read, while the platform entry only points to it.
- Regenerate `.claude/skills/` and `.claude/rules/` entries after changing `.agent/` content; do not edit generated entries by hand.
- After generation, use `/context` to check Memory files, and the `InstructionsLoaded` hook to check lazy-loading reasons.
- Do not generate rules whose `status` is not `active`; if `review_by` has expired, review first per `protocols/en/evolve.md`.
