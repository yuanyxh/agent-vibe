# Bootstrap Generation Protocol

init is only responsible for instantiating seeds into a developable engineering base; it is not responsible for implementing business functionality.

## Prerequisites

- Project profile confirmed.
- Target project path determined and separated from the seed repository.
- Minimum required domain questions covered.

## Artifact Checklist

The following must actually exist and be non-empty in the target project:

| Artifact | Criterion |
| --- | --- |
| `.agent/profile.yaml` | All required fields complete, including `seed_version` |
| `.agent/status.md`, `decisions.md`, `lessons.md`, `backlog.md`, `upgrades.md` | Have initial content |
| `.agent/rule-constraints.md` | Registry template for programmatic constraints and text-only exceptions; tables may start with placeholders |
| `.agent/plans/_template.md` | Plan template exists; task plans are created from it on demand |
| `.agent/memory/README.md`, `INDEX.md` | Exist and the index is searchable |
| `.agent/environment.md` | Contains probe records |
| `.agent/research.md` | Contains version baseline, practice checklist, agent asset inventory, sources, and accept/reject reasons |
| `.agent/upstream-sources.md` | Tracks official sources with cadence and last checked dates |
| `.agent/domains/<name>.md` | One per domain |
| `.agent/knowledge/README.md` | Contains topics and trigger conditions |
| Rule files | Canonical bodies under `.agent/rules/`; `path` scope entries are thin platform entries pointing to canonical; core is inlined per `protocols/en/loading.md` |
| Skill files | At least one canonical skill at `.agent/skills/<name>/SKILL.md`; each configured platform has a thin entry pointing to it; headers contain only platform fields |
| Bootstrap contract | Contains always-on constraints, loading strategy, skill index, work loop, and verification commands; multi-platform projects use `AGENTS.md` as the shared baseline and platform contract files as thin entries |
| Engineering configuration | Formatting, static checks, type checks, ignore rules |
| Local hooks | `pre-commit` and `commit-msg` executable, `core.hooksPath` set, commands consistent with `verify.format` / `verify.lint` |
| PR template | `.github/PULL_REQUEST_TEMPLATE.md` exists when `repo_host=github` |
| Project skeleton | A minimal buildable structure without business functionality |

## Order

1. Create the target directory.
2. Write the status, backlog, upgrades, rule-constraints, upstream-sources, profile (including `seed_version`), and memory index skeleton.
3. Perform environment probing.
4. Write best practices and agent asset inventory conclusions per `protocols/en/research.md`, and register official sources in `.agent/upstream-sources.md`.
5. Generate the project skeleton and engineering configuration.
6. Grow capabilities and domain definitions.
7. Generate the loading checklist per `protocols/en/loading.md`: the layer, trigger, and mechanism for each item.
8. Instantiate canonical rules and skills once under `.agent/`, then generate thin platform entries for every configured platform, writing file by file; creating only directories is forbidden.
9. Generate the bootstrap contract, inlining only always-on content and the index; for multiple platforms or `generic`, write the shared baseline to `AGENTS.md` and platform contract entries as thin pointers.
10. Verify that everything is non-empty, executable, and within budget.
11. Output the base checklist and wait for user confirmation.
12. End init after user confirmation.

## Verification

- Use the directory checklist to confirm every artifact exists and is non-empty.
- Run `scripts/verify-instantiation.sh <target path>` and reduce errors to zero.
- Check research: `.agent/research.md` exists; external facts have sources, versions, and dates; accepted items have mappings; the query date is within `agent.research_review_days`; `.agent/upstream-sources.md` rows are current.
- Run engineering commands: format check, static check, build.
- Check that skill headers contain only platform-recognized fields and rules contain no seed metadata.
- Check shared authority: canonical `.agent/skills` exists; every platform entry points to an existing canonical file; no duplicated rule or skill bodies across platform directories.
- Check loading: always-on ≤ 200 lines, core inlined ≤ 60 lines, no unscoped rules other than core.
- Check that every on-demand item has an actual mechanism; mark degradation when no native mechanism exists.
- Rule registry: `.agent/rule-constraints.md` exists; every established initial rule maps to a constraint or a valid text-only exception.
- Check that the startup read set contains only the contract and status files.
- Any failure must be fixed first; do not proceed to final confirmation.

## Ending

After confirmation, output explicitly:

```text
Base ready: <target path>
For subsequent development, run build in that directory.
```

init ends here. Do not continue implementing business functionality or game logic within init.

## Prohibited

- Creating only empty directories without writing content.
- Developing a business project directly inside the seed repository.
- Mixing base generation and business development in one execution.
- Continuing to write feature code before the base is confirmed.
