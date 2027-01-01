# Changelog

The seed repository is versioned by `SEEDS_VERSION` using semantic versioning. Generated projects record `seed_version` in `.agent/profile.yaml` and upgrade per `protocols/en/upgrade-seeds.md`.

## 1.13.0 - 2027-01-01

- Require a clean review perspective: reviewers use only the change, authoritative rules, and executable checks; no specific background, prior findings, implementation narrative, delegator hypotheses, or remembered conclusions may enter the review context.
- Isolate review rounds: each round starts in a fresh context with no shared review data, findings, notes, or prior-round prompts; aggregate sealed outputs only after all rounds finish.
- Add `COL-10` to the collaboration rule (version 3) and wire it into `review`; update the reporting floor's novelty condition and convergence criteria so no round depends on another round's data.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.12.0 - 2026-12-24

- Add `protocols/{en,zh}/methodology-refresh.md` to define periodic re-verification of external standards behind seed rules, capabilities, knowledge packs, and project research conclusions.
- Add `UPSTREAM_SOURCES.md` and `UPSTREAM_SOURCES.zh.md` as the seed repository watchlist, and the `seeds/{en,zh}/docs/upstream-sources.md` doc seed for generated projects.
- Add `agent.research_review_days` to the project profile (default 90 days) and wire the registry and research freshness into `init`, `bootstrap`, `loading`, `maintenance`, `steward`, `evolve`, `verify`, `upgrade-seeds`, `capabilities/best-practices`, and `capabilities/knowledge`.
- Extend `scripts/verify-seeds.sh`: require non-empty `sources` for knowledge packs, warn when `review_by` or a watchlist row enters the 14-day window, validate watchlist rows, and add optional `--check-links` URL reachability checks.
- Extend `scripts/verify-instantiation.sh`: check `.agent/research.md` query dates against `agent.research_review_days` and validate `.agent/upstream-sources.md` cadence and last checked dates; add stale-research and stale-source fixtures.
- Fix duplicated `seeds/zh/` entries in `AGENTS.zh.md` and `README.zh.md`.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.11.0 - 2026-12-24

- Add the `debuggability` rule (`DBG-01` to `DBG-05`): reproducible entries, failure context, per-environment diagnostic switches, replayable evidence, and maintainable diagnostics.
- Add the `traceability` rule (`TRC-01` to `TRC-06`): audit records for state changes, end-to-end reconstruction, change lineage, preserved decision records, evidence retention and integrity, and trace data privacy.
- Upgrade the `observability` rule to version 2: apply to every project type, cover background and scheduled tasks, add structured signals (`OBS-05`) and failure-path signals (`OBS-06`), and make alerts and cost rules conditional on existence.
- Wire `observability`, `debuggability`, and `traceability` into `build`, `review`, `hunt`, `operate`, and `ship` rule loading; add observability, debuggability, and traceability to the review priority checklist.
- Tighten rule boundaries: `OBS-01` owns correlation identifier creation and propagation, `DBG-02` keeps error context and cites it, and `TRC-02` owns reconstruction; clarify the `OBS-04`/`TRC-06` and `OBS-06`/`DBG-02` boundaries; add cross-references to `TST-02`, `TST-07`, `VCS-06`, `VCS-02`, `DPL-04`, `DOC-04`, `DEC-01`, and `DEC-03`; unify `grow: on-init` and `requires: []` across the three concern rules.
- Update `knowledge/observability.md`, `debugging-playbook.md`, and `interaction-observability.md` to align with the new rules; add `knowledge/traceability.md` and register it in the knowledge index.
- Add the `security-audit` rule (`AUD-01` to `AUD-08`): scope scaled by `quality.security_level`, denied and successful event records, separated tamper-evident storage, periodic access review, executable security checks, security review for high-risk changes, secret lifecycle audit, and visible audit failure.
- Add `knowledge/security-audit.md` and register it in the knowledge index; wire `security-audit.md` into `build`, `review`, `ship`, and `operate`; add security audit to the review priority checklist and high-risk change review to ship pre-checks.
- Add the `.agent/rule-constraints.md` doc seed as the structured registry for programmatic rule constraints and text-only exceptions; update `ENG-09` to version 4, `evolve`, `verify`, `bootstrap`, `loading`, and `init`/`build`/`learn`/`review`/`steward` to maintain and check it.
- Extend `scripts/verify-instantiation.sh` to validate constraint existence and quality-gate wiring, text-only exception fields, future review dates, open backlog links, and two-table overlap, with golden and negative fixtures; extend `scripts/verify-seeds.sh` to check the registry template and executable `verify` script entries.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.10.0 - 2026-12-23

