---
id: protocol/meta
version: 1
updated: 2026-12-21
review_by: 2027-06-21
status: active
summary: Required metadata and sections for protocol documents
applies_when: { project.type: any }
load: on-demand
trigger: When creating, changing or reviewing a protocol
---

# Protocol Template

This meta-protocol defines how to write and maintain protocol documents. It applies to every file under `protocols/` and to project-level protocols generated from capabilities.

## Metadata

Every protocol starts with the following front matter. Keep the values current per `protocols/en/evolve.md`.

```yaml
---
id: protocol/<name>
version: 1
updated: YYYY-MM-DD
review_by: YYYY-MM-DD
status: active | deprecated | superseded
supersedes: protocol/<name>
summary: one sentence describing the guaranteed result
applies_when: { project.type: any }
load: on-demand
trigger: when this protocol must be loaded
---
```

`supersedes` is present only when the protocol replaces an earlier one.

## Required Sections

Use these sections in order. When a section does not apply, write "Not applicable" with the reason.

| Section | Question to answer |
| --- | --- |
| Purpose | What result does this protocol guarantee? |
| Triggers | When is the protocol entered or skipped? |
| States and transitions | For stateful protocols, list states, transitions, actors, and terminal states |
| Data and locations | Give formats, ID rules, storage locations, retention, and archive policy |
| Mechanisms and degradation | List mechanism classes, the preferred mechanism, fallback chain, and degraded marker |
| Verification | State observable checks or commands |
| Prohibited | List actions that are never allowed |
| References | Link related capabilities, skills, rules, and adapter landing points |

## Rules

- One concern has one protocol; other documents reference it instead of copying details.
- History is append-only: mark old entries `superseded` or `deprecated`; never delete or overwrite in place.
- State changes are explicit; every state and transition has a trigger and a verification path.
- Declare degradation before relying on a mechanism; never claim automation the environment does not provide.
- Keep categories, dimensions, and mechanisms open; extend through configuration, parameters, or new entries.
- When a protocol changes, update its metadata, mirror the change in the other language tree, and update `adapters/` where platform mapping is affected.
- Lifecycle review and version actions follow `protocols/en/evolve.md`.

## Prohibited

- Creating a protocol for a one-off or hypothetical need.
- Copying protocol details into skills, capabilities, or prompts.
- Deleting history or silently changing state semantics.
- Declaring a mechanism without a degradation path.

## Verification

- Every protocol has complete metadata and all required sections.
- Each capability or skill either consumes a protocol or has no shared-state or multi-mechanism need.
- Removing the preferred mechanism still follows a declared degradation path.
- Superseded and deprecated protocols point to a replacement and remain traceable.
