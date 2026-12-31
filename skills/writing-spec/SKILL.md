---
name: writing-spec
description: >-
  Write a functional spec as a markdown file — what should happen and why,
  stated so clearly the solution becomes arguable. Use when a problem needs
  stating before anyone designs a solution, or when asked for a spec. For the
  technical "how", use `writing-rfd` instead.
---

## Purpose

A functional spec explains **what should happen and why**, not how to
implement it. State the problem clearly enough that the proposed solution
can be challenged. Use `writing-rfd` for architecture and implementation
tradeoffs; name an integration here when it defines observable behavior.

Write a shareable document that stands on its own without the conversation
that produced it. It should be useful to an agent during coding and to a
reader checking behavior afterward. Match the user's requested depth and the
size of the decision.

## Workflow

1. Read the request and available project context. Identify the affected
   users, expected versus current behavior, evidence, constraints, and scope.
2. Ask only for missing information that materially changes the proposal.
   Don't start a fixed interview when the context is sufficient. Draft with
   labelled assumptions and open questions when uncertainty is non-blocking.
3. When users act on things, state the model first, following the
   [grammar](references/grammar.md): nouns, verbs, what copy, move and delete
   do to related nouns, concepts, places and one name for each.
4. Describe the behavior, including relevant failure and recovery paths,
   before condensing the opening problem statement. Separate observed causes
   from hypotheses.
5. Use the existing document structure or the
   [spec template](references/template.md) as a starting point. Organize by
   the behavior readers need to understand; merge or omit sections that add
   no value.
6. Check that a reader can tell what success means, what is excluded, which
   rules are settled, any remaining implementation gaps, and what still needs
   a decision.
7. After implementation, reconcile the spec with what shipped. Update
   behavior that changed, remove temporary planning notes, and visibly mark
   remaining implementation gaps. Keep the spec in the repo when it remains
   useful as a behavior reference.

## Quality bar

- **Make the gap concrete.** Compare the intended condition with the current
  one. Explain impact and urgency when known; don't invent a "why now".
- **Distinguish evidence, assumptions, and proposals.** Link provided
  incidents or research where useful. Mark settled rules, implementation gaps,
  and open decisions so a reader cannot mistake one for another. Never
  fabricate users or metrics.
- **Keep behavior observable.** Explain inputs, permissions, state changes,
  results, and failure handling as relevant. Put internal storage/library
  choices in the technical design.
- **Trace the user's path.** For a new user-facing action, identify where
  users find it, how they recognize the result, and what they can do after
  a likely failure. Mark unresolved behavior as open.
- **Keep it compact.** State concrete behavior in short paragraphs or bullets.
  Use a comparison table when variants differ along the same dimensions;
  don't force a table or repeat shared rules in every column.
- **Make goals checkable.** State observable outcomes so someone who did not
  write the spec can decide whether it is met. Put acceptance criteria in a
  separate section when that helps; clear rules within the flows can serve
  the same purpose. Use numerical targets only when supported or clearly
  proposed.
- **Bound the work.** Record meaningful non-goals and constraints, including
  compatibility or rollout requirements when they affect users.
- **Cover consequential edge cases.** Consider missing records, expired
  state, partial failures, or wrong permissions where the feature has them.
  Don't append an unrelated checklist.
- Use realistic examples without credentials or production-sensitive data.

## Hand off to implementation

For each consequential rule, give a concrete starting state, action and
observable result. Include the closest case that should behave differently
when a boundary matters. For example, an editor can restore an archived
item while a viewer sees it remain archived after a denied request.
A test or walkthrough should be able to reuse the example unchanged.

## Delivery

For a requested file, use the repository's usual location or a clear
kebab-case filename in the working directory. Don't overwrite an unrelated
document. For an inline decision within another task, give the behavior,
acceptance criteria and open choices directly. Honor review-only requests.

Return the path if applicable and briefly identify the gap addressed, any decision still
blocking implementation, and whether a technical design is needed, naming
the choice it must make. Don't add approval gates the user did not request.

Related: `writing-rfd` for technical design; `writing-design-review` for
reviewing a draft; `frontend-grammar` to audit the model a product ships.
