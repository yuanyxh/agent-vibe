---
id: knowledge/observability
kind: knowledge
summary: Logs, metrics, traces, audit trail, and error reporting
applies_when: { project.type: any }
triggers: [designing observability, locating online issues, establishing monitoring, integrating error reporting, designing audit or traceability]
sources: [User design document "App Traces and Exception Reporting", rule seeds OBS-01 to OBS-06, DBG-01 to DBG-05, and TRC-01 to TRC-06]
version: 2
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
---

# Observability

## Problem

When the system has problems, detect them before users perceive them at scale and locate the cause quickly; when state changes, reconstruct who did what and why.

## Patterns

- **Correlation identifier**: created once at the entry, inherited by asynchronous work and downstream calls, and used to join signals of one operation; never regenerated per hop.
- **Structured logs**: time, level, correlation ID, event, key fields; avoid large free-text blocks.
- **Metrics**: success rate, latency, throughput, and resource usage on critical paths, scoped to background jobs and scheduled tasks too.
- **Tracing**: propagate the correlation ID across services to reconstruct the full path of one request.
- **Failure signals**: failures, retries, timeouts, degradations, and fallbacks emit a signal with the correlation ID and reason.
- **Error reporting**: crashes and exceptions carry stack traces, cause chain, version, environment, and user-agnostic identifiers; deduplicate and aggregate.
- **User traces**: sequences of key operations for reproduction; collection must meet privacy requirements.
- **Audit trail**: state-changing operations record actor, time, object, action, result or before-and-after values, and the correlation ID; append-only and queryable.
- **Change lineage**: requirements, decisions, commits, tests, and release artifacts cross-reference; a release records version, commit, and effective configuration.
- **Retention and integrity**: audit records, verification evidence, and release records declare retention, source, timestamp, and access scope; immutable or tamper-evident.
- **Alerting**: every alert has impact, judgment basis, and handling action; delete alerts with no action item.
- **Redaction**: logs, traces, and audit records must not record credentials, tokens, or sensitive personal data; access follows the declared scope.

## Trade-offs

| Means | Cost | Suitable for |
| --- | --- | --- |
| Logs | High storage | Details and auditing |
| Metrics | Low | Trends and alerting |
| Tracing | Medium | Cross-service location |
| User traces | Privacy risk | Reproducing user issues |
| Audit trail | Storage and compliance cost | Attributing state changes and responsibility |
| Retained evidence | Storage and privacy risk | Reconstruction, disputes, and review |

## Verification

- Artificially induced failures can be located through metrics or logs.
- Logs for the same request can be joined by correlation ID.
- Each failure branch emits a signal with the correlation ID and cause.
- Any state change can be answered from the audit record for actor, time, object, and result.
- Sampled records declare a retention policy, contain no sensitive fields, and reject access outside the declared scope.
- Alerts map to handling steps.

## Counterexamples

- Logging only, without correlation IDs, or each hop generating its own identifier.
- Recording full request bodies and tokens.
- Catching an error and continuing with no signal.
- Alerts without action items.
- Sampling rates too low, losing critical issues.
- Audit records that can be edited in place, or evidence stored without a retention period.
- A release that cannot be mapped back to a commit or requirement.

## Boundaries

Rules are in `observability.md`, `debuggability.md`, and `traceability.md`; debugging techniques are in `debugging-playbook.md`; development interaction evidence is in `interaction-observability.md`.

## Sources

User "App Traces and Exception Reporting"; rule seeds OBS-01 to OBS-06, DBG-01 to DBG-05, and TRC-01 to TRC-06.
