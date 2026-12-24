---
name: review
description: Triggers when the user says "review", "look at the changes", "check the code", "take a look before merging", or "any problems". Reviews current changes, reports defects and rule violations, and does not make unauthorized modifications.
id: seed/skill/review
kind: skill
summary: Change review
applies_when: { project.type: any }
requires: [quality.security_level]
grow: on-init
emits: skill/review
verify: Every reported finding clears the reporting floor and includes a location and evidence
---

# Change Review

## Goal

Find real defects before merge or release instead of restating the diff.

## Reading rules

Before executing, read `.agent/rules/collaboration.md`, `design.md`, `testing.md`, `generalization.md`, `protocolization.md`, `engineering.md`, `observability.md`, `debuggability.md`, `traceability.md`, `security-audit.md`, and the path rules for the changed scope; skip and state if a file does not exist.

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
- **Novel**: not a duplicate of an existing finding, and not a violation of a recorded accepted risk or design decision.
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

- Stop when one full round adds no new finding that clears the floor.
- A new round may only report items at or above the previous round's lowest reported severity; if only lower items remain, stop digging.
- Cap reported findings per round (10 by default) and truncate by severity with a note.

## Completion criteria

- Every reported finding clears the reporting floor; items below it are recorded as observations or to be verified.
- Every finding can be located to specific code or a commit.
- When `delivery.vcs` is `git`, the change starts from a clean task branch per VCS-07, or deviations are listed.
- Commit messages follow the convention, or non-compliant items are listed.
- The conclusion is consistent with the findings.
- Responsibility overlap between new code and existing implementations has been checked, with evidence for the conclusion.
- Interaction changes carry TST-10 evidence at the labeled level, or the pending verification is listed.
- Rules or agreements established in the change are registered in `.agent/rule-constraints.md` with programmatic constraints or registered text-only exceptions per ENG-09.
- No unauthorized modifications, commits, or releases were performed.

## Prohibited

- Listing style preferences as defects.
- Reporting problems without a verdict.
- Directly changing code or committing without authorization.
