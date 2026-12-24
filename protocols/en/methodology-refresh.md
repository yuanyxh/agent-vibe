---
id: protocol/methodology-refresh
version: 1
updated: 2026-12-24
review_by: 2027-03-24
status: active
summary: Periodically re-verify the external standards behind seeds and research conclusions, and route updates through confirmed changes
applies_when: { project.type: any }
load: on-demand
trigger: When review_by or a source check date is due, when an upstream standard changes, or before a seed release
---

# Methodology Refresh Protocol

## Purpose

Keep seed methodology and project research conclusions aligned with current official standards, instead of letting review dates expire without evidence.

## Triggers

- A `review_by` date enters the warning window or expires.
- A tracked source passes its next check date.
- An upstream standard, RFC, or security baseline publishes a change that touches a seed rule or knowledge pack.
- `.agent/research.md` is older than `agent.research_review_days`.
- Before a seed release (`SEEDS_VERSION`).
- A user or maintainer reports a possibly outdated practice.

## States and transitions

| State | Meaning | Next state |
| --- | --- | --- |
| current | Sources checked and conclusions valid | due |
| due | Check date or warning window reached | reviewing |
| reviewing | Current facts compared with stored conclusion | current or updated |
| updated | Version, dates, and changelog refreshed | current |
| retired | Marked deprecated or superseded with replacement | terminal |

## Data and locations

- Seed repository watchlist: `UPSTREAM_SOURCES.md` and `UPSTREAM_SOURCES.zh.md`.
- Project watchlist: `.agent/upstream-sources.md`, generated from `seeds/en/docs/upstream-sources.md`.
- Research brief: `.agent/research.md`; each entry carries source, version, and query date.
- Review cadence: seed `review_by`; project `agent.research_review_days` (default 90).
- Outcomes: seed `CHANGELOG.md` and the affected seed file; project `.agent/research.md`, `.agent/decisions.md`, and `.agent/backlog.md`.

## Mechanisms and degradation

- Preferred: scheduled CI or agent cadence runs the repository self-checks and opens a refresh task.
- Degraded: `scripts/verify-seeds.sh --strict` and `scripts/verify-instantiation.sh` fail on expiry or missing evidence; a maintainer runs the same review manually.
- Source reachability: `scripts/verify-seeds.sh --check-links` checks declared URLs on demand; when unreachable, record the failure and degrade to manual verification instead of declaring the source valid.

## Verification

- `scripts/verify-seeds.sh --strict` warns inside the review window and fails on expired `review_by`, empty `sources`, or expired watchlist rows.
- `scripts/verify-instantiation.sh <project path>` checks `.agent/upstream-sources.md` and research query dates against `agent.research_review_days`.
- Every refresh outcome updates a date or records a decision; no review is marked done without a source and date.

## Prohibited

- Refreshing a rule from model memory, a blog post, or an unverified summary.
- Automatically importing external rule libraries or rewriting seeds without user confirmation.
- Silently deleting history; mark old entries deprecated or superseded instead.
- Claiming an automatic schedule when no scheduler or CI job exists.

## References

- `protocols/en/research.md`
- `protocols/en/evolve.md`
- `protocols/en/maintenance.md`
- `seeds/en/capabilities/best-practices.md`
- `seeds/en/capabilities/knowledge.md`
- `seeds/en/skills/steward/SKILL.md`
- `seeds/en/docs/upstream-sources.md`
