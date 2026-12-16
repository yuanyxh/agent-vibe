---
id: seed/rule/concern-documentation-audience
kind: rule
version: 1
updated: 2026-12-16
review_by: 2027-03-16
status: active
load: on-demand
trigger: When writing or modifying documentation, README, interface descriptions, operation guides, change records, agent-facing contracts and Markdown files
load_via: skill
skills: [build, review, learn]
summary: Separation of human and agent documents and a single authoritative source for shared facts
applies_when: { project.type: any }
requires: []
grow: on-init
emits: rule/skill
verify: Each rule can be judged by documentation checks or manual review
---

# Documentation audience rules

## DOC-15 Separate human documents from agent documents

**Rule**: Human documents explain purpose, usage and reasons for people; agent documents carry the loading index, always-on constraints and work loop for agents. Each document declares one audience; do not make one document serve both.

**Prohibited**: Copying full rule bodies into human documents; putting usage tutorials into agent-facing contracts; treating one document as both a user guide and an agent contract.

**Verify**: Each document states one audience; humans can complete the first run from human documents, and an agent can resume from the contract without human documents.

## DOC-16 One authoritative source per shared fact

**Rule**: A command, path, interface or configuration fact appears in full in one authoritative document; the other audience's document references it by path or link instead of copying the body.

**Prohibited**: Writing the same fact in both human and agent documents so they drift; copying paragraphs between the two.

**Verify**: Changing a command requires editing one authoritative location; searching the fact returns one complete definition.
