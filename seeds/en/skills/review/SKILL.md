---
name: review
description: Triggers when the user says "review", "look at the changes", "check the code", "take a look before merging", or "any problems". Reviews current changes from a clean, isolated perspective, reports defects and rule violations, and does not make unauthorized modifications.
id: seed/skill/review
kind: skill
summary: Change review
applies_when: { project.type: any }
requires: [quality.security_level]
grow: on-init
emits: skill/review
verify: Every reported finding clears the reporting floor and includes a location and evidence; each round uses clean input and shares no review data with other rounds
---

# Change Review

## Goal

Find real defects before merge or release instead of restating the diff. Judge from repository facts alone, without specific background or previous review context.

## Reading rules

Before executing, read `.agent/rules/collaboration.md`, `design.md`, `testing.md`, `generalization.md`, `protocolization.md`, `engineering.md`, `observability.md`, `debuggability.md`, `traceability.md`, `security-audit.md`, and the path rules for the changed scope; skip and state if a file does not exist.

## Clean input

Start every review from a clean perspective: the only inputs are the change itself (workspace status, commit history, diff, affected files), authoritative rules, and executable checks (tests, lint, type checks, commands).

Do not inject or use specific non-review information:

- Prior review reports, findings, conclusions, severity ratings, or to-verify lists.
- Implementation narrative, author explanations, task plans, progress or status notes, and remembered decisions that are not in authoritative project records.
- The delegator's hypotheses, suspected locations, expected answers, or analysis process.
- Personal, project, account, or environment specifics unrelated to the change (names, paths, IDs, concrete configuration values).
- Claims such as "known issue", "already fixed", or "accepted risk" without a backing record in the repository.

When a review is delegated, pass only the goal, boundaries, acceptance criteria, and resource locations per `delegate` and COL-08; the reviewer reads the repository directly and forms its own conclusions. Authoritative rule records (for example `.agent/rule-constraints.md` and `quality.security_level`) are read as constraints, not as hints about where defects should be.

## Steps

1. **Determine scope**: read the workspace status, commit history, and diff; distinguish committed changes, uncommitted changes, and the user's pre-existing changes.
2. **Check by priority**: correctness, security and privacy, data consistency, error handling, observability, debuggability and traceability (critical-path signals, correlation identifiers, failure context, audit records and change lineage), security audit (audit records, access review, executable security checks, high-risk change review per `quality.security_level`), reuse and abstraction (duplicate implementations, premature abstraction, circular dependencies), test coverage, interaction evidence for changed surfaces per TST-10, branch base and workspace hygiene, commit conventions and atomicity, formatting and lint results, rule violations, and rule enforcement (new rules are registered in `.agent/rule-constraints.md` with programmatic constraints or registered text-only exceptions per ENG-09).
3. **Verify assumptions**: report only what can be confirmed from code, tests, or commands; mark uncertain items as to be verified.
4. **Output findings**: keep only items that clear the reporting floor; order by severity; each includes file and line number, problem, trigger condition, and recommended action.
5. **Conclusion**: clearly state mergeable, needs changes, or blocked.

## Reporting floor

A finding enters the report only when all six conditions hold. Reviewing may continue deeper; the floor governs what is reported, not how far to look.

- **Reachable**: a concrete trigger path exists from a real entry (user input, external data, public API, configuration, dependency callback), and existing validation, authorization, rate limiting, and type constraints do not block it. Assumptions such as a caller failing to validate, a wrong configuration, or an extreme concurrent interleaving do not count.
- **Observable impact**: the consequence is statable as a wrong result, data corruption or loss, privilege or boundary breach, crash, unrecoverable resource leak, or clear performance regression.
- **Severity**: at least medium by default. Low and informational items are observations, not findings, unless full coverage is explicitly requested.
- **Evidence**: a code, test, or command evidence chain with confidence at least 0.7. Weaker items are marked to be verified and do not block.
- **Novel**: not a duplicate of another finding in the same round, and not a violation of a recorded accepted risk or design decision in authoritative project records.
- **Attribution**: inside the change's impact scope, or made reachable by the change. Unrelated pre-existing defects are listed separately and do not affect the conclusion.

## Pre-blocked exclusions

Do not report a problem when any of the following already blocks it:

- Upstream input validation, authorization, rate limiting, or idempotency covers the path.
- The type system, compiler, or schema enforces the invariant.
- The internal invariant is guaranteed by a verified caller.
- The code is test, example, debug, generated, or dead code.
- Exploiting it requires the attacker to already hold equivalent privileges.
- It is a recorded, accepted tradeoff.

## Output layers

- **Finding**: clears the floor and is counted in the conclusion.
- **To verify**: evidence is insufficient; listed without a verdict and not blocking.
- **Observation**: low, informational, style, or refactoring suggestion; excluded from the conclusion.

## Convergence

- A full round over the current diff that produces no finding clearing the floor is converged.
- Each round applies the same reporting floor independently; a round does not inherit a severity threshold, cap, or exclusion list from an earlier round.
- Cap reported findings per round (10 by default) and truncate by severity with a note.

## Round isolation

Each review round is an independent, sealed run:

- Start each round in a fresh context (new session or sub-agent) with no prior review transcript, findings, notes, or conversation history; do not reuse an agent's memory of an earlier round.
- Review data is not shared between rounds: no findings, to-verify items, observations, scores, hypotheses, or conclusions are passed as input, written to shared state, or used to steer the next round.
- Each round reads the clean input set from the repository at its own start time and applies the same reporting floor; each round judges only what it actually observes.
- Do not ask another round to confirm, refute, or extend a specific finding; do not carry a prior round's checklist into the next round.
- Aggregate results only after all rounds finish, in a separate step that did not perform the reviews. Aggregation compares sealed outputs and resolves duplicates; it never feeds one round's output back into another round.
- If multiple rounds run in one session, explicitly discard prior review context before starting a new round and do not read the previous round's report.

## Completion criteria

- Every reported finding clears the reporting floor; items below it are recorded as observations or to be verified.
- Every finding can be located to specific code or a commit.
- When `delivery.vcs` is `git`, the change starts from a clean task branch per VCS-07, or deviations are listed.
- Commit messages follow the convention, or non-compliant items are listed.
- The conclusion is consistent with the findings.
- Responsibility overlap between new code and existing implementations has been checked, with evidence for the conclusion.
- Interaction changes carry TST-10 evidence at the labeled level, or the pending verification is listed.
- Rules or agreements established in the change are registered in `.agent/rule-constraints.md` with programmatic constraints or registered text-only exceptions per ENG-09.
- Every round used only clean input and shared no review data with other rounds; any input deviation is listed.
- No unauthorized modifications, commits, or releases were performed.

## Prohibited

- Listing style preferences as defects.
- Reporting problems without a verdict.
- Directly changing code or committing without authorization.
- Injecting specific background, prior findings, conclusions, or suspected locations into a review prompt or context.
- Reusing a previous round's findings, notes, or context as input to another round, or aggregating before all rounds are sealed.
