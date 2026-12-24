---
id: knowledge/interaction-observability
kind: knowledge
summary: Observation techniques and judgement criteria for visual, terminal, and protocol interactions during development
applies_when: { project.type: any }
triggers: [developing an interaction, interaction defect, needing end-to-end evidence]
sources: [official browser automation documentation, platform accessibility documentation, terminal multiplexer documentation, protocol capture tool documentation, field retrospective 2026-11-21, rule seeds OBS-05 and DBG-01 to DBG-05]
version: 2
updated: 2026-12-24
review_by: 2027-03-24
status: active
load: on-demand
---

# Interaction Observability

## Problem

Interaction conclusions fail in three ways: they come from reading code, from a single snapshot, or from an unrepeatable manual action. This pack fixes the observation method for three surfaces.

## Loop matrix

| Surface | Drive | Observe | Judge |
| --- | --- | --- | --- |
| Visual | Automation performing the same user action | Screenshot, recording, or accessibility tree | Expected state and layout match within tolerance |
| Terminal | Scripted input or key sequence | Transcript with input, output, and exit code | Output and exit code match expected |
| Protocol | Scripted request or publisher | Status, payload, headers, or message order | Values, codes, and order match contract |

## Patterns

- Drive the smallest user-visible action, not internal functions.
- Capture the state before and after the action in one run.
- Keep one script per interaction path; parameterize data instead of cloning scripts.
- Store the evidence path next to the run result so a later session can replay it.
- For visual surfaces, mask time, avatars, and random content before comparing.
- For terminal surfaces, record command, input, output, and exit code together.
- For protocol surfaces, record request and response in one artifact, including ordering.

## Tradeoffs

| Choice | Cost | When it wins |
| --- | --- | --- |
| Full automation | Setup effort per surface | Repeated interaction or regression samples |
| Scripted drive plus manual observation | Human time each run | Visual nuance that automation misses |
| Structured manual checklist | Weak repeatability | No driver exists and the change is low risk |

## Verification

- Replay the same drive script twice; the conclusion must not change.
- Introduce a known wrong state; the assertion must fail.
- Hand the script to a fresh session; it must run without conversation context.

## Counterexamples

- One screenshot of the final state, with no action that produced it.
- A passing build or type check presented as interaction evidence.
- A probe typed in a terminal and discarded after the defect is fixed.
- Screenshots with dynamic regions unmasked, producing false differences.
- A drive script that depends on the current pointer position or window focus.

## Boundaries

Defect types and platform tools are in `debugging-playbook.md`; evidence levels are in `TST-07`; verification for systems without unit tests is in `TST-08`; reproducible entry and replayable evidence are in `DBG-01` and `DBG-04`; structured signal fields are in `OBS-05`.
