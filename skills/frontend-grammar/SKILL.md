---
name: frontend-grammar
description: >-
  Audit the grammar an interface ships: extract its nouns, verbs, generic
  verb effects, concepts, places and names from the schema, API, routes and
  UI, compare the layers, and report structural defects as file:line. To
  design the model of a new feature, use writing-spec. Invoke explicitly
  with /frontend-grammar.
disable-model-invocation: true
metadata:
  argument-hint: <route, directory, URL or feature area>
---

## Purpose

Find where the model a product ships breaks: what the interface is made of,
before how it looks. The rules for a sound model are in
[writing-spec's grammar](../writing-spec/references/grammar.md). Read them
first. Default to one feature area and state the scope.

To change the area, extract its model here, then design the change in a
spec with `writing-spec`.

## Audit

Extract the model from each layer you can reach: the schema and API (the
data's nouns and verbs), routes (places), components and UI strings (what
users see). Then compare the layers. Report the defects the grammar's
Matrix, Generic verbs and Concepts sections describe, plus:

- The UI presenting a different noun from the data: labels stored on
  messages but shown on conversations.
- A noun with no home, reachable only inside a modal or another noun's view
  with no way to its verbs.
- A component in the wrong grammatical role: a modal for a place, a tab
  that is an action, a menu item that is an attribute.
- One name for two concepts, or two names for one, when it reflects a model
  split rather than a wording slip.

Before flagging, check the code for a deliberate reason (a permission, a
data limit). Each finding shows both sides with `file:line`. A point
without evidence is a lead, not a finding.

## Boundaries

- `frontend-nielsen`: wording and label consistency across screens.
- `frontend-norman`: signifiers, feedback, undo versus confirm, modes.
- `frontend-design`: aesthetics, layout and chrome.
- `glossary`: names in code.

Report a relevant out-of-scope issue in one line without reviewing it.

## Output

Scope first, then the shipped model in the grammar's table format, then
findings grouped by consequence, each naming the defect, the user-visible
effect and the smallest model change:

- **Blocking:** users cannot find, reach or act on something they need.
- **Costly:** it works, but with extra verbs, names or places to learn.
- **Minor:** asymmetries on optional paths. Report only when asked or few.

For a spec handoff, separate the shipped model from proposed changes.
Give one real example where the distinction affects what a user can do.

Skip empty groups. End with open questions: the decisions the model can't
make on its own.
