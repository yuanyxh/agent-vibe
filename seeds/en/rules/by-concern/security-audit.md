---
id: seed/rule/concern-security-audit
kind: rule
version: 1
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
trigger: When designing or operating security audit, handling sensitive operations, reviewing access, or auditing dependencies and secrets
load_via: skill
skills: [build, review, ship, operate]
summary: Security audit scope, event records, access review and security checks
applies_when: { project.type: any }
requires: [quality.security_level]
grow: on-init
emits: rule/skill
verify: Each rule maps to an audit record, executable check or dated review conclusion
---

# Security Audit Rules

## AUD-01 Scope scales with security level

**Rule**: Security audit covers authentication success and failure, privilege and permission changes, sensitive data access, export or deletion, secret and configuration changes, and dependency changes. The minimum scope follows `quality.security_level`: `basic` covers authentication and privilege changes; `standard` adds sensitive data access and dependency or configuration changes; `high` adds periodic access review, anomaly detection and independent audit review.

**Prohibited**: Running security audit only ad hoc after incidents, or covering less than the declared security level.

**Verify**: For the declared level, each required event class produces an audit record.

## AUD-02 Denied and successful actions both recorded

**Rule**: Every security audit event records actor, time, object, action, result, source, and correlation ID; denied attempts are recorded with the same fields as allowed ones.

**Prohibited**: Recording only successful actions, or omitting the actor, object or source.

**Verify**: Sampled events answer who did what, when, to which object, with what result and from where; denied attempts are present.

## AUD-03 Separate, tamper-evident storage

**Rule**: Audit records are separated from business logs, append-only, and readable only within the declared access scope; per TRC-05 they are immutable or tamper-evident, and redaction follows OBS-04 and TRC-06.

**Prohibited**: Editing or deleting audit records from business code or administration, keeping them only inside mutable business logs, or recording credentials and raw sensitive payloads.

**Verify**: Any modification is detectable, access outside the declared scope is rejected, and sampled records contain no sensitive fields.

## AUD-04 Periodic access review

**Rule**: When `quality.security_level` is `high` or compliance requires it, privileged accounts, roles, tokens, keys and service accounts are reviewed at the declared cadence and revoked on role change or offboarding; each review records scope, reviewer, date, findings and actions.

**Prohibited**: Keeping privileges without an owner or expiry, or reporting a review without a dated record.

**Verify**: Every privilege has an owner, the latest review is within cadence, and revoked privileges no longer work.

## AUD-05 Executable security checks

**Rule**: Secret scanning, dependency vulnerability audit and static security analysis, where the ecosystem provides it, are executable checks wired into local hooks or CI per ENG-08; findings are triaged by severity with a fix or accepted-risk record per the supply-chain capability.

**Prohibited**: Treating a passing build as a security audit, or leaving high-severity findings without a handling record or acceptance reason.

**Verify**: Each check has a command with a deterministic exit code, and every high-severity finding maps to a fix or accepted-risk record.

## AUD-06 Security review for high-risk changes

**Rule**: Changes touching authentication, authorization, payment, credentials, encryption, external exposure or data deletion pass a recorded security review before release, covering data flow, trust boundaries, abuse cases and rollback; the reviewer and conclusion are recorded.

**Prohibited**: Releasing a high-risk change without a recorded security review conclusion.

**Verify**: For each high-risk change, a dated review record with reviewer and conclusion is reachable from the release record.

## AUD-07 Secret lifecycle audit

**Rule**: Issuance, rotation, revocation and suspected-exposure events of credentials, tokens and keys are recorded; after suspected exposure the secret is rotated and the incident record references the rotation, per SEC-02 and SEC-06.

**Prohibited**: Sharing long-lived credentials without an owner or rotation plan, or leaving a suspected-exposure secret in use.

**Verify**: Every secret has an owner and rotation record, and exposure records link to completed rotation.

## AUD-08 Audit failure is visible

**Rule**: Audit write failure, audit gap or security check failure emits a signal with the reason per OBS-06; the affected sensitive operation blocks or records an explicit degradation, and the failure is handled as an incident.

**Prohibited**: Silently dropping audit records or continuing sensitive operations with a broken audit path.

**Verify**: Simulating an audit sink failure causes an explicit failure or recorded degradation and a visible signal.
