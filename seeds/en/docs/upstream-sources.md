---
id: seed/doc/upstream-sources
kind: doc
summary: Registry of external sources that project research and rules depend on
applies_when: { project.type: any }
requires: []
grow: on-init
emits: state/upstream-sources
verify: Each tracked source has a cadence and a current last checked date
---

# Upstream Sources

Track the official sources the project depends on, so research conclusions expire with evidence instead of staying assumed current.

| Source | Scope | Cadence | Last checked |
| --- | --- | --- | --- |
| <official docs, changelog, or standard> | <version, support, security, or migration facts> | <days>d | YYYY-MM-DD |

## Rules

- Use official documentation, release notes, standards, and security advisories; record the source name or URL.
- `Cadence` is an integer number of days followed by `d`; the next check date is `Last checked` plus the cadence.
- Update `Last checked` after each check; when a conclusion changes, update `.agent/research.md`, the affected rule or configuration, and `.agent/decisions.md`.
- The review cadence for research conclusions is `agent.research_review_days` in `.agent/profile.yaml`; the default is 90 days.
- A due row creates a backlog item; do not mark it checked without a source and date.
