---
id: seed/rule/concern-ui
kind: rule
version: 3
updated: 2026-11-25
review_by: 2027-02-25
status: active
load: on-demand
trigger: When implementing or modifying interfaces, interactions and accessibility
load_via: path
path_scope: ui
summary: Interface and interaction
applies_when: { ui.has_ui: true }
requires: [ui.design_system, ui.a11y]
grow: on-init
emits: rule/path
verify: Rules can be judged in interface walkthroughs
---

# Interface Rules

## UIX-01 Complete data states

**Rule**: Every data component has four states: normal, loading, empty and error, and each states the available actions.

**Prohibited**: Implementing only the normal state.

**Verify**: The interface remains understandable when the network is disconnected and when empty data is returned.

## UIX-02 Timely feedback

**Rule**: Operations taking longer than 100 milliseconds give in-progress feedback; failures explain the reason and recovery method.

**Prohibited**: No feedback at all after an operation, or only changing the mouse cursor.

**Verify**: On a slow network, users can tell what the system is doing.

## UIX-03 Consistency first

**Rule**: Copy, spacing, interaction and error messages for similar elements stay consistent, and existing patterns are reused first.

**Prohibited**: Inventing a new interaction paradigm for a single page.

**Verify**: Interface elements in similar scenarios can be compared and are consistent.

## UIX-04 Accessibility

**Rule**: Meet the accessibility level declared in the project profile; core flows are completable with the keyboard.

**Prohibited**: Completing critical operations only through dragging, hovering or color distinction.

**Verify**: Keyboard and screen-reader walkthroughs pass.

## UIX-05 Complete form states

**Rule**: Every form field has normal, disabled and read-only states. Editable fields provide a clear action that returns them to the unfilled state. Disabled and read-only fields cannot be cleared or modified.

**Prohibited**: Implementing only the normal state; allowing clear or edit while disabled or read-only.

**Verify**: Walking through all three states shows disabled and read-only fields cannot be changed or cleared, and clear works when editable.

## UIX-06 Copy typesetting

**Rule**: In Chinese copy, put one half-width space between Chinese and English, English punctuation or numbers, so mixed runs never touch. Keep Chinese punctuation full-width and do not pad it against adjacent English or numbers. Keep code, commands and paths verbatim.

**Prohibited**: Joining Chinese with English, English punctuation or numbers directly, such as `单SKU`, `注意:内容`, `共3项`; or padding a full-width Chinese comma with spaces.

**Verify**: Scanning the copy finds no direct adjacency between Chinese and English, English punctuation or numbers; samples read `使用 Swift 6 编译`, `共 3 项`, `音量 +10%`.
