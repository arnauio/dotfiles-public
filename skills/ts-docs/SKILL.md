---
name: ts-docs
description: >-
  Write and review TypeScript documentation comments. Use when adding or editing
  TSDoc / JSDoc on exported types, functions, classes, or React components.
  Prefer minimal, human-sounding docs: explain intent, constraints, and usage
  without restating what the type signature already says.
---

## Purpose

Write documentation that explains what a caller cannot learn from the types or
implementation alone. Follow the user's scope and the repository's conventions.
For documentation-only requests, leave signatures, runtime code, and compiler
directives unchanged; flag a possible code improvement separately.

## What earns a comment

- Public APIs with non-obvious constraints, side effects, ordering, concurrency,
  error behavior, defaults, deprecations, or cleanup responsibilities.
- Domain or protocol rules that explain otherwise surprising code.
- Temporary compromises with a concrete exit condition or issue reference.

Skip obvious helpers, trivial accessors, repeated prop descriptions, and comments
that merely narrate names or control flow. An export does not automatically need
a paragraph of TSDoc.

## Shape

Start with one plain-English summary. Add a short `@remarks` paragraph only
when callers need the rationale or constraints. Use `@param`, `@returns`,
`@typeParam`, and `@defaultValue` for information the signature does not carry.
Use `@throws` for actual thrown errors; it is documentation, not a checked
exception contract. Do not introduce a Result type just to document an API.

Add `@example` when a usage example teaches more clearly than prose.
Preserve the project's release tags and `@internal` conventions; those can
affect generated declarations. Use `@deprecated` with the replacement and
migration context when known, and `{@link symbol}` for useful cross-references.

```ts
/**
 * Refreshes the cached signing keys for the tenant.
 *
 * @remarks
 * Call after a key-rotation event. The cache is swapped atomically so readers
 * never observe a partial update. Concurrent refreshes share the same work.
 */
export function refreshKeys(tenantId: TenantId): Promise<void>;
```

This is an example of shape, not permission to invent guarantees. Verify each
claim against the implementation, tests, or supplied requirements.

## Inline comments and review

Use short inline comments for reasons, units, protocol quirks, and maintenance
constraints. Keep relevant facts next to the code they explain.

Before finishing, check that every comment adds information, makes only
supported claims, and can be understood without a conversation recap. Remove
redundant prose in scope. Do not delete lint or type-check directives as though
they were ordinary comments; explain a missing rationale or report it.
