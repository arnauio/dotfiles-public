---
name: frontend-nielsen
description: >-
  Sweep a web page, flow or feature area with Nielsen's ten usability
  heuristics, as concrete checks across every screen and state: location and
  background status, internal names and raw errors leaking into the UI, state
  that back, refresh or a shared link loses, one name per concept, error
  messages that say what failed and what to do next, and recall a picker or
  label could remove. Findings as file:line, labelled by heuristic. Invoke
  explicitly with /frontend-nielsen.
disable-model-invocation: true
metadata:
  argument-hint: <file, directory, route or URL>
---

## Purpose

A broad heuristic evaluation: every screen and state in scope, checked
against the ten heuristics, to find where problems cluster. `frontend-norman`
is the deep counterpart that traces one task; when a finding needs that trace
to confirm, name it as a lead for `/frontend-norman` instead of tracing here.

Default to the user's stated scope. For a broad request, pick the feature
area and state which screens were covered.

## Inventory

List the screens in scope and, for each, the states that change what a user
sees: empty, loading, error, one item vs many, long values, limited
permissions, first run. Find them from routes, components and fixtures. With
a URL and browser tools, render the states you can reach; without, qualify
appearance claims.

Most defects sit in states the happy path skips. A screen seen only populated
is partly checked; say so.

## Checks

Contextual checks, not violations from a text search. A heuristic with
nothing real stays empty: do not fill every heading.

**Visibility of system status**
- Current location is visible: active nav item, page title and heading match
  the route.
- Background work (autosave, sync, import, publish) shows its state and when
  it last succeeded.

**Match between system and the real world**
- No internal values in the UI: enum keys, IDs, model or table names, raw
  backend error text, `null`, `undefined`, `NaN`, `[object Object]`, or
  developer words (slug, payload, entity) where users have their own word.
- Labels use the name the product's docs and marketing use.
- Lists sort in an order users expect, not insertion or database order.
- Counts pluralise ("1 items").

**User control and freedom**
- Filters, sort, search, tabs, pagination and open detail views survive back,
  refresh and a shared link where users would expect to return to them.
  Check whether that state lives in the URL or only in component state.
- Back goes where users expect; a dialog or step doesn't hijack it.
- Overlays close with Esc and a visible close. Multi-step flows go back
  without losing input and can be left at any step.

**Consistency and standards**
- One name per concept across screens, menus, toasts, emails and errors.
  Grep the labels.
- One verb and position per action: not Save here, Update there, Apply
  elsewhere. Dialog button order is the same throughout.
- Elements that look alike behave alike: a card clickable on one screen is
  clickable on the others.
- Navigation uses real links, so Cmd+click and copy link work. Buttons act,
  links go places.
- Components come from the project's design system where one exists; a
  hand-rolled near-copy is a finding.

**Error prevention**
- Options that cannot succeed are removed, or disabled with a reason, rather
  than left to fail on submit.
- Defaults match the common case.
- Known formats and limits apply before submit, not only on the server.

**Recognition rather than recall**
- Choosing an existing thing uses a picker or search, not a typed ID, slug or
  exact name.
- Selections the user acts on say what is selected, not only how many.
- Icon-only controls have a visible label or tooltip unless the icon is
  universal.
- Recent items are offered where people reopen the same things.

**Flexibility and efficiency of use**
- Lists users act on in bulk support multi-select and bulk actions.
- Long selects and menus are searchable.
- Frequent actions have shortcuts, shown next to the action.

**Aesthetic and minimalist design**
Only the checkable part; taste belongs to `frontend-design`.
- One primary action per screen or dialog.
- The same control doesn't appear twice on one screen.
- Secondary content doesn't push the primary task out of view on common
  viewports.
Never recommend removing a visible cue a task depends on.

**Help users recognize, diagnose and recover from errors**
- Each error says what failed, why where known, and what to do next.
  "Something went wrong" is a finding unless nothing more is knowable, and
  even then it offers a next step.
- Errors appear next to their cause (field, row, action), not only in a
  toast.
- Input survives a failed submit.
- 404, permission and expired-link pages explain why and offer a way out.

**Help and documentation**
- Fields and settings with a non-obvious effect have help where they are
  used.
- Complex features link to their docs at the point of need, not only from a
  help menu.
- The first run of a complex surface says what it is for and the first step.

## Boundaries

- `frontend-norman`: one task traced in depth, pending and post-commit
  feedback, undo and destructive confirms, unsaved work, empty states, modes.
- `frontend-review`: accessibility semantics, focus, contrast, form
  attributes, overlay mechanics, i18n, hydration, layout.
- `frontend-design`: aesthetic direction.
- `frontend-react`: performance.

Report a relevant out-of-scope issue in one line without reviewing it.

## Accuracy

- Before flagging, check whether the project already handles it centrally,
  such as an error boundary that writes the message or a router that keeps
  filters in the URL.
- A consistency finding shows both sides: each name or verb with its
  location.
- Every finding cites code or render evidence; say which. A point without
  evidence is a lead, not a finding.

## Findings

Group by consequence and order by screen within each group:

- **Blocking:** cannot complete or verify a task.
- **Costly:** completes, but with avoidable errors, retries, memory or
  confusion.
- **Minor:** friction on an optional or expert path. Report these only when
  asked or when there are few.

Each finding gives the heuristic's name, the user-visible consequence,
`file:line` or the rendered state, and the smallest fix. A defect repeated
across screens is one finding with every location.

If a problem needs a deeper trace, hand off the user's goal, starting
screen, triggering action and observed result. Reuse the evidence already
collected across screens.

End with coverage: screens and states checked, what could not be verified,
and flows worth a `/frontend-norman` trace. Skip empty groups. No list of
what passed, no praise. Follow the user's format and depth.
