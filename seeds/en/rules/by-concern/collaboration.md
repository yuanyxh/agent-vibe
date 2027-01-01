---
id: seed/rule/concern-collaboration
kind: rule
version: 3
updated: 2027-01-01
review_by: 2027-06-21
status: active
load: on-demand
trigger: When collaborating with multiple people, reviewing changes or handing off tasks
load_via: skill
skills: [review]
summary: Multi-person collaboration
applies_when: { project.team: "small|large" }
requires: [delivery.branch_strategy]
grow: on-init
emits: rule/skill
verify: Each rule can be checked in the collaboration process; review rounds declare clean input and isolation
---

# Collaboration Rules

## COL-01 Reviewable changes

**Rule**: Each change states the background, approach, impact and verification method; keep it small and focused so others can understand it.

**Prohibited**: Committing large mixed changes that cannot be reviewed.

**Verify**: Reviewers can judge correctness without relying on the author's explanation.

## COL-02 Contract first

**Rule**: For changes to interfaces, data models and configuration items, update the documentation and version first, then change the implementation.

**Prohibited**: Changing the implementation before updating the documentation, causing passive breakage for callers.

**Verify**: The change order of contract documents and implementation is traceable.

## COL-03 Decisions recorded

**Rule**: Architectural choices and irreversible decisions are written to the decision log, including alternatives and reasons for abandonment.

**Prohibited**: Key decisions existing only in conversations or in someone's head.

**Verify**: New members can understand the decision context from the decision log.

## COL-04 Explicit review responsibility

**Rule**: Key modules have designated reviewers or owners; review comments must be addressed or explicitly declined.

**Prohibited**: Modules with no owner and review comments with no response.

**Verify**: The module list has owners; review records have conclusions.

## COL-05 Conflict avoidance

**Rule**: Split tasks by module or file boundaries; long-running tasks synchronize with the trunk periodically to avoid large-area conflicts.

**Prohibited**: Multiple people rewriting the same area at the same time.

**Verify**: Merge conflict size stays manageable, and task splits have boundary descriptions.

## COL-06 Changelog

**Rule**: User-facing changes are written to the changelog, describing additions, fixes, breaking changes and migration methods.

**Prohibited**: Breaking changes without migration instructions.

**Verify**: Every release version has a corresponding changelog entry.

## COL-07 Handoff-ready

**Rule**: When a task is interrupted, update the status file with what is done, what is not done, risks and next steps.

**Prohibited**: Relying on verbal handoff.

**Verify**: Others can continue the task using only the status file.

## COL-08 Minimal delegation context

**Rule**: When handing a task to a sub-agent or parallel worker, pass only the goal, hard constraints, acceptance criteria and resource locations; the executor reads the project context and decides independently.

**Prohibited**: Passing technology selection, implementation steps, project profile values, expected answers or your own analysis process.

**Verify**: Delegation content contains none of the prohibited items; execution results are based on repository facts rather than the delegator's conclusions.

## COL-09 Shared agent baseline

**Rule**: In multi-person or mixed-Agent teams, keep shared rules, skills, and state in `.agent/` and the shared contract in `AGENTS.md`; platform adapter files are thin generated entries that reference canonical files and must not carry forked rule or skill bodies. Regenerate and verify platform entries after changing shared content.

**Prohibited**: Hand-editing generated platform entries or maintaining divergent copies of the same rule or skill across platforms.

**Verify**: Every platform entry points to an existing canonical file under `.agent/`; regenerating produces no unexplained diff.

## COL-10 Clean isolated review

**Rule**: Review rounds start from clean input (the change, authoritative rules, and executable checks only) and run in isolated contexts; no specific background, prior findings, conclusions, or review data is passed between rounds. Aggregate sealed outputs only after all rounds finish.

**Prohibited**: Supplying implementation narrative, suspected locations, expected answers, prior review reports, or remembered conclusions to a reviewer; reusing one round's findings, notes, or context as input to another round.

**Verify**: Review records state the input scope and round isolation; delegation content contains no prohibited items and no round's prompt cites an earlier round's output.
