---
id: seed/rule/concern-protocolization
kind: rule
version: 1
updated: 2026-12-21
review_by: 2027-06-21
status: active
load: on-demand
trigger: When adding or changing a capability with shared state, multiple mechanisms, or repeatable verification
load_via: skill
skills: [build, review]
summary: Protocolize shared, multi-mechanism or repeatable concerns in one authoritative protocol
applies_when: { project.type: any }
requires: []
grow: on-init
emits: rule/skill
verify: Every shared-state or multi-mechanism capability has exactly one authoritative protocol with states, degradation and verification
---

# Protocolization Rules

## PRO-01 Protocolize on real need

**Rule**: Use a protocol when a capability or process satisfies any condition: it carries cross-session or cross-project state; it has multiple replaceable mechanisms or degradation paths; its flow needs repeatable verification. Do not create a protocol for one-off, local, or single-approach work.

**Prohibited**: Pre-building protocols for hypothetical future needs; keeping a shared procedure only in prompts or a single skill body.

**Verify**: Capabilities with shared state, multiple mechanisms, or repeatable verification each point to one protocol; no orphan protocol lacks a consumer.

## PRO-02 Single authoritative source

**Rule**: One concern is defined by one protocol covering states, read and write timing, transition conditions, degradation paths, and verification; capabilities, skills, and rules reference the protocol instead of copying its details.

**Prohibited**: Maintaining the same procedure in multiple documents; skill text diverging from the protocol.

**Verify**: Searching the concern finds one authoritative definition; other locations reference it by path or ID.

## PRO-03 Explicit states and transitions

**Rule**: A stateful protocol lists all states, allowed transitions, triggers, data format and storage location, retention and archive policy; history is never deleted, and superseded items are marked `superseded` with a traceable chain.

**Prohibited**: Implicit state changes; overwriting or deleting history in place; undefined states.

**Verify**: The state table covers every valid path; every state is queryable and supersession is traceable by ID.

## PRO-04 Mechanisms and degradation declared

**Rule**: A protocol declares mechanism classes, the preferred mechanism, the ordered degradation chain, and the degraded marker; when the environment lacks the preferred mechanism, follow the declared degradation and mark `degraded` in the contract.

**Prohibited**: Claiming automatic mechanisms the environment does not have; failing silently when a mechanism is missing.

**Verify**: Removing the preferred mechanism still runs the flow through the declared degradation path and emits an explicit degraded marker.

## PRO-05 Protocol lifecycle metadata

**Rule**: Every protocol carries `version`, `updated`, `review_by`, `status`, and `supersedes`; review, increment versions, and mark `deprecated` or `superseded` with a replacement per `protocols/en/evolve.md`; mirror protocol changes in `adapters/` and the other language tree.

**Prohibited**: Silently deleting or rewriting protocol history; leaving expired protocols `active`; changing one language tree or adapters without the other.

**Verify**: Repository checks validate protocol metadata and bilingual mirrors; replacement chains are traceable.

## PRO-06 Open extension

**Rule**: Describe protocols through open structures such as states, dimensions, and mechanism classes; extend through configuration, parameters, or new entries so new scenarios fit without changing the protocol core.

**Prohibited**: Adding fixed enums or closed lists for a single case; writing a single measured number into the protocol as a universal constraint.

**Verify**: Adding a mechanism or scenario changes only configuration or entries, not the protocol body.
