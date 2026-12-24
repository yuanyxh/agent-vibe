---
id: seed/rule/concern-traceability
kind: rule
version: 1
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
trigger: When designing state changes, audit records, change lineage or evidence retention
load_via: skill
skills: [build, review, operate, ship]
summary: Audit trail, change lineage and evidence retention
applies_when: { project.type: any }
requires: []
grow: on-init
emits: rule/skill
verify: Each rule maps to a queryable record, audit entry or derivable link
---

# Traceability Rules

## TRC-01 State changes audited

**Rule**: State-changing operations record who, when, which object, what action, the result or before-and-after values, and the correlation identifier; the record is append-only and queryable.

**Prohibited**: Mutating business state with no attributable record, or editing audit records in place.

**Verify**: Any state change can be answered from the audit record for actor, time, object and result.

## TRC-02 End-to-end reconstruction

**Rule**: One business operation can be reconstructed from entry through internal steps and external calls to the final state using the identifier defined in OBS-01, across synchronous and asynchronous boundaries. This rule owns reconstruction and query.

**Prohibited**: Linking the stages of one operation by approximate time or manual guesswork.

**Verify**: Given one identifier, the full path of the operation is queryable in order.

## TRC-03 Change lineage

**Rule**: Requirements, decisions, commits, tests and release artifacts reference each other per VCS-02, DPL-04 and DOC-04; a release records its version, source commit and effective configuration.

**Prohibited**: Releases or changes that cannot be mapped back to the requirement, decision or test that justifies them.

**Verify**: Starting from a release artifact or a requirement, the corresponding commits and verification evidence are reachable.

## TRC-04 Decision records preserved

**Rule**: Decisions and agreements record the options, rationale, effective scope, owner and rollback per DEC-01 and DEC-03; later changes supersede them with a new record instead of rewriting the old one.

**Prohibited**: Overwriting past decisions or keeping an agreement only in conversation.

**Verify**: Every effective rule or decision points to a dated record with its source and superseded chain.

## TRC-05 Evidence retention and integrity

**Rule**: Audit records, verification evidence and release records declare their retention period, source, timestamp and access scope; they are immutable or tamper-evident.

**Prohibited**: Storing evidence without a retention period or allowing unmarked modification of audit records.

**Verify**: Sampled records show a declared retention policy, and any modification is detectable.

## TRC-06 Trace data privacy

**Rule**: Audit and evidence records follow the redaction rules of OBS-04; access to retained records is limited to the declared scope and is auditable.

**Prohibited**: Writing raw credentials or sensitive personal data into audit or evidence records, or accessing retained records outside the declared scope.

**Verify**: Sampled records contain no sensitive fields, and unauthorized access is rejected.
