---
id: capability/interaction-loop
kind: capability
summary: Development-time loop that launches, drives, observes, and asserts an interaction surface with repeatable evidence
triggers:
  - New project initialization when the product has any interaction surface
  - Adding or changing a visual, terminal, or protocol interaction
  - The user asks to see the result, or reports that interaction was ignored
questions:
  - Which interaction surfaces exist: visual, terminal, protocol, or none
  - Which single command launches each surface in development mode
  - How to drive an interaction without manual steps
  - How to capture state, screenshots, recordings, or request transcripts
  - Where logs, scripts, and evidence live
research:
  - Current official driving and observation mechanism for each surface
  - Current reload or restart behavior and its latency
  - Current snapshot or assertion facilities and their tolerances
generates:
  - type: config
    examples: [launch and reload commands, drive script, observation script, evidence paths]
  - type: doc
    examples: [feedback loop section in the environment record, manual fallback steps]
verify:
  - One recorded command starts each surface and produces evidence
  - Replaying the drive script reproduces the same observation within tolerance
  - Evidence and scripts are reusable across sessions
---

# Interaction Feedback Loop

## Goal

Keep interaction work observable while it is being built, not only at release time. A change is not understood until it has been launched, driven, observed, and asserted.

## Loop

1. **Launch**: one command starts the surface in development mode.
2. **Drive**: a script or command performs the interaction without manual steps.
3. **Observe**: capture state, screenshot, recording, terminal transcript, or request and response.
4. **Assert**: compare the observation with the expected phenomenon.
5. **Record**: write the evidence location and the result of this run.

## Surfaces

| Surface | Typical interaction | Minimum evidence |
| --- | --- | --- |
| Visual | Click, input, focus, layout change | Screenshot or recording at the changed state |
| Terminal | Prompt, command, key sequence | Transcript with input and output |
| Protocol | Request, subscription, message | Status, payload summary, and ordering |

## Guarantees

- Prefer one command per surface; a loop that needs several manual steps is not ready.
- The observation must be repeatable: the same drive script produces the same conclusion within a stated tolerance.
- Scripts and assertions are reusable assets; one-off probes are not.
- Evidence lives outside the project or in an ignored directory, and is cleaned after the task unless it is a regression sample.

## Instantiation

1. Record each surface and its loop in `.agent/environment.md` under `## Feedback loop`: launch and reload commands, drive entry, observation command, evidence path, log path, and script path.
2. Run the loop once during initialization and record the result or the degradation reason.
3. During development, run the loop once per slice and attach the evidence location.
4. When a defect is reported, reproduce it through the loop before changing code.

## Degradation

- When the loop cannot be automated, follow `TST-09`: provide an action checklist, expected phenomena, and a report format.
- When the surface has no interaction, write `not applicable` and the reason in the loop section.

## Boundary

This capability defines the development-time loop. Disposable integration environments belong to `capability/isolated-environment`; toolchain discovery belongs to `capability/dev-environment`; defect evidence levels belong to `TST-07`.

## Prohibited

- Judging an interaction by reading code or a passing build.
- Leaving a one-off probe in the repository or repeating manual steps every session.
- Treating a single screenshot as proof without a repeatable drive.
