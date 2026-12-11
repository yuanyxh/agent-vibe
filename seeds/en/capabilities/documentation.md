---
id: capability/documentation
kind: capability
summary: Project knowledge can be recovered by human readers and agents from separate documents
triggers:
  - New project initialization
  - Member changes or task handover
  - "I don't know why it was written this way" occurs
questions:
  - "Who the human readers are: users, contributors, or maintainers"
  - Which documents serve agents and which serve humans
  - Which facts need one authoritative source shared by both audiences
  - Which decisions need a record
  - What language the documentation uses
research:
  - Documentation organization conventions in the selected ecosystem
  - How the selected hosting platform renders documentation
generates:
  - type: doc
    examples: [human usage and architecture notes, decision records, troubleshooting, handover notes, agent-facing contract index]
  - type: config
    examples: [documentation checks, link validation]
verify:
  - New members can complete their first run and first change from human documents
  - An agent can resume from the contract without reading human documents
  - Commands in the documentation are executable and defined in one authoritative place
  - Key decisions include context and trade-offs
---

# Documentation

## Goal

Documentation answers "how to use it, why it is designed this way, and what to do when something goes wrong" for human readers and agents, rather than restating code.

## Generation principles

- Split by audience: human documents answer what, how, and why; agent documents carry the loading index, constraints, and work loop.
- Give every command, path, and interface one authoritative source; the other audience's document references it instead of copying.
- Decision records state context, alternatives, and trade-offs, not slogan conclusions.
- Commands and paths must be executable; examples must be real.
- Documentation language follows the user; do not default to a particular language.

## Verification

Have a human newcomer complete a first run from human documents, and an agent resume work from the contract alone; execute all commands successfully.
