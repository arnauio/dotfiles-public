# When the time goes on CPU or memory

Profile first: a CPU flamegraph for time, a heap or allocation profile for
memory. Find the widest frames and the types with the most instances. For each
numerous type, bytes per element with padding times the count shows where to
start. Where the platform has counters, record cache misses, instructions and
cycles too.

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

Sources: Andrew Kelley, "A Practical Guide to Applying Data-Oriented Design",
Handmade Seattle 2021, and the Zig compiler PRs it describes; Richard Fabian,
"Data-Oriented Design", dataorienteddesign.com, 2018.
