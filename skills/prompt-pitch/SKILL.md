---
name: prompt-pitch
description: >-
  Brainstorm a task or issue before building it: the problem behind it, the
  beliefs it takes as given, a few approaches that differ in kind, and one
  pick with a small prototype to prove it. Ends with a prompt ready to hand
  to an agent. Based on Felix Rieseberg's "Hunger beats tenure". Invoke
  explicitly with /prompt-pitch.
disable-model-invocation: true
metadata:
  argument-hint: "<task, issue or link>"
---

Take the task or issue the user gives, or the one in this conversation, and
brainstorm it before anyone builds. Building is cheap now, so the work is
choosing what to build, and a small working prototype settles more than a
discussion does.

Two failures to avoid: taking the issue as written, with its named fix,
stated constraints and one approach; and a list of ten ideas with no pick.

## The problem

Read the issue, the linked discussion and the code. Work from raw material
(the code, logs, a reproduction), not the issue's summary of it. State the
gap: what should happen, what happens, and for whom. If the issue names a
fix, find the problem it's for; the fix becomes one option.

Go one level up only when it changes the answer, such as an issue that is
one symptom of a friction that shows up elsewhere. Stay at the size of the
issue; this is not a strategy exercise. If you can't tell what should
happen, ask that one question.

Walk the path the way a newcomer would, a new user or a new developer, and
note what seems odd nearby. People close to the code stopped seeing it.

## Beliefs

List what the issue and the code take as given: an API that can't change,
what users need, something too slow, something already tried. Mark each
verified, assumed or out of date:

- Check facts in the code, data and history: the old PR, the revert, the
  thread where it was decided.
- A belief about what a person wants or would allow gets checked by asking
  them. Flag it; don't settle it yourself.
- For "already tried", ask what changed. An idea that died when it took a
  month may take an afternoon now, and some died on an objection nobody
  pushed back on.
- Your own sense that something is hard is common knowledge too. Check it
  the same way.

## Options

A few approaches that differ in kind, not degree:

- The fix the issue asks for, or the smallest one.
- One that removes the problem instead of patching it: fix the class of
  bug, change the default, delete the feature.
- One that drops a belief you found assumed or out of date.
- Doing nothing or extending what exists, when that's viable.

One line each, with its cost and the belief it rests on. Skip a kind that
has no credible option rather than inventing a weak one.

Count cost where the complexity ends up, not only where the change is: a
smaller core that moves work into the code that maps, consumes or validates
it isn't simpler. When an option merges two concepts into one, test it on
cases at the boundary between them, not on examples that look the same
either way.

## Pick one

Pick one and say why. Don't merge options into a single plan; the good idea
gets lost among the weak ones. Name what would change the pick.

Propose the smallest check that could prove the pick wrong. Say what
result would support it and what would rule it out. Use an existing test,
reproduction or benchmark when it answers the question. If a prototype
is needed, name the real interaction it must exercise and what can be
faked without deciding the result in advance.

## Output

When this is a decision inside a larger task, give the recommendation,
the strongest alternative, the evidence and the next check. Stop at that
decision. For a standalone pitch, return the following.

1. The problem in two lines, and the fix the issue assumed if it differs.
2. The beliefs, each marked, with how you checked. The ones only a person
   can settle become questions for that person.
3. The options, one line each.
4. The pick, why, and what would change it.
5. A prompt to build the prototype, in one fenced block, ready to paste: the
   problem, the pick, what it must show, what to fake, the judge, and the
   issue's hard constraints.

Build it only when asked.

Source: Felix Rieseberg, "Hunger beats tenure: Advice for junior engineers",
felixrieseberg.com, October 2026. The cost and boundary-case paragraph in
Options is adapted from `model-refinement` in
[joshlf/skills](https://github.com/joshlf/skills) (MIT OR Apache-2.0).
