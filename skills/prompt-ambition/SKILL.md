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

- A recurring issue can suggest a prevention goal. For a route that keeps
  failing, ask how to catch the class of error before the next release.
- A deliverable becomes the decisions it feeds: the most urgent ones, with
  the case for and against each.
- A routine becomes its purpose: design a better way to get what the routine
  exists for, show on past data that it would have worked, and run it next to
  the old one.

Altitude fits work with a real outcome, the kind people hold meetings about.
Skip it for creative work. If you can't tell what should happen next, ask that
one question before rewriting.

For a recurring failure, compare incidents before assuming a common
cause. Propose a regression check that would have caught the earlier
examples. Keep the immediate fix distinct from any ongoing monitoring.
A rewritten prompt doesn't grant access or authorize a recurring job.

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
- **Stretch target.** Keep the requested threshold. If the evidence
  suggests a larger gain, propose it separately and say what measurement
  could establish feasibility. Check the ceiling before promising a number.
- **Outside judge.** The model never grades its own work. Name what does: a
  test, a benchmark, held-out data, a tool it can run for fast feedback.

## Range: other fields

- Restate the task as verbs. A design doc isn't "a document"; it's getting
  reviewers to agree on one approach and catch its failure modes before code
  exists. The verbs show which fields apply.
- Choose another field when it adds a useful test. Have a skeptical reviewer
  look for counterexamples, for instance. Use the method directly if a
  separate reviewer isn't available.

## Output

1. The goal behind the task in one line, and which of altitude, depth and
   range the rewrite uses. Say why you skipped any.
2. The rewritten prompt in one fenced block, ready to paste. Keep the user's
   hard constraints: deadline, budget, what must not change.
3. What it needs that the model doesn't have yet: data, access, tools to
   install, the outside judge. One line each.

Include a stopping condition for open-ended work. If this feeds a decision
in another workflow, return the proposed scope, evidence and stopping point
there. Run the rewritten task only when asked.

Source: Felix Rieseberg, "How to be more ambitious: A tutorial for humans with
models", felixrieseberg.com, October 2026.
