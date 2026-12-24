---
name: build
description: Triggers when the user asks to implement a requirement, change functionality, continue development, fix a small issue, or says "develop this", "implement it", or "pick it up". Implements in small steps according to the current project state and self-tests.
id: seed/skill/build
kind: skill
summary: Daily iterative development loop
applies_when: { project.type: any }
requires: [project.type, stack.language, quality.test_level]
grow: on-init
emits: skill/build
verify: Each increment is runnable and the status file is updated
---

# Iterative Development

## Pre-checks

- The current directory must contain `.agent/profile.yaml`; when missing, run `init` first and do not write code directly.
- If the current directory is the seed repository, stop and switch to the target project.
- The base's rules, skills, and contract must be non-empty; an empty directory counts as uninitialized.
- Branch preflight (when `delivery.vcs` is `git`): per VCS-07, read `delivery.branch_strategy` and `delivery.trunk_branch`, run `git status --porcelain` and `git branch --show-current`; when the tree is dirty, confirm the ownership of changes before coding.

## Goal

Turn one clear requirement into a runnable, revertible small increment while keeping project state traceable.

## Reading rules

Before executing, read `.agent/rules/engineering.md`, `design.md`, `vcs.md`, `testing.md`, `generalization.md`, `protocolization.md`, `observability.md`, `debuggability.md`, `traceability.md`, and `security-audit.md`; skip and state if a file does not exist.

## Steps

1. **Read state and run branch preflight**: read `.agent/status.md`, the linked plan, `.agent/backlog.md`, and related rules to confirm the current goal, in-progress tasks, agreements, and blockers; when `delivery.vcs` is `git`, per VCS-07 establish or confirm the task branch and never develop directly on the trunk or an unrelated branch. With `feature-branch`, create `<type>/<task-slug>` from the latest trunk; with `trunk`, confirm the current branch is the latest trunk.
2. **Define the increment**: choose the smallest slice that can be completed and verified within a single session. For a multi-step or multi-session task, copy `.agent/plans/_template.md` to `.agent/plans/<task-slug>.md` and fill it per CTX-04 before coding, including non-goals, acceptance, confirmed agreements, and ordered steps. Decompose first when scope is unclear; do not guess requirements. Distinguish goals from examples per REQ-01, and list non-goals when confirming scope; when multiple reasonable interpretations exist, record the candidate trade-offs per REQ-05.
3. **Confirm the feedback loop**: for an interaction-bearing increment, run one launch-drive-observe cycle from `.agent/environment.md` before coding. When the loop is missing or broken, repair it first, or record the degradation and fall back to TST-09; do not start with business logic.
4. **Search for reuse**: before creating a module, function, or component, use project search means (full-text search, dependency graph, export list) to find existing implementations with the same responsibility and their callers; reuse or extend when a usable implementation exists, otherwise explain the reason for creating a new one in the delivery summary.
5. **Implement**: follow the rules matching the current phase; change only task-related files. When `quality.test_level` is `strict`, write a failing test first for each slice per TST-05; fix defects per TST-02.
6. **Self-test**: run the test and build commands declared by the project; explain when they cannot run. When a UI or interaction surface exists, run the loop once per slice and attach the evidence location per TST-10; a single launch at the end or a passing build does not count as self-testing. Label the evidence level per TST-07; when self-testing is impossible, output a handoff checklist per TST-09. Write verification data to the system temporary directory, not inside the project; when it must be inside the project, add ignore rules and clean up afterward.
7. **Engineering checks and plan reconciliation**: run the formatting, lint, and type-check commands declared by the profile; fix any failure before continuing. Update the current plan step with its status and evidence, and record any scope, order, or acceptance change per CTX-05.
8. **Pre-commit checks**: confirm the diff contains only the changes intended for this task, with no generated artifacts, credentials, local configuration, or verification leftovers; generate the commit message per the commit convention.
9. **Commit**: commits, pushes, and history rewrites are operations that require authorization. When the user has not explicitly authorized them, provide only commit suggestions and commands, do not execute.
10. **Update state**: mark plan steps done with evidence, move unfinished items to `.agent/backlog.md`, then record the progress summary, next action, and blockers in `.agent/status.md`; write decisions to `.agent/decisions.md`. When a decision establishes a new rule or agreement, register it in `.agent/rule-constraints.md` with a programmatic constraint per ENG-09 or a text-only exception. Do not copy step detail into status.
11. **Deliver**: provide a change summary (including reuse or new-creation conclusions), verification commands and results, commit status, the current task branch, and merge/cleanup suggestions; merging and branch deletion require authorization.

## Completion criteria

- The increment is runnable, and test results come from this actual execution.
- The task branch is established or confirmed per VCS-07, and the starting tree is clean or the ownership of existing changes is confirmed by the user.
- Formatting, lint, and type checks pass as required by the profile.
- The workspace has no verification leftovers, and the diff contains only the changes intended for this task.
- Commits are completed per convention, or a commit suggestion awaiting authorization is clearly provided.
- The status file is consistent with the code, the plan steps match actual evidence, and no agreed item exists only in conversation.
- No undocumented dependency or configuration changes are introduced.
- Existing implementations were searched before creating a shared unit, and the delivery summary explains the reuse or new-creation reasoning.
- Interaction-bearing increments have loop evidence from this run, and reusable drive scripts are committed or referenced.
- Rules or agreements established this round are registered in `.agent/rule-constraints.md` with a programmatic constraint or a text-only exception per ENG-09.

## Prohibited

- Implementing multiple unrelated requirements at once.
- Developing a task directly on the trunk or an unrelated branch; silently carrying the user's uncommitted changes into the task branch.
- Replacing actual execution with "should work".
- Overwriting or discarding the user's existing uncommitted changes.
- Creating a unit that overlaps with existing implementations without searching first.
- Performing irreversible operations without confirmation.
- Judging an interaction from code reading or a passing build.
- Establishing a rule or agreement in text only, without a programmatic constraint or a registered exception.
