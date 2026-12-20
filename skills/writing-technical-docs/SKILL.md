---
name: writing-technical-docs
description: Guide for writing and reviewing technical documentation. Covers the four doc types (tutorial, how-to, reference, explanation), writing principles, audience analysis, cognitive load, and per-type craft rules. Use when writing, planning, or reviewing any technical documentation.
---

## Purpose

Write or review technical documentation that helps its intended reader
understand a system or complete a task. Optimize for the reader's question,
not a fixed length or a complete handbook every time.

## Choose the primary job

Infer the audience, their starting knowledge, and their goal from the request
and existing docs. Ask only when a missing detail would materially change the
result. Use these types to choose a useful structure:

| Type | Reader's need | Shape |
| --- | --- | --- |
| Tutorial | Learn by successfully doing something | A guided path with prerequisites, steps, and visible results. |
| How-to | Complete a specific task | Goal, required setup, direct steps, verification, relevant recovery. |
| Reference | Look up an exact fact or contract | Consistent entries, precise behavior, constraints, examples. |
| Explanation | Understand how or why | A mental model, relationships, rationale, and tradeoffs. |

A page can combine supporting elements when that helps. Keep its primary job
clear; separate a long detour or link to related material rather than banning
every mixture. Don't reorganize the documentation tree or change public URLs
for a local writing request.

Read the relevant section of [document-type guidance](references/document-types.md)
when planning a substantial page or reviewing its structure.

## Working approach

1. Read the requested material and relevant project conventions. Identify
   whether the user wants writing, review, or rewriting; review alone does
   not authorize edits.
2. Establish the reader's starting point and the answer or outcome the page
   promises. Use an existing template when it fits.
3. Gather only the facts needed for this scope. Distinguish source-backed
   behavior from assumptions, proposals, and unknowns.
4. Draft in the order the reader needs information. Explain a concept before
   asking the reader to use it, and keep prerequisites close to the task.
5. Check technical claims and examples in proportion to the change. Prefer
   relevant code or authoritative documentation; test changed commands when
   safe and available. Don't install a toolchain or run consequential commands
   merely to verify prose without authorization.
6. Return the requested artifact or findings and disclose important unverified
   examples or missing facts.

## Writing principles

- Lead with the answer, purpose, or outcome. Skip ceremonial introductions.
- Use headings that describe reader questions or tasks. Prefer a short
  paragraph over a list that adds no structure.
- Be concrete: name the actor, input, result, units, limits, and failure
  behavior when they matter. Don't invent values to make an example precise.
- Match terminology to the product and define unfamiliar terms once. Avoid
  making the reader hold unnecessary acronyms or abstractions in memory.
- Use a small, consistent example that evolves with the explanation. Clearly
  mark placeholders and keep examples free of secrets and sensitive data.
- Keep expected output near the command or step that produces it.
- Explain constraints and reasons where they help decisions; don't restate a
  signature or narrate obvious code.
- Avoid "just", "simply", or "obviously" when they dismiss a reader's difficulty.
  Plain language is not a ban on necessary technical vocabulary.
- Preserve useful context, qualifications, links, and the author's voice.
  Shorter is better only when the reader still has what they need.

## Review output

Report specific gaps with a location, reader consequence, and concrete fix.
Prioritize incorrect or unusable instructions over cosmetic wording. Skip
empty checklist sections, arbitrary word-count targets, and broad rewrites
outside the request.

## Sources

- [Divio documentation system](https://docs.divio.com/documentation-system/)
- [Jacob Kaplan-Moss: Great documentation](https://jacobian.org/series/great-documentation/)
- [Redux documentation discussion](https://github.com/reduxjs/redux/issues/3609)
- [Vue writing guide](https://doc.vueframework.com/guide/contributing/writing-guide.html)
