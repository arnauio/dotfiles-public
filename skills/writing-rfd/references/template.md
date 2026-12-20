# Technical design template

Prefer the repository's existing format. This is a menu, not a completeness
test. Start with the decision and the reasoning needed to implement and
maintain it. Rename, merge, or omit sections that add no value. Include only
credible alternatives; the template does not require two. A table can make
options clearer when they share comparison criteria.

```markdown
# Design: Title

**Status:** proposal | accepted | implemented | rejected | superseded
**Date:** YYYY-MM-DD

## Summary

One paragraph explaining the decision and why it matters.

## Context

Why is this needed? What problem does it solve? What constraints matter?

## Decision

What we will build and the main design choices. Explain responsibilities,
contracts, data flow, and failure behavior where they matter. State the
invariants future changes must preserve.

## Why this approach

How does the decision satisfy the constraints? Name meaningful tradeoffs and
assumptions.

## Alternatives Considered

Compare credible options against the same relevant constraints, if any.

## Implementation Considerations

Migration, compatibility, operation, rollout, or phases that affect how this
decision can be implemented safely, if any.

## Known Implementation Gaps

- Parts of the accepted design that have not shipped, if any.

## Open Questions

- Material choices still awaiting a decision, if any.
```

Add a mental model, non-goals, operability details, consequences, design drift,
future work, or references when they help the reader. After implementation,
update factual details and remaining gaps. Preserve accepted rationale and
record changed decisions using the repository's amendment or supersession
convention.
