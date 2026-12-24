# Upstream Sources

This registry lists the external standards that seed methodology depends on and the cadence for re-verifying them. Follow `protocols/en/methodology-refresh.md` when a row is due. The default owner is the seed repository maintainer; note a different owner in the Scope cell when needed.

| Source | Scope | Cadence | Last checked |
| --- | --- | --- | --- |
| Language and runtime release notes | Support windows, deprecations, EOL | 90d | 2026-12-24 |
| Framework and library changelogs | Breaking changes, migration guides | 90d | 2026-12-24 |
| Standards and RFCs | Protocol, interoperability, and security requirements | 180d | 2026-12-24 |
| Security baselines and advisories | Audit, supply chain, and vulnerability guidance | 90d | 2026-12-24 |
| Agent platform documentation | Skill, rule, hook, and loading mechanisms | 60d | 2026-12-24 |
| Package manager advisories | Lockfile, audit, and upgrade practices | 60d | 2026-12-24 |

## Rules

- Each check updates `Last checked`; when a source changes a rule or knowledge pack, update the affected seed, its `updated` and `review_by`, and `CHANGELOG.md`.
- `Cadence` uses `<days>d`; the next check date is `Last checked` plus the cadence.
- Add a source when a new external standard enters a seed; remove a row only with the reason recorded in `CHANGELOG.md`.
- External rule libraries remain manual inspiration only; never sync them automatically.