- Add `ENG-09`: rules and agreements established during project development must be paired with programmatic constraints (lint rules, type constraints, assertions, hooks, or CI commands) wired into the quality gate; text-only rules require a recorded reason, owner, `review_by`, and a backlog item.
- Require `learn`, `build`, `review`, `steward`, and the distill protocol to bind new rules to programmatic constraints or register text-only exceptions.
- Extend the evolve protocol to verify that a rule's programmatic constraint still exists and runs in the quality gate, and define `verify` as an executable entry or text-only rationale.
- Tighten `verify-seeds` to reject rule seeds with an empty `verify` field.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.9.0 - 2026-12-22

- Strengthen `ENG-03` to mandatory strong type checking: enable strict checking where the language or ecosystem supports static types, include it in the quality gate, and prohibit non-strong type definitions unless necessary with a recorded reason.
- Add `ENG-08`: every check, validation, and defect detection must be programmatic with executable commands or scripts wired into local hooks and CI; manual inspection only supplements it.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.8.0 - 2026-12-21

- Add multi-platform profile field `agent.platforms` (legacy single `agent.platform` is read as a one-element list); recommend `generic` for multi-person or mixed-Agent teams.
- Establish `.agent/` as the shared authority: canonical skills live in `.agent/skills/<name>/SKILL.md`; canonical path rule bodies live in `.agent/rules/<name>.md`; platform skill and path entries are thin pointers and must not duplicate bodies.
- For multiple platforms or `generic`, use `AGENTS.md` as the shared contract baseline and make platform contract files thin entries.
- Add `COL-09` shared agent baseline, 1.8.0 migration steps in the seed upgrade and loading/grow/bootstrap/verify protocols, and adapter guidance for all four platforms.
- Extend `verify-instantiation` with shared-authority pointer checks and add a regression fixture.

## 1.7.3 - 2026-12-21

- Add the `protocolization` rule (`PRO-01` to `PRO-06`): protocolize on real shared-state, multi-mechanism, or repeatable-verification needs; require one authoritative source, explicit states, declared degradation, protocol lifecycle metadata, and open extension.
- Add `protocols/en/protocol.md` and its Chinese mirror as the protocol template with metadata and required sections.
- Wire `protocolization` into `build` and `review` rule loading.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.7.2 - 2026-12-21

- Add the `generalization` rule (`GEN-01` to `GEN-09`): prohibit overfitting and require sample-free abstraction, externalized concrete values, open modeling, grounded thresholds with resumable truncation, environment neutrality, non-fitted tests, principle-only prompts, generic documentation, and visible exceptions.
- Wire `generalization` into `build` and `review` rule loading.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.7.1 - 2026-12-16

- Split `DOC-15` and `DOC-16` into the new rule `documentation-audience` so every rule body stays within the 120-line budget; `learn` reads both documentation rules.
- The combined `documentation` rule body in 1.7.0 exceeded the 120-line budget after adding two rules.

## 1.7.0 - 2026-12-11

- Add `DOC-15`: human documents and agent documents declare one audience each; human documents explain usage and reasons, agent documents carry the loading index, constraints, and work loop.
- Add `DOC-16`: commands, paths, interfaces, and configuration have one authoritative document; the other audience references it instead of copying.
- Extend `capability/documentation` with agent readers, agent-facing contract output, and single-source verification.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.6.1 - 2026-11-25

- Add `UIX-06`: Chinese copy keeps one half-width space between Chinese and English, English punctuation, or numbers, and full-width Chinese punctuation is never padded.
- Extend `DOC-13` with English punctuation spacing and direct-adjacency examples.
- Add `SEC-05` (external tools declare their allowed operations instead of defaulting to full access) and `SEC-06` (scan build outputs and config for machine credentials, then restore).
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.6.0 - 2026-11-23

