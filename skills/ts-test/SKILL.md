---
name: ts-test
description: >-
  Write, review, or refactor TypeScript tests that fail only when behavior
  breaks: seeded random data over fixtures, parallel-safe tests that tolerate
  a dirty database, fakes over mocks, and integration tests that also run as
  acceptance tests. Use when working on unit or integration tests in a
  TypeScript codebase.
---

## Purpose

A test should fail when behavior breaks, pass when it doesn't, and make the
failure easy to reproduce. Use the project's runner, helpers and conventions.
Cover the risk of the change in hand; don't build a new harness for it.

## Data

Prefer seeded random data over fixtures. Generate what the test doesn't care
about, and write out what it does:

```ts
test('rejects a refund above the amount paid', () => {
    const order = makeOrder(random, { amount: 42 });
    expect(() => refund(order, 43)).toThrow(RefundTooLargeError);
});
```

- Draw all random data from one seed. Print it on failure and accept it as
  input, so a rerun gets the same data. No bare `Math.random()` or unseeded
  faker.
- Take expected results from the explicit values or from an invariant. Don't
  repeat the production logic to compute them.
- When random data finds a bug, add a test with the failing values written out.
- Keep a fixture when the exact bytes matter, such as a captured payload or a
  file format.

## Isolation

- Tests pass in any order, in parallel, and against a database that already
  has data. Create the records you need, query only those, and never delete
  another run's.
- Make names and keys unique with a per-run ID, not the seed. Otherwise
  replaying a seed collides with the rows it left last time.
- Wait for a signal, a promise or the runner's retry assertion, never a sleep.
  Control time with an injected clock or fake timers, and restore them.

## Assertions

- Assert what callers can observe, not private state or call order. Check a
  call only when the call is the promise, such as sending one email.
- Compare the whole value with `toStrictEqual` when its shape is the contract.
  `toEqual` ignores `undefined` fields. Otherwise assert only the field that
  matters.
- Use snapshots for serialized output a reviewer will actually read.

## Fakes and mocks

- Inject a small fake at I/O boundaries you own. Use a module mock only where
  you can't inject.
- If a fake copies behavior that matters, run the same tests against the fake
  and the real thing, so they can't drift apart.

## Integration tests

- Take the URL, credentials and input size from setup, and never check which
  environment the test is in. The same test can then run as an acceptance or
  stress test.
- When a unit and an integration test prove the same thing, keep the
  integration test if it can also run as an acceptance test. Keep unit tests
  for edge cases that are cheaper to cover there.

## Verify

Break the behavior and check that the test fails for that reason, then restore
it. Run the tests through the repo's own commands and report the results.
