---
name: performance
description: >-
  Reduce latency, CPU, memory or cost. Pick a measurable target, find what
  limits it, then benchmark one change at a time. Covers I/O, data-oriented
  design and a live board for longer investigations. Invoke explicitly with
  /performance.
disable-model-invocation: true
metadata:
  argument-hint: "<what feels slow, or a target, benchmark, profile or hot path>"
---

Judge each change by what it saves across the whole task. A faster lookup
may barely change the wait. Lower peak memory can be a win on its own.

## 1. Pick the problem

For an open question, compare two or three candidates in a short table.
For a named hot path, assess it directly.

- Who pays the cost, and how often?
- What share of the task does it account for?
- What's the most we could save if this part were free? Account for work
  that overlaps it. If the ceiling is too low, say so and offer a better
  candidate. Sometimes none is worth doing.

Separate measurements from estimates and unknowns. Agree on the workload,
the metric and its target (such as p95 latency, peak bytes, allocations or
cost per request). Keep the user's threshold and any limits on regressions.

## 2. Diagnose

- Read the path end to end. Use existing benchmarks and profiles. Query
  production only for a number the code can't give, and say which one.
- For latency, list each step, its duration and what it waits on. Mark
  parallel work and unexplained gaps. Follow the critical path to find what
  delays completion. See [references/io.md](references/io.md) for I/O.
- For CPU or memory, use [references/data.md](references/data.md). For
  cost, count the operations or resources being billed.

**Confirm the problem and target before building a benchmark or changing
code.** If another workflow requires approval, present the diagnosis at
that gate and resume at step 3 after approval. Otherwise, ask only if the
user hasn't already specified both.

## 3. Establish the baseline

Reuse a benchmark or make one command that runs the real code in a release
build. Use realistic inputs at relevant sizes. Aim for about a minute.

- Include all the work. List omissions and assumptions. Simulate only what
  you can't run and give the source of each simulated delay. Compare with
  production when available and report any gap.
- Record the target metric, elapsed time, CPU, peak memory and call count
  where available. Repeat runs and alternate the order of variants. Keep
  noisy metrics visible. If the difference is hard to distinguish from
  noise, run more trials or mark it inconclusive.
- Pin the expected behavior with tests. For changes to persistence, ordering
  or concurrency, inject faults in isolation. Verify that the tests catch
  failures such as a lost write, a skipped step or a stale read.

## 4. Loop

1. Rank ideas by expected savings, effort and risk. Try the smallest useful
   one. Predict the change in the target metric against the last kept version.
2. Before editing, ask why the step exists. Trace callers that depend on the
   value, order or timing. Explain how the new design preserves those
   guarantees, including retries, concurrent writes and mixed versions
   during a deploy where relevant.
3. Change one thing. Run the same benchmark and tests. Keep it only if the
   target metric improves beyond noise, regression limits hold and tests
   pass. Otherwise revert just this round.
4. Log the prediction, measured change from the last kept version, total
   change from baseline and verdict. Include regressions and inconclusive
   results. Profile again after a win.

Compare designs under the same assumptions, and test the important ones at
a second value. Stop at the target, after three rounds in a row with no gain,
or when the remaining ideas cost more than they give. Say which.

## 5. Verify and report

Run the relevant integration tests. For persistence, ordering or concurrency
changes, get an independent review of the benchmark and the change. Give
the reviewer the code without your conclusion. Flag missing checks before
claiming a verified win.

Report why the problem mattered, before and after in absolute units for the
whole task, one line per round, what is assumed or untested and what to try
next.

## Status board

For short tasks, log rounds inline. For longer investigations, keep a JSON
file in the scratchpad using the example in [scripts/board.py](scripts/board.py).
Update it after each round. Keep insights short and remove disproved claims.

Use the [Rex guide](../rex/SKILL.md) to identify the session and anchor
pane. In a background session, never infer them from `REX_BLOCK` or
`rex whoami`. Without Rex or a known target, run the script once without
`--watch` and show the result inline.

With explicit IDs and absolute paths, open a pane alongside the work.

```sh
rex split -s "$session" -b "$anchor" --split=right --ratio 35 --label Performance \
  --focus=false --json -- python3 "$skill/scripts/board.py" "$data" --watch
```

Save `.block_ids[0]` as `board`. Check the layout with
`rex capture -s "$session" -b "$board" --trim`. Close only the board
pane when done.
