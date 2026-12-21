# Guidance by document type

Use the section matching the page's primary job. These are design checks, not
mandatory headings or word counts. A supporting example or brief explanation
can belong in any type when it helps the reader.

## Tutorial

**Promise:** a learner completes a meaningful exercise and understands enough
to continue.

- State the outcome and prerequisites, including required accounts, tools,
  and assumed knowledge.
- Choose one reliable path. Introduce concepts when the learner needs them;
  defer optional branches and deep internals.
- Use a consistent example with copyable steps and recognizable results.
  Explain where commands run and what placeholders mean.
- If the example grows across steps, show where each change goes. Check
  that the code works at each promised checkpoint, including any setup
  the final version takes for granted.
- Provide checkpoints and recovery for likely stumbling blocks. End with
  what was built and a useful next step, not an unrelated feature tour.
- Review by following the sequence from the stated starting point. Look for
  hidden setup, missing files, skipped transitions, and unexplained output.

## How-to

**Promise:** a reader who knows their goal can complete a real task efficiently.

- Name the task and when the instructions apply.
- When readers face a choice, give the condition that selects the tool.
  For example, “Use `git diff` to see unstaged edits to tracked files.
  Use `git diff --staged` to review what the next commit would include.”
- Include only necessary prerequisites and setup; link out for foundational
  learning rather than inserting a tutorial.
- Order steps by execution. Make branches explicit when environments or
  constraints change the procedure.
- Show how to verify success, and include consequential failure/recovery or
  rollback information where appropriate.
- Review for missing permissions, ambiguous targets, destructive side
  effects, and steps that depend on an unstated previous action.

## Reference

**Promise:** a reader can find a precise fact without reading the whole page.

- Use consistent organization and entry structure, aligned with the thing
  being documented.
- Describe parameters, types, defaults, accepted values, return values,
  errors, side effects, or compatibility when they apply to that entry.
- Be complete for the declared scope, not for unrelated APIs or internals.
- Use small examples to resolve ambiguity; don't turn each entry into a
  lesson or repeat what a signature already makes obvious.
- Distinguish runnable examples from fragments. For a fragment, identify
  what the caller supplies. Keep essential safety comments in the code so
  they travel with a copied example.
- Review against the actual contract. Check that omissions are intentional,
  examples agree with the text, and lookup terminology matches the product.

## Explanation

**Promise:** a reader gains a mental model for reasoning about the system.

- Start from the question or confusion being resolved.
- Explain the relevant components, relationships, constraints, and rationale.
  Distinguish the current design from historical context or future plans.
- Use a concrete example or analogy when it clarifies; state its limits.
- Discuss meaningful tradeoffs and consequences. Include a diagram only when
  it makes relationships materially easier to follow.
- Link to procedures or reference detail rather than interrupting the model
  with a long command sequence.
- Review whether a reader can explain why the system behaves as it does and
  predict an important consequence, not merely repeat component names.
