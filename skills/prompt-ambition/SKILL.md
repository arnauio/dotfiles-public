---
name: prompt-ambition
description: >-
  Rewrite a prompt or task so it asks a model for more: the outcome behind the
  task, the raw data and methods the field's best would use, a judge other
  than the model, and fields the task doesn't obviously need. Based on Felix
  Rieseberg's "How to be more ambitious". Invoke explicitly with
  /prompt-ambition.
disable-model-invocation: true
metadata:
  argument-hint: "<prompt or task>"
---

Take the prompt the user gives, or the task in this conversation, and rewrite
it to ask for more. Speed, the same work done faster, needs no help. Push on
altitude, depth and range.

Deeper, not bigger. The usual failure is a longer prompt with more sections,
a persona line and "be thorough". Every change should alter what the model
does, not how the prompt sounds.

## Altitude: the outcome behind the task

Ask what should happen once the task is done, and what that is for. Rewrite
toward that:

- A one-off becomes a standing goal: not "fix this Sentry error" but "keep
  this route free of errors".
- A deliverable becomes the decisions it feeds: the most urgent ones, with
  the case for and against each.
- A routine becomes its purpose: design a better way to get what the routine
  exists for, show on past data that it would have worked, and run it next to
  the old one.

Altitude fits work with a real outcome, the kind people hold meetings about.
Skip it for creative work. If you can't tell what should happen next, ask that
one question before rewriting.

A standing goal only works if the model can act without the user: fetch the
data, reach the systems, reproduce and verify on its own. Note what's missing.

## Depth: how the field's best would do it

Before rewriting, answer four questions for yourself: what would a top
practitioner do here that the prompt doesn't ask for, what raw material would
they start from, which methods and tools would they use, and what other than
the model or the user would show the result is right. Then:

- **Instruments, not vocabulary.** A persona changes the words, not the
  methods. Name the methods and tools (a database and a statistical model,
  not a markdown table). You know what experts use; fill it in instead of
  asking.
- **Raw material.** Point at logs, events, traces, source data, the code. Not
  the dashboard, summary or template someone already digested.
- **Test the beliefs.** Turn each assumption in the prompt into something to
  reproduce or break from the raw data: "we think the slowdown is the
  database; reproduce that from the traces before fixing anything".
- **New knowledge.** Once deep in the data, ask for the blind spot: a signal
  nobody tracks yet, shown to predict on data it hasn't seen.
- **Unreasonable target.** By default ask for far more than was asked, 20x
  rather than 2x, say it's reachable, and say to keep going when it looks
  impossible. The user's own number stays the floor.
- **Outside judge.** The model never grades its own work. Name what does: a
  test, a benchmark, held-out data, a tool it can run for fast feedback.

## Range: other fields

- Restate the task as verbs. A design doc isn't "a document"; it's getting
  reviewers to agree on one approach and catch its failure modes before code
  exists. The verbs show which fields apply.
- Pick the crew you'd hire if the result had to be great, including at least
  one adversary paid to find it wrong: a short seller, a pentester, a hostile
  reviewer.
- Each member adds what their field does, not how it talks: research the
  position the way a short seller does, don't write like one. Where the tool
  runs subagents, a member can be one.

## Output

1. The goal behind the task in one line, and which of altitude, depth and
   range the rewrite uses. Say why you skipped any.
2. The rewritten prompt in one fenced block, ready to paste. Keep the user's
   hard constraints: deadline, budget, what must not change.
3. What it needs that the model doesn't have yet: data, access, tools to
   install, the outside judge. One line each.

Run the rewrite only when asked.

Source: Felix Rieseberg, "How to be more ambitious: A tutorial for humans with
models", felixrieseberg.com, October 2026.
