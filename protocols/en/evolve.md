# Evolution Protocol

Rules, capabilities, and skills all have lifecycles and must be reviewable, replaceable, and deprecable.

## Metadata

Rule-type seeds must contain:

| Field | Meaning |
| --- | --- |
| `version` | Integer, incremented on each substantive change |
| `updated` | Last modified date |
| `review_by` | Date by which review is required; defaults to three months later |
| `status` | active / deprecated / superseded |
| `load` | always / on-demand |
| `load_via` | path / skill / read, maintained per `protocols/en/loading.md` |
| `verify` | Executable verification entry (command, script, or assertion), or the reason a rule remains text-only |

## Review Triggers

- `review_by` expires.
- A major version change occurs in a dependency or platform.
- An incident, regression, or user correction occurs.
- Conflicting rules of the same kind appear.
- A rule's programmatic constraint is removed, disabled, or stops running in the quality gate.

## Review Actions

1. Verify whether the rule is still consistent with current facts.
2. Verify the rule's programmatic constraint still exists and runs in the quality gate; if missing, repair it or register a text-only exception with reason, owner, `review_by`, and a backlog item.
3. If consistent, update only `review_by`.
4. If adjustment is needed, increment `version` and state the reason for the change.
5. When superseded, mark it `superseded` and point to the new rule number; do not delete the original text.
6. When no longer applicable, mark it `deprecated` and state the reason and replacement.

## Prohibited

- Silently deleting rules or rewriting history.
- Allowing expired rules to remain active in generation.
- Writing project-specific experience into the general layer without user confirmation.

## Output

Write review results to the project status or the seed repository change log, including date, conclusion, and rationale.
