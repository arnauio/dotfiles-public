---
name: ts-test
description: >
  Principles and coding practices for writing TypeScript tests.
  Use when writing, reviewing, or refactoring tests in a TypeScript codebase.
  Applies to unit and integration tests. Examples use Jest / Vitest syntax
  (the matchers are interchangeable — call out the framework only where it differs).
---

## Purpose

Write tests that detect broken observable contracts and explain failures.
Use the project's runner, entry points, and existing conventions. Keep pure
logic tests fast; use integration tests for meaningful I/O boundaries.

For a small change, add or run tests that cover its risk. Do not redesign the
test harness, refactor unrelated production code, or broaden checks after the
relevant tests pass without a concrete reason.

## Test shape

Arrange explicit input, call the public API, and assert the promised result.
Name the subject and case so the failure explains what broke.

```ts
import { describe, test, expect } from 'vitest';
import { parseOrder } from './parseOrder';

describe('parseOrder', () => {
    test('valid JSON returns the complete order', () => {
        const order = parseOrder('{"id":"abc","amount":42}');
        expect(order).toStrictEqual({ id: 'abc', amount: 42 });
    });
});
```

Use the equivalent Jest API in a Jest project. Each test should establish one
behavior; several assertions can support that same behavior.

## Assertions and data

- Compare a complete value object with `toStrictEqual` when its complete shape
  is the contract. Use `toEqual` deliberately when its looser treatment of
  missing/undefined fields is intended.
- Use focused assertions when only a field, invariant, or side effect is the
  contract. Do not couple a balance test to unrelated order metadata.
- Assert observable behavior rather than private fields or incidental call
  order. Verify interactions when the interaction itself is promised, such
  as sending exactly one notification.
- Keep meaningful inputs and expected values visible. Prefer a small local
  factory for complex fixtures; shared factories are fine when they do not
  hide what the test depends on.
- Reserve `beforeEach` for shared lifecycle or genuinely common setup.
- Use snapshots selectively for reviewable serialized output, not as a
  substitute for deciding what behavior matters.
- Keep type-level tests with the relevant API, using the project's actual
  type-checking setup. TypeScript types do not validate untrusted runtime data.

## Collaborators

Prefer injected fakes for owned I/O boundaries when they let tests assert
behavior. Reuse a narrow fake; do not build an elaborate parallel implementation
for a small test.

Where a fake models important semantics, run the same contract cases against
the fake and real implementation to detect drift. Follow the project's setup
and isolation conventions for the real implementation.

Use module mocks sparingly for boundaries that cannot reasonably be injected.
Check that their shape and behavior match the real dependency. Do not change a
public API solely to avoid one appropriate mock.

## Async and resources

- Await completion signals or returned promises. Avoid arbitrary sleeps.
- Use the runner's retry assertions for genuinely eventual behavior, and fake
  timers or an injected clock for time-dependent behavior. Restore clocks and
  mocks after each test.
- Do not assume an empty database. Isolate test data, use unique identifiers,
  and query the records created by the test.
- Close connections and clean up resources owned by the test. A test must not
  remove another run's data.
- Distinguish pure tests from tests touching disk, databases, or networks when
  choosing what to run; do not invent a new tagging scheme just for this skill.

Before finishing, check that the test would fail for the relevant regression,
does not fail on an unrelated implementation detail, and runs through the
repository's normal commands.
