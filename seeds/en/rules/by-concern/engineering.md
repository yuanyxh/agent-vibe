---
id: seed/rule/concern-engineering
kind: rule
version: 4
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
trigger: When configuring formatting, static analysis, type checking or local hooks
load_via: skill
skills: [build]
summary: Engineering baseline
applies_when: { project.type: any }
requires: [quality.format, quality.lint]
grow: on-init
emits: rule/skill
verify: Each rule has an executable command or configuration entry; established rules have a programmatic constraint or a registered text-only exception
---

# Engineering Rules

## ENG-01 Unified formatting

**Rule**: Commit the formatting tool and configuration, and run them before committing; do not adjust formatting by hand.

**Prohibited**: Multiple styles in the same file, or formatting that produces unrelated diffs.

**Verify**: The formatting command is idempotent, and repeated execution produces no new changes.

## ENG-02 Static analysis

**Rule**: Commit the lint rule set and include it in the quality gate; fix existing violations before enabling new rules.

**Prohibited**: Suppressing warnings in bulk with ignore comments.

**Verify**: The lint command exits with code 0, and every ignored item has a rationale.

## ENG-03 Strong type checking

**Rule**: Strong type checking is mandatory: whenever the language or ecosystem supports static types, enable strict checking and include the type-check command in the quality gate; public interfaces must have complete type annotations; non-strong type definitions (including implicit arbitrary types, dynamic typing, missing annotations, and type assertions that bypass checks) are prohibited unless necessary, and every exception must state its reason and stay within the smallest boundary.

**Prohibited**: Bypassing checks with arbitrary types; introducing non-strong type definitions without a recorded reason.

**Verify**: The strict type-check command passes; the public interface list has complete annotations; every non-strong type definition has a recorded reason and the smallest boundary.

## ENG-04 Consistent editors

**Rule**: Unify line endings, encoding, indentation and trailing whitespace, and commit the configuration.

**Prohibited**: Depending on individual editor settings.

**Verify**: Checkout in different environments produces no formatting diffs.

## ENG-05 Dependency locking

**Rule**: Commit the lock file and install using locked versions.

**Prohibited**: Floating versions that lead to inconsistent build results.

**Verify**: Installation in a clean environment succeeds using the lock file.

## ENG-06 Local and CI consistency

**Rule**: Local hooks and CI run the same set of commands; hook failures block commits or merges.

**Prohibited**: Passing locally but failing in CI, or vice versa.

**Verify**: The command lists on both sides match.

## ENG-07 Generated artifacts not committed

**Rule**: Build artifacts, caches, coverage reports and verification data do not enter version control.

**Prohibited**: Substituting committed generated artifacts for reproducible builds.

**Verify**: Ignore rules cover every category of generated artifacts.

## ENG-08 Programmatic detection

**Rule**: Programmatic detection is mandatory: every check, validation, and defect detection must be implemented as executable commands, scripts, assertions, or automated rules wired into local hooks and CI; manual inspection may supplement it but never replace it.

**Prohibited**: Relying on manual reading, experience, or memory to detect formatting, static, type, dependency, or regression issues; documenting a check without an executable entry point.

**Verify**: Every check has an executable command or script with a deterministic exit code, and a failing check fails the quality gate.

## ENG-09 Rules are executable constraints

**Rule**: Rules and agreements established during project development must be enforceable and registered in `.agent/rule-constraints.md`: each one has at least one programmatic constraint (lint rule, type constraint, test or architecture assertion, hook, or CI command) with the quality gate that runs it; when a rule can only remain textual, record the reason, owner, future `review_by`, and an open backlog item to convert it into a programmatic constraint.

**Prohibited**: Recording rules only in prose, prompts, or documents; enforcing them through memory or manual review alone; leaving an established rule out of `.agent/rule-constraints.md`; leaving a text-only rule without a reason, owner, or review date.

**Verify**: Every established rule maps to an executable constraint run by its declared quality gate or a registered text-only exception in `.agent/rule-constraints.md`; a failing constraint fails the quality gate; text-only exceptions have an owner, an open backlog item, and a `review_by` that has not expired.
