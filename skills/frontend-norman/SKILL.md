---
name: frontend-norman
description: >-
  Diagnose UX defects in a web page or flow using Don Norman's framework: name
  the one task the page exists for, trace it, and report the points, each
  backed by a trace row, where the user cannot tell what to do next (gulf of
  execution) or cannot tell what just happened (gulf of evaluation). Covers
  invisible affordances, missing pending and post-commit feedback,
  control-to-effect mapping, slips vs mistakes, undo over confirm, memory load
  across steps, mode visibility and conceptual-model coherence. Findings as
  file:line. Invoke explicitly with /frontend-norman.
disable-model-invocation: true
metadata:
  argument-hint: <file, directory, route or URL>
---

## Purpose

Review how a person completes a task and recovers from failure. Locate where
they cannot tell what to do next (execution) or what happened (evaluation).
Use Norman's framework to find defects, not to deliver a theory lecture.

Default to one page or flow, or the user's stated scope; for a broad request,
pick a sensible starting flow and state the coverage.

## Build the evidence

1. Name the primary task in the user's terms and the recovery goal, if one
   applies. Use code and supplied context; do not invent personas or research.
2. Inventory modes that change what a control does: edit/preview, selection,
   permissions, dirty state, account, or environment. Locate how each is shown.
3. Trace the happy path and relevant recovery path before prescribing fixes.

Use a compact table for each applicable path:

| # | User does | Signifier | Code response | Perceivable after |
| --- | --- | --- | --- | --- |
| 1 | Action | Visible cue and location | Handler and location | Rendered result and location |

A refetch or a handler returning successfully is not itself user-visible
feedback. Name what is actually rendered. Record missing evidence explicitly,
but distinguish a confirmed absence from something not inspected or not
applicable. A blank cell is a lead to investigate, not automatically a defect.

When screenshots or browser tools are available, check discoverability without
hover, control-to-target proximity, and mode visibility. Without rendered
evidence, qualify appearance claims instead of guessing.

## Locate the failure

| Stage | Question | Gulf |
| --- | --- | --- |
| Goal / plan | Is the purpose and available path understandable? | Execution |
| Specify / perform | Can the person find and operate the right control? | Execution |
| Perceive | Is the result visible? | Evaluation |
| Interpret | Does the visible state explain what happened? | Evaluation |
| Compare | Can the person tell whether their goal was achieved? | Evaluation |

Separate slips from mistakes: slips need constraints and recovery, mistakes a
clearer model and consequences.

## Review checks

These are contextual checks, not automatic violations from a text search.

- Primary interactions have discoverable visible cues; an aria-label alone
  does not establish visual discoverability.
- Prefer useful undo for cheaply reversible actions. For consequential
  irreversible actions, a confirmation or preview may be appropriate; name the
  target and consequence.
- Transient feedback is not the only way to verify an important result or
  recover from it.
- A disabled control's reason and next step are understandable, without
  relying solely on hover.
- Delayed actions show meaningful pending state, prevent accidental repeats,
  and provide success/failure feedback, keeping the triggering action
  identifiable. Do not add noisy indicators to instant actions.
- Values needed from earlier steps are visible when used again.
- Hover actions, gestures, and shortcuts are not the sole discoverable route
  to a primary task.
- Essential format guidance survives typing; placeholders are not the only
  instructions.
- Modes that change an action's meaning remain visible.
- Unsaved work has proportionate protection: autosave, recovery, or a
  navigation guard.
- Destructive actions are distinguishable from frequent safe actions and do
  not become accidental keyboard defaults.
- After navigation, the destination provides enough context to verify the
  operation when that would otherwise be ambiguous.
- Empty states explain what belongs there and the relevant next action.
- Optimistic updates handle failure visibly, restoring or reconciling state
  and identifying the failed action.

## Boundaries

- `frontend-review`: accessibility semantics, focus, contrast, motion
  preferences, forms, overlays, i18n, hydration, and layout details.
- `frontend-design`: aesthetic direction.
- `frontend-react`: performance.
- Code review: internal error propagation and correctness.

Report a relevant out-of-scope issue briefly without launching another review.
Keep the task usable even where an aesthetic preference would hide its cues.

## Findings

For each finding, include the user-visible consequence, trace row, gulf, the
check it fails in words, file location, and smallest justified fix. State
uncertainty. A point without a trace row backed by code or render evidence is
a lead, not a finding. Do not prescribe backend capabilities such as soft
deletion without evidence that they exist or noting that they require
separate work.

Group by consequence and order within each group by task sequence:

- **Blocking:** cannot complete or verify the task.
- **Costly:** can complete it, but with avoidable retries, memory, or recovery.
- **Accelerator:** affects an optional or expert path. Report these only when
  asked or when there are few.

When comparing a fix, repeat the same task from the same state. Record
where the original failure occurred and whether the user can now complete
the action, recognize the outcome and recover if it fails.

Skip empty groups. For a quick review, abbreviate the traces and report only
the meaningful findings; follow the user's requested format and depth.
