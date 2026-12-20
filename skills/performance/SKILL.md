---
name: performance
description: >-
  Make a hot path faster or smaller in a measured loop: set a target and a
  benchmark, profile (a flamegraph for time, a heap profile for memory),
  change one thing, profile again, keep or revert, repeat. The changes come
  from data-oriented design: shrink the data you have most of, and process
  what exists instead of branching on flags. Based on Andrew Kelley's "A
  Practical Guide to Applying Data-Oriented Design" and Richard Fabian's
  "Data-Oriented Design". Invoke explicitly with /performance.
disable-model-invocation: true
metadata:
  argument-hint: "<target, benchmark, profile or hot path>"
---

Without a number to beat, optimization is guessing. Each round changes one
thing and keeps it only if the numbers say so.

## Setup

- **Target:** what gets better (wall time, peak memory, allocations, a hard
  limit) and by how much. The user's number is the floor.
- **Benchmark:** one command that runs the hot path on realistic input, the
  same way every time, in a release build. If there isn't one, build it
  first; it's the judge.
- **Baseline:** wall time and peak memory, plus cache misses, instructions
  and cycles where the platform has counters. Run it a few times to know the
  noise.
- **Tests** that pin the behavior, so a faster wrong answer doesn't count.

## Loop

1. **Profile:** a CPU flamegraph for time, a heap or allocation profile for
   memory. Find the widest frames and the types with the most instances.
2. **Size the data:** for each numerous type, bytes per element with padding
   times the count. Start with the type you have the most of.
3. **Predict** one change and what it should save, before writing it.
4. **Change** that one thing.
5. **Measure** with the same benchmark and input. Keep it if it beats the
   noise and the tests pass; otherwise revert. Report every delta,
   regressions included.
6. **Log** the change, prediction, result and verdict, then profile again:
   the hot spot moves.

Stop at the target, after three rounds in a row with no gain, or when what's
left is outside the code (I/O, network, a dependency). Say which.

## What to change

Reshape the data before tuning the code, and only where there are many of
something.

From Kelley:

- **Indices, not pointers:** a 32-bit index into an array halves the field,
  lowers alignment and survives reallocation. Use a distinct handle type
  where the language has one, since raw indices lose type safety.
- **Flags out of band:** keep a separate array per state instead of a
  boolean or state enum in every element. Membership is the flag, the
  padding goes, and a loop over live items never loads dead ones.
- **Padding:** order fields largest first, or split them out.
- **Struct of arrays** when loops read a few fields or padding is wasted.
  Not when every access reads all fields together.
- **Sparse fields in a side map** keyed by index, not an optional in every
  element. Keep it inline when most elements have it.
- **Encodings, not polymorphism:** a small tag and a fixed payload per
  element, with variable-size data in a shared extra array the payload
  points into. Fit the encodings to the real distribution; several tags per
  kind are fine.
- **Recompute what's cheap** instead of storing it, such as line and column
  from an offset.

From Fabian:

- **Existence over state:** a row in a table of damaged items, not
  `if (hurt)` in every update. A state change moves the row.
- **Normalize:** one fact in one place, keyed by id, with no nulls or arrays
  in cells and nothing stored that can be derived.
- **Batch:** the unit of work is a table, not an object. One pass over an
  array beats per-object calls, virtual dispatch and per-object dirty flags.
- **Search and sort less:** ask whether you need to at all, and keep search
  keys apart from their payloads.
- **Accumulate locally** and merge once, rather than writing shared state
  inside the loop.

In a garbage-collected language the same rules mean fewer, flatter objects:
typed or parallel arrays, preallocated slices, no allocation per element in
the hot loop.

## Output

The baseline, one line per round (change, prediction, result, kept or
reverted), the final numbers against the baseline, and why it stopped or
what to try next.

Sources: Andrew Kelley, "A Practical Guide to Applying Data-Oriented Design",
Handmade Seattle 2021, and the Zig compiler PRs it describes; Richard Fabian,
"Data-Oriented Design", dataorienteddesign.com, 2018.
