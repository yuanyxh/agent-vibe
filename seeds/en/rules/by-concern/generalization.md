---
id: seed/rule/concern-generalization
kind: rule
version: 1
updated: 2026-12-21
review_by: 2027-06-21
status: active
load: on-demand
trigger: When designing abstractions, prompts, test fixtures, thresholds or reviewing generality
load_via: skill
skills: [build, review]
summary: Prevent overfitting and keep solutions general
applies_when: { project.type: any }
requires: []
grow: on-init
emits: rule/skill
verify: Each rule can be verified by configuration, tests, prompts or a review checklist
---

# Generalization Rules

## GEN-01 No sample fixation

**Rule**: Examples, prompts, test fixtures, and documentation use synthetic, neutral, cross-domain data; real user data, production records, and historical utterances never enter tracked files.

**Prohibited**: Writing real samples into prompts, tests, fixtures, examples, or docs; appending one counterexample phrase per observed failure.

**Verify**: Tracked files contain no production data or private samples; new cases are generalized instead of pinned as examples.

## GEN-02 Externalize concrete values

**Rule**: Models, vendors, sites, domains, projects, people, places, devices, keywords, paths, thresholds, and weights come from explicit configuration, contract export, or reproducible calibration; defaults do not masquerade as universal contracts.

**Prohibited**: Hardcoding vocabulary lists, regex allowlists, special-case lists, personal directories, or model names in source, prompts, or tests.

**Verify**: Changing a concrete value requires configuration or calibration only, not code edits.

## GEN-03 Open modeling

**Rule**: Model the problem by its general principles; categories, dimensions, and attributes stay open where the domain is open, and new cases fit without adding fixed enums, schema fields, or configuration keys.

**Prohibited**: Adding a fixed enum, closed set, category, slot, or schema field for one case and forcing other scenarios into it; relying on fixed categories or a single scenario after replacing concrete values with placeholders.

**Verify**: A new domain, dimension, or language works without code or configuration changes.

## GEN-04 Grounded thresholds and resumable limits

**Rule**: Every threshold, cap, and weight has a documented derivation such as configuration, specification, or reproducible measurement; exceeding a limit offers at least one continuation path (batch, paginate, cursor, time slice, or resume) and returns whether it was truncated, the remaining count, or the next cursor.

**Prohibited**: Undocumented thresholds; truncating or discarding silently without a continuation path or truncation signals.

**Verify**: Over-limit paths return explicit truncation and continuation information; threshold sources are recorded.

## GEN-05 Environment neutrality

**Rule**: Behavior does not assume one language, timezone, keyboard layout, client, model, installation method, personal directory, or current data size; language-dependent recognition uses a model contract or data-driven mechanism rather than fixed word lists.

**Prohibited**: Hardcoding language-specific word lists, personal directories, host paths, or single-environment assumptions into general behavior.

**Verify**: The same contract holds across languages, timezones, and environments; environment-specific values are configurable.

## GEN-06 Tests not fitted to samples

**Rule**: Tests and evaluation sets assert contracts and observable behavior with representative synthetic cases beyond known samples; expected values come from literals, verified examples, or specifications.

**Prohibited**: Pinning current production defaults, counts, ordering, or thresholds; covering only known production samples; recomputing expected values with the implementation under test.

**Verify**: Tests fail when the contract breaks and still pass when the algorithm changes while behavior is preserved.

## GEN-07 Prompts state principles

**Rule**: Prompts describe general judgment principles and open criteria rather than enumerating cases; shared schema has one authoritative source and is injected through template placeholders.

**Prohibited**: Per-sample counterexamples, private vocabulary, or hardcoded closed sets in prompts; duplicating the same schema across files.

**Verify**: Prompts contain no observed sample lists or private values; schema changes happen in one place.

## GEN-08 Documents keep general constraints

**Rule**: Rules and documentation state general constraints and measurement methods; one-off measurement numbers and historical incidents stay in evidence records instead of becoming invariants.

**Prohibited**: Writing a single measured number, sample count, or accident story into a rule or contract as a universal requirement.

**Verify**: Documents explain how to measure or calibrate; raw numbers live in evidence records.

## GEN-09 Visible exceptions and checks

**Rule**: Generalization constraints are checked by review or an automated script where the project has one; justified exceptions are marked at the specific location with a reason and are visible in review.

**Prohibited**: Bulk-suppressing checks, adding unmarked exceptions, or turning a failure sample into a permanent special case.

**Verify**: Violations produce review findings or script failures; every exception carries a local reason.
