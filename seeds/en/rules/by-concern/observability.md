---
id: seed/rule/concern-observability
kind: rule
version: 2
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
trigger: When designing, implementing or operating logging, metrics, tracing, alerting or cost tracking
load_via: skill
skills: [build, review, operate]
summary: Observability signals, alerts and cost
applies_when: { project.type: any }
requires: []
grow: on-init
emits: rule/skill
verify: Each rule corresponds to a queryable signal
---

# Observability Rules

## OBS-01 Critical paths observable

**Rule**: Core user paths, background jobs and scheduled tasks have success, failure and latency signals with correlatable trace identifiers; asynchronous work inherits the identifier from its trigger. This rule owns identifier creation and propagation; DBG-02 keeps it on errors and TRC-02 reconstructs one operation with it.

**Prohibited**: Production incidents being discoverable only through user feedback; each hop generating its own identifier for one operation.

**Verify**: After artificially inducing a failure, it can be located in metrics, logs or traces by one identifier.

## OBS-02 Actionable alerts

**Rule**: Every configured alert states the impact, judgment basis and suggested action; alerts with no action item are removed or downgraded.

**Prohibited**: Configuring log anomalies directly as alerts.

**Verify**: Each alert in the list maps to handling steps.

## OBS-03 Visible cost

**Rule**: When the system incurs resource, storage or invocation cost, periodic records exist and abnormal growth can be attributed to a feature, environment or traffic.

**Prohibited**: Not recording cost changes once cost exists.

**Verify**: Cost reports can be split by environment and major feature.

## OBS-04 Logs contain no sensitive information

**Rule**: Do not write credentials, tokens or personal sensitive data into logs or traces. This rule owns redaction for logs and traces; audit and evidence records follow TRC-06.

**Prohibited**: Printing complete request bodies for troubleshooting convenience.

**Verify**: No sensitive fields can be found in sampled logs.

## OBS-05 Structured signals

**Rule**: Logs are structured records with time, level, correlation identifier, event and key fields; metric names, units and labels stay consistent across services.

**Prohibited**: Unstructured free text as the only log form on critical paths; one concept recorded under multiple metric names.

**Verify**: Sampled logs carry the same field schema, and each metric has one definition.

## OBS-06 Failure paths emit signals

**Rule**: Failures, retries, timeouts, degradations and fallbacks emit a signal carrying the correlation identifier and reason. This rule governs whether a signal is emitted; error content and cause chains follow DBG-02.

**Prohibited**: Catching an error and continuing with no signal.

**Verify**: Triggering each failure branch produces a signal with the correlation identifier and cause.