- Add `capability/interaction-loop`: every interaction surface gets a development-time loop from launch through drive, observation, and assertion, with evidence per slice.
- Add the `interaction-observability` knowledge pack for visual, terminal, and protocol evidence.
- Add `TST-10` and wire it into `build`, `hunt`, `review`, and `init`; the environment record now requires a feedback loop section and one real run.
- Extend the environment protocol with loop executability, and make `upgrade` report a missing loop section for projects below 1.6.0 without rewriting files.
- Extend instantiation checks and fixtures with the feedback loop section; a missing section fails for `seed_version` 1.6.0 and later.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.5.1 - 2026-11-20

- Add `UIX-05`: form fields declare normal, disabled, and read-only states; editable fields provide a clear action; disabled and read-only fields cannot be cleared or modified.
- Clarify `UIX-01` as data component states: normal, loading, empty, and error.
- Sync the seed version badges in both READMEs with `SEEDS_VERSION`.

## 1.5.0 - 2026-11-07

- Add `capability/agent-environment` and `steward`: periodic inspection of prompts, rules, skills, memory, hooks, MCP, subagents, commands, plugins, and environment; rot findings with evidence and reversible actions.
- Add `capability/isolated-environment` and `sandbox`: choose container, process, virtual machine, or block; create a disposable end-to-end environment with synthetic data, denied egress, and teardown checks.
- Add `protocols/{en,zh}/maintenance.md` and MNT-01 to MNT-04: capture after change, periodic agent check, isolate before E2E, and user correction wins.
- Extend `learn` with architecture, anti-pattern, and dead-code detection; add `code-health` and `agent-maintenance` knowledge packs.
- Add maintenance and isolation fields to the profile; `init` creates the health baseline and records the isolation decision; adapters map hooks, automations, and schedulers with explicit degradation.

## 1.4.0 - 2026-11-02

- Add dependency checks: lock file existence, reproducible install, vulnerability and license audit, and upgrade scan.
- Add `stack.lockfile`, `verify.outdated`, and `verify.audit` to the project profile, startup contract, and verification commands.
- Add `.agent/upgrades.md` for version candidates, recommendations, and upgrade decisions.
- Extend `upgrade` with detection, recommendation, confirmation, and post-upgrade re-scan; extend the supply-chain capability and instantiation checks.

## 1.3.0 - 2026-11-02

- Add the planning capability, the planning protocol, and task plan and backlog document seeds.
- Add `CTX-04` to `CTX-06`: multi-step plans must be written to `.agent/plans/`, reconciled step by step with evidence, and unplanned work must live in a single `.agent/backlog.md`.
- Wire planning into `init`, `build`, and `operate`, the startup contract, the loading strategy, bootstrap, and verification.
- Add drift logging with reason and impact so plan changes are visible instead of silent.
- Generated projects upgrading from 1.2 add `.agent/backlog.md` and `.agent/plans/_template.md`; initialization now creates both.

## 1.2.0 - 2026-11-02

- Add `VCS-07` task branch isolation: verify a clean tree, create `<type>/<task-slug>` from the latest trunk, never develop directly on the trunk, and handle pre-existing changes explicitly.
- Add `delivery.trunk_branch` to the project profile, startup contract, and instantiation flow.
- Make `build` and `review` perform branch preflight and check branch base and workspace hygiene.

## 1.1.0 - 2026-11-01

- Restructure documentation into `en/` and `zh/` trees under `seeds/`, `protocols/`, `adapters/`, `examples/`, and `packs/`.
- Make English the authoritative documentation language and add a complete Chinese mirror.
- Add `LICENSE` (MIT), `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, issue templates, and an expanded `.gitignore`.
- Extend `scripts/verify-seeds.sh` to validate both language trees, their platform matrices, adapters, and cross-document links.
- Translate user-facing script output to English.
- Add bilingual README, CAPABILITIES, AGENTS, and CHANGELOG.

## 1.0.0 - 2026-10-29

- First versioned release: add `SEEDS_VERSION`, this changelog, and `protocols/upgrade-seeds.md`.
- Add the Codex adapter; `generic` now covers generic platforms only.
- Add five high-frequency domain reference definitions: web-app, backend, cli, web-marketing, desktop.
- Add entry numbering, capacity archival, and external entry references to the memory protocol.
- Add instantiation checks and a golden fixture; extend semantic checks in the seed verifier.
- Add CI so seed checks run on every push and pull request.
