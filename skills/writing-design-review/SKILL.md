---
name: writing-design-review
description: Review design documents for structural completeness, problem clarity, decision quality, readability, and research depth. Use when the user asks to review, critique, or improve a design doc, TDD, RFC, or architecture proposal.
---

## Purpose

Review a technical design, RFD, RFC, or architecture proposal for the gaps
that could change the decision or prevent someone from implementing and
operating it. Judge the document against its purpose and maturity, not a
mandatory template.

A review is read-only. Rewrite or edit only when the user requests it.

## Approach

Read the scoped document, then follow references or inspect code only where
needed to assess a material claim. Use the author's stated problem,
constraints, and audience. If those are unclear, identify the consequential
gap rather than inventing them.

When a spec and a design arrive together, trace a difficult acceptance
case through the design. Look for an observable promise the design can't
keep or a constraint the spec leaves undecided. Report each gap once,
at the place where someone can resolve it. For a functional spec alone,
focus on the behavior a reader could verify.

Choose the questions that matter for this decision. Skip empty lenses.

| Lens | What to check |
| --- | --- |
| Structure | Can a reader find the problem, decision, rationale, scope, and unresolved questions? Is essential information absent, even if its heading is absent too? |
| Problem | Is the current-versus-desired gap concrete, supported, and connected to the proposed work? Are goals checkable and non-goals meaningful? |
| Decision | Does the approach meet the constraints? Are credible alternatives and real tradeoffs considered, without straw options? |
| Readability | Can the intended audience follow the mental model, terminology, contracts, and examples? Is important reasoning buried or repeated? |
| Discoverability | Where would someone first encounter the action? Can they tell what happened and recover if it fails? Which steps exist only because the product hides information? |
| History | Does the document respect existing decisions and compatibility commitments? Does it explain what changes and what a future maintainer should preserve? |
| Evidence | Are important claims supported, assumptions labelled, and relevant operational or migration risks examined? Would more research actually change the choice? |

A missing comparison table is not a defect if prose explains the tradeoff.
A small decision may need no alternatives section. An early proposal may
properly leave implementation details open; an implementation-ready design
needs enough detail to act on. Conversely, a polished document can still omit
a critical migration or failure case.

## Findings

Lead with the highest-impact issues. For each, give:

- **Location:** file and line, or a precise section when line numbers aren't
  available.
- **Gap and consequence:** what is missing or contradictory, and how it
  affects the decision, implementation, reader, or operation.
- **Smallest useful improvement:** a concrete question, evidence to add,
  clarification, or design issue to resolve.

Use severity based on consequence: blocking when the decision cannot safely
proceed; important when it risks substantial rework or misunderstanding;
minor for local clarity improvements. Don't label every missing section
critical or treat wording preferences as correctness issues.

Consolidate duplicate findings across lenses. Separate verified contradictions
from questions and unverified concerns. Don't claim a cited source or code
path was checked if it wasn't.

## Output and boundaries

Follow the user's requested format. Otherwise give a brief readiness verdict,
the actionable findings, and any material limitation of the review. No
finding quota, empty rubric sections, repeated action list, or obligatory
praise. Say plainly when no significant issues were found.

When an edit is also requested, preserve the author's intent and established
facts; flag unresolved design choices rather than silently deciding them.
Don't change implementation or accepted decision history as a side effect.
