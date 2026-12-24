---
id: knowledge/security-audit
kind: knowledge
summary: Security audit events, tamper-evident storage, access review, executable checks and high-risk change review
applies_when: { project.type: any }
triggers: [designing security audit, handling sensitive operations, reviewing privileges, auditing dependencies or secrets]
sources: [rule seeds AUD-01 to AUD-08, SEC-01 to SEC-06, TRC-01 to TRC-06 and OBS-04, OBS-06, OWASP logging and monitoring guidance, access review practice]
version: 1
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
---

# Security Audit

## Problem

Security-relevant actions must be attributable, reviewable and tamper-evident; without a fixed event scope, protected storage and review cadence, abuse and credential leakage are discovered too late or cannot be proven.

## Patterns

- **Event taxonomy**: record authentication success and failure, privilege and permission changes, sensitive data access, export or deletion, secret and configuration changes, and dependency changes.
- **Event fields**: actor, time, object, action, result, source, and correlation ID; record denied attempts with the same fields as allowed ones.
- **Level-based scope**: `basic` covers authentication and privilege changes; `standard` adds sensitive data access and dependency or configuration changes; `high` adds periodic access review, anomaly detection and independent audit review.
- **Separated storage**: keep audit records apart from business logs, append-only, readable within a declared scope, immutable or tamper-evident, with a declared retention period.
- **Redaction**: exclude or mask credentials and sensitive personal data; do not store raw sensitive payloads in audit records.
- **Access review**: give each privilege an owner and expiry, review privileged accounts, roles, tokens, keys and service accounts on cadence, revoke on role change or offboarding, and record scope, reviewer, date, findings and actions.
- **Executable checks**: wire secret scanning, dependency vulnerability audit and static security analysis into hooks or CI with deterministic exit codes; triage findings by severity with a fix or accepted-risk record.
- **High-risk change review**: review authentication, authorization, payment, credential, encryption, external exposure and data deletion changes for data flow, trust boundaries, abuse cases and rollback; record reviewer and conclusion.
- **Secret lifecycle**: record issuance, rotation, revocation and suspected exposure; rotate on suspicion and link the incident record to the rotation.
- **Failure handling**: audit sink failure, audit gap or check failure emits a signal, blocks the sensitive operation or records an explicit degradation, and is handled as an incident.

## Trade-offs

| Means | Cost | Suitable for |
| --- | --- | --- |
| Append-only audit store | Storage and write design | Attribution and tamper evidence |
| Secret scanning | False positives and setup time | Preventing credential leakage |
| Dependency audit | Network and update maintenance | Supply-chain vulnerabilities |
| Static security analysis | Noise triage and baseline work | Code-level security defects |
| Periodic access review | Manual effort per cycle | Privileged access and compliance |

## Verification

- For the declared security level, each required event class produces an audit record.
- Sampled events answer actor, time, object, result and source; denied attempts are present.
- Any modification to audit records is detectable, and access outside the declared scope is rejected.
- Every privilege has an owner, the latest review is within cadence, and revoked privileges no longer work.
- Every security check has a deterministic exit code, and high-severity findings map to a fix or accepted-risk record.
- Simulating an audit sink failure produces a visible signal and an explicit failure or recorded degradation.

## Counterexamples

- Logging only successful actions or omitting the actor and object.
- Keeping audit records only in mutable business logs that administrators can edit.
- Storing audit evidence without a retention period or access scope.
- Sharing long-lived credentials without an owner or rotation plan.
- Treating a passing build as a security audit.
- Releasing a high-risk change without a recorded security review.
- Silently dropping audit records when the audit path fails.

## Boundaries

Rules are in `security-audit.md` (AUD-01 to AUD-08); security bottom lines are in `safety.md` (SEC-01 to SEC-06); audit record structure, retention and privacy are in `traceability.md` (TRC-01, TRC-05, TRC-06); redaction and signal emission are in `observability.md` (OBS-04, OBS-06); authentication and authorization patterns are in `authn.md` and `authorization.md`.

## Sources

Rule seeds AUD-01 to AUD-08, SEC-01 to SEC-06, TRC-01 to TRC-06, OBS-04, and OBS-06; OWASP logging and monitoring guidance; access review practice.
