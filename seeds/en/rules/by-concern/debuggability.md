---
id: seed/rule/concern-debuggability
kind: rule
version: 1
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
trigger: When implementing error handling or diagnostics, reproducing a defect, or designing local investigation
load_via: skill
skills: [build, review, hunt, operate]
summary: Reproducibility, failure context and diagnostic switches
applies_when: { project.type: any }
requires: []
grow: on-init
emits: rule/skill
verify: Each rule can be judged from code, commands or captured failure evidence
---

# Debuggability Rules

## DBG-01 Reproducible entry

**Rule**: Every module and service has a one-command local start or test entry, and the reproduction path is recorded before a defect is fixed.

**Prohibited**: Fixing a defect without an executable reproduction entry or changing code on guesswork.

**Verify**: A fresh session can start the target and reproduce the defect from the recorded steps alone.

## DBG-02 Failure carries context

**Rule**: An error records the operation, the cause chain, the code location, key input identifiers and the environment version; it keeps the correlation identifier defined in OBS-01. Signal emission is governed by OBS-06.

**Prohibited**: Replacing the original cause with a generic message, logging only "failed", or dropping the identifiers that locate the failure.

**Verify**: Each captured failure explains what ran, with which identifiers, and where it stopped.

## DBG-03 Diagnostic switches

**Rule**: Log level, sampling and diagnostic switches are configurable per environment without rebuilding; production defaults to quiet and enables detail only for a bounded scope and time.

**Prohibited**: Verbose diagnostics enabled by default in production, or changing log verbosity only through a code change.

**Verify**: Turning diagnostics on and off requires only configuration, and the observed output matches the declared level.

## DBG-04 Replayable evidence

**Rule**: One operation can be reconstructed from its signals and reproduced from a recorded script or minimal input; a defect fix includes the failing reproduction as a regression check per TST-02, and evidence levels follow TST-07.

**Prohibited**: Relying on one-off terminal probes or screenshots with no recorded input to prove a fix.

**Verify**: Replaying the recorded input reproduces the same conclusion without conversation history.

## DBG-05 Diagnostics stay maintainable

**Rule**: Temporary logs, probes, breakpoints and altered timeouts are removed before commit per VCS-06; retained diagnostics are structured, configurable and have an owner.

**Prohibited**: Leaving debugging leftovers in shared code or committing commented-out diagnostics.

**Verify**: The diff contains no temporary diagnostics, and retained ones follow the logging rules.
