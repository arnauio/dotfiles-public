# Functional spec template

Use the repository's existing template when one exists. Otherwise adapt this
light starting point. Name sections for the behavior being specified, merge or
omit headings that add no value, and mark important unknowns explicitly.
Organize variants in a comparison table when that makes differences clearer.

```markdown
# Spec: Title

**Status:** draft | in-review | approved | implemented | superseded
**Date:** YYYY-MM-DD

## The problem

What happens today, what should happen, and why does the gap matter? Cite
available evidence; label assumptions.

## Model

When users act on things: nouns, relationships, verbs, what generic verbs do
to related nouns, concepts, places and lexicon, as in the grammar reference.

## Proposed Behavior

Describe the expected behavior from the outside in. Group related flows and
state settled rules concretely, including relevant failure and recovery paths.

## Out of scope

- Meaningful exclusions, if any.

## Acceptance Criteria

- Observable conditions that show the behavior works, if these are not already
  clear in the behavior sections.

## Known Implementation Gaps

- Intended behavior that has not shipped yet, if any.

## Open Decisions

- Material choices still awaiting a decision, if any.
```

Add cause analysis, stakeholders, constraints, or follow-up measurement only
when they help explain the decision. After implementation, remove temporary
planning notes, update the behavior to match what shipped, and keep any
remaining gaps visible.
