---
id: seed/doc/rule-constraints
kind: doc
summary: Registry of programmatic rule constraints and text-only exceptions
applies_when: { project.type: any }
requires: []
grow: on-init
emits: state/constraints
verify: Every rule has a working constraint entry or a valid text-only exception
---

# Rule Constraints

## Programmatic Constraints

| Rule | Constraint | Quality gate | Verified on |
| --- | --- | --- | --- |
| <rule ID or file#rule> | verify.<key> / script:<path> / hook:<path> / ci:<path> | verify:<key> / hook:<path> / ci:<path> | YYYY-MM-DD |

## Text-Only Exceptions

| Rule | Reason | Owner | Review by | Backlog |
| --- | --- | --- | --- | --- |
| <rule ID or file#rule> | <why no executable constraint exists> | <owner> | YYYY-MM-DD | <backlog ID> |

## Rules

- Every established rule or agreement appears in one of the two tables; do not leave it only in prose.
- `Rule` uses the stable rule ID or `<rule file>#<rule heading>`.
- `Constraint` is one of `verify.<key>` (profile command), `script:<path>` (executable check), `hook:<path>` (hook file), or `ci:<path>` (pipeline file).
- `Quality gate` is one of `verify:<key>`, `hook:<path>`, or `ci:<path>`, and must actually run the registered constraint.
- `Verified on` is the date the constraint last ran and failed as expected.
- A text-only exception records why no executable constraint exists, a responsible owner, a future `Review by` date, and an open backlog item in `.agent/backlog.md` that tracks conversion.
- When a constraint is added, move the rule from the exception table to the constraint table; when a `Review by` date passes, re-convert or renew with a new dated record.
