---
name: writing-rfd
description: >-
  Write a technical design doc (RFD) as a markdown file — how we build
  something, why that way, and what a future maintainer must preserve. Use
  when a technical approach needs choosing and recording, or when asked for an
  RFD/ADR/design doc. For the product "what", use `writing-spec` instead.
---

## Purpose

Record **how to build something, why this approach, and what a future
maintainer must preserve**. The useful result is a technical decision with
enough context to revisit it, not a tour of every possible architecture.
Write it so an agent can implement the decision and a maintainer can check
the shipped design afterward. Match its depth to the size and risk of the
decision.

Use `writing-spec` when the unresolved question is the product behavior.
An RFD may briefly restate that problem so it is self-contained.

## Workflow

1. Read the relevant code, existing designs, and constraints already supplied.
   Investigate only enough to support this decision; don't turn a local
   design request into a repository-wide audit. When a spec exists, start
   from it and don't restate its behavior.
2. Identify the decision, credible options, and material unknowns. Ask when
   a missing constraint would change the recommendation. Otherwise draft
   with explicit assumptions or open questions; no mandatory interview.
3. State the recommended approach and explain its mental model: components,
   responsibilities, invariants, and the relationships that make it work.
4. Compare realistic alternatives against the same constraints. Include
   doing nothing or extending the existing design when viable. Don't invent
   weak alternatives or drawbacks to fill a quota.
5. Cover relevant implementation, operation, compatibility, and migration
   consequences. Scale detail to the risk and maturity of the proposal.
6. Use the existing format or the [design template](references/template.md),
   then write a summary that reflects the actual decision. Merge or omit
   sections that add no value.
7. After implementation, reconcile the document with what shipped: update
   factual implementation details, remove temporary planning notes, and mark
   remaining gaps. Preserve the accepted decision and its rationale; record
   a changed decision through the repository's amendment or supersession
   convention.

## What a useful design preserves

- **Reasoning, not just structure.** Explain why the important choices satisfy
  the constraints, including what is deliberately traded away.
- **A maintainable mental model.** Name the invariants future changes must
  preserve. A small diagram is useful when relationships are hard to explain
  in prose; don't require one for a simple decision.
- **The spec's model.** Keep its names in the schema, API and code; a
  rename is a spec change. Map each noun to where it's stored and how the
  API exposes it. Each effect of a generic verb becomes an invariant:
  "deleting a document deletes its comments" is a cascade, "duplicating
  doesn't copy grants" is a rule the copy path keeps. Flag where the
  existing code's model differs from the spec's.
- **Implementable detail.** Describe contracts, data flow, ownership, and
  failure behavior to the level needed for this task. Avoid speculative code.
- **Operational consequences.** Address deployment, rollback, observability,
  retries, capacity, and cost where this design changes them. Label estimates
  and distinguish measured facts from expectations.
- **Compatibility.** Identify affected consumers, persisted data, migration
  risks, and observable contracts where relevant.
- **Honest uncertainty.** Record unresolved questions and real disadvantages.
  If constraints leave only one viable option, explain that instead of
  manufacturing a balanced comparison.
- **Concise and distinguishable.** Use concrete language and compact bullets.
  A comparison table helps when credible options differ on the same criteria.
  Keep accepted decisions, assumptions, implementation gaps, and open
  questions visibly distinct.
- **Outcome-based phases.** Split implementation only when useful; each phase
  should deliver or validate something meaningful.
- **Design drift.** Name the changes or observations that would make this
  decision worth revisiting.

## Test the choice

Use the hardest case from the spec to compare the recommended design
with its strongest alternative. For a stateful change, trace a partial
failure or mixed-version deploy. Identify what must remain true, which
component enforces it and what evidence would overturn the recommendation.
If the design changes agreed behavior, surface that decision explicitly.

## Delivery and history

For a requested artifact, write a Markdown file in the established design
location, or use a descriptive kebab-case filename in the working directory.
Honor requests for inline advice, an outline, or review without file edits.

Use the real status and date; don't imply a proposal is accepted. Preserve
accepted decision history: follow the repository's amendment/supersession
convention rather than silently replacing the rationale.

Return the file path when applicable, the recommendation, and any material open question.
Do not invent credentials, production data, benchmarks, or stakeholder approval.
