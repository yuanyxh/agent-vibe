---
id: knowledge/traceability
kind: knowledge
summary: Audit trail, end-to-end reconstruction, change lineage, and evidence retention
applies_when: { project.type: any }
triggers: [designing audit records, reconstructing one business operation, tracing changes from requirement to release, retaining evidence]
sources: [rule seeds TRC-01 to TRC-06, OBS-01, OBS-04 and DEC-01 to DEC-03, audit logging and data lineage practice]
version: 1
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
---

# Traceability

## Problem

After a change or incident, answer who did what, why it happened, which requirement and decision it came from, and which evidence supports the conclusion; without a declared record boundary, facts are lost or cannot be trusted.

## Patterns

- **Audit record**: state-changing operations write actor, time, object, action, result or before-and-after values, and the correlation ID; records are append-only and queryable.
- **End-to-end reconstruction**: one correlation ID created at the entry links the internal steps and external calls of one operation across synchronous and asynchronous boundaries.
- **Change lineage**: requirements, decisions, commits, tests, and release artifacts reference each other; a release records version, source commit, and effective configuration.
- **Decision record**: options, rationale, effective scope, owner, and rollback are kept; later changes supersede with a new record instead of rewriting the old one.
- **Retention and integrity**: each record class declares retention period, source, timestamp, and access scope; records are immutable or tamper-evident.
- **Access and redaction**: credentials and sensitive personal data are excluded or masked; access stays within the declared scope and is auditable.

## Trade-offs

| Means | Cost | Suitable for |
| --- | --- | --- |
| Audit table or log | Storage and write amplification | State changes that need attribution |
| Event log or change feed | Ordering and retention design | Reconstructing state and compensating |
| Immutable artifact store | Storage and access management | Evidence, releases, and disputes |
| External provenance graph | Integration and schema maintenance | Cross-service lineage |

## Verification

- Any state change can be answered from the audit record for actor, time, object, and result.
- Given one correlation ID, the full path of an operation is queryable in order.
- Starting from a requirement or a release artifact, the corresponding commits, tests, and evidence are reachable.
- Sampled records show a declared retention policy, and any modification is detectable.
- Access outside the declared scope is rejected, and sampled records contain no sensitive fields.

## Counterexamples

- State changes with no attributable record, or audit records edited in place.
- Linking stages of one operation by approximate time or manual guesswork.
- A release that cannot be mapped back to a commit, requirement, or test.
- Overwriting past decisions, or keeping an agreement only in conversation.
- Evidence stored without a retention period or access scope.
- Writing raw credentials or sensitive personal data into audit or evidence records.

## Boundaries

Rules are in `traceability.md` (TRC-01 to TRC-06); correlation identifier creation is in `observability.md` (OBS-01) and error context in `debuggability.md` (DBG-02); decisions follow `DEC-01` to `DEC-03`; evidence levels follow `TST-07`.

## Sources

Rule seeds TRC-01 to TRC-06, OBS-01, OBS-04, and DEC-01 to DEC-03; audit logging and data lineage practice.
