---
name: frontend-prototype
description: >-
  Compare distinct versions of a UI surface in a live visual picker.
  Use the current UI as a baseline when available. Derive alternatives from
  observed defects or the user's design brief, and compare relevant shared
  states. Report tradeoffs and let the user choose unless that decision was
  delegated. Invoke explicitly with /frontend-prototype.
disable-model-invocation: true
metadata:
  license: MIT
  author: emilkowalski
  upstream: emilkowalski/skills — skills/prototype
  argument-hint: <component file, directory, or description>
---

## Scope and direction

Read the surrounding UI and any existing component and callers. Establish the primary
task, reachable states, project tokens, and constraints. Reuse existing
`frontend-norman` or `frontend-review` findings when available; otherwise do
a quick focused pass. Report real defects without a quota. A purely aesthetic
request is also valid; do not invent usability problems to justify it.

For an existing surface, default to the real `Current` and two alternatives.
For a new surface, use the existing path to the same outcome if one exists.
Otherwise show only proposed variants, name the first one for its approach
and omit the baseline row. Never present an invented UI as shipped. Each
alternative changes one named dimension, chosen before building: commit
model, disclosure, control type, density, label-to-control mapping,
reversibility, or layout. Fewer distinct alternatives are better than padded
near-duplicates. Respect a user-specified axis or count.

Keep the project's tokens and interaction conventions unless the brief
redesigns them. Use the local `frontend-design` guidance when available.

## Isolation

Keep prototype code in a dedicated scratch directory or development route.
Do not change production components, dependencies, or application wiring merely
to host the experiment.

Prefer scratch space outside the checkout. If the harness needs a local
exclude, check the repository's rules first. A linked worktree may share
its exclude file. Preserve existing entries and record your own. If the
harness needs production wiring, get approval first or use a standalone
example and disclose its limits.

`Current` uses the real component unmodified. Alternative copies may diverge;
production code must not import them. Use fixtures or sandboxed adapters so
trying a variant cannot mutate live data.

## State matrix and picker

Use the same relevant states for all variants:

- Default, with realistic content.
- Long labels and localized content when applicable.
- Empty, one item, and many items.
- Disabled or permission-restricted.
- Pending and error states for operations that can reach them.

Use real product vocabulary and clearly identified fixtures. Do not claim a
fixture is the production upper bound without evidence.

Read [PICKER.md](PICKER.md) when building the harness. Preserve its neutral
markup, styles, keyboard behavior, and placement; the picker is not part of
the aesthetic experiment.

Render one variant at a time, full size, with realistic surrounding context.
Keep the selected state across switches and switch without animation.
Each alternative needs working interactions within the prototype's scope.

## Verify and present

Exercise every variant in the agreed state matrix. Check rendering,
interactions, and console errors with available browser tools; capture useful
screenshots when possible. If a state or interaction cannot be tested, disclose
it instead of claiming the prototype passed. Keep checks scoped to the harness.

Return the URL or file path, switch controls, and a compact comparison. Each
row cites differences seen in the exercised states, not what the variant was
meant to do:

| Variant | What changes | When it helps | Cost or limitation |
| --- | --- | --- | --- |
| Current | Baseline | Existing behavior | Observed limitations |
| Named alternative | Relevant difference | Concrete use case | Honest trade-off |

Stop for the user's choice unless they already delegated that decision.
Recommend an option when asked, using the task and constraints, not aesthetics
alone.

## Integrate and clean up

If the overall request includes implementation, apply the user's chosen
variant within that scope without asking again. For a comparison alone,
return the choice and integration notes. Preserve real behavior the
prototype may have omitted, including permissions, errors, analytics,
i18n and existing tests. Then review
and test the affected production behavior, including the relevant
`frontend-review` checks, without starting a whole-app audit.

Once the selected code is integrated or preserved, remove only the scratch
files and ignore entry this run created, unless asked to keep the prototype.
Never delete the only copy of the chosen implementation.

## Invocation variants

- `<target>`: baseline plus alternatives, then comparison and choice.
- `<target> x5`: five variants including the baseline if available.
- `<target> --axis <name>`: vary the named dimension.
- `riff <variant>`: reuse the harness and explore that direction.
- `states <target>`: baseline only across the state matrix.
- `keep <variant>`: prepare the selected variant's integration handoff.

Adapted from [emilkowalski/skills](https://github.com/emilkowalski/skills) (MIT).
