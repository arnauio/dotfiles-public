---
name: writing-humanizer
description: Rewrite AI-sounding text so it reads naturally without changing what it says. Checks prose against 35 patterns — inflated claims, sales language, vague sources, repetitive structure, stock AI words, passive voice, filler, chatbot artifacts. Invoke explicitly with /writing-humanizer.
license: MIT
disable-model-invocation: true
metadata:
  author: blader
  upstream: github.com/blader/humanizer — SKILL.md @ e2e92e7
  version: "2.11.2"
---

## Purpose

Rewrite formulaic or AI-sounding prose so it reads naturally **without
changing what it says**. This is an editing skill, not an AI-authorship test.

Keep every claim, name, number, date, qualification, quotation, and citation.
You may restructure and shorten the prose, but don't invent facts, opinions,
reactions, or personal experiences to make it feel human. Fiction follows the
user's creative brief.

## Voice comes first

Use the user's instructions and writing sample as the style authority. Notice
sentence length, vocabulary, punctuation, paragraph openings, humor, and
deliberate quirks. A sample that uses em dashes does not need them removed.

Without a sample, preserve the source's register and point of view. Keep
technical, reference, legal, and factual text appropriately neutral. In
personal prose, preserve real asides, mixed feelings, uncertainty, specificity,
and uneven rhythm. Don't manufacture those qualities.

Before smoothing an unusual line, say what the edit would improve. If
[“Onboarding is speed”](https://arnaudiaz.com/writing/user-experience-tool/)
becomes “Fast onboarding is important,” the writer's
definition has turned into a general opinion. Keep the original when the
surrounding paragraph makes its meaning clear.

## Editing pass

Read the whole passage before changing individual phrases. Focus on patterns
that actually weaken it:

| Pattern family | Useful edit |
| --- | --- |
| Inflated importance or sales language | State the supported result; keep substantive scope and qualifications. |
| Vague authority or generic analysis | Retain named evidence. Flag missing support when material; don't invent a source. |
| Stock vocabulary and padded verbs | Choose precise, ordinary wording where it preserves meaning. |
| Repetitive contrasts, triads, or dramatic fragments | Restructure the paragraph when the rhythm is doing no useful work. |
| Excessive signposting and recaps | Remove scaffolding that repeats rather than guides. |
| Mechanical formatting or chatbot artifacts | Use the format the reader needs; remove stray assistant-facing text. |
| Passive, evasive, or over-hedged prose | Clarify the actor and confidence only when the source supports it. |
| Flattened personality | Restore the writer's existing detail and cadence, not an invented persona. |

For ambiguous cases or a detailed pass, consult the relevant numbered
examples in [35 pattern examples](references/patterns.md). Don't load or
recite the catalogue for a simple rewrite.

## False positives and preservation

Good grammar, formal vocabulary, curly quotes, an em dash, a transition word,
or deliberate repetition are not defects by themselves. Several weak
patterns may justify editing; they still do not establish who wrote the text.

Keep useful disclaimers, legal/safety notices, genuine alternatives, named
objections, and necessary technical terms. Don't rewrite watched phrases
inside quotations, titles, proper names, or examples discussing those phrases.
Avoid making clear prose casual merely to appear less polished.

## Check and return

If the text already sounds natural, keep it. In a short update, preserve
the difference between a plan, a local test, a merged change and a rollout.

Compare the rewrite against the source for factual additions, omissions,
changed certainty, and distorted voice. Revise awkward paragraphs around
their main point instead of swapping a list of suspect words. Keep drafting
and self-critique internal unless the user asks to see them.

Return only the final rewrite by default. Add an explanation or before/after
comparison when requested. In an embedded task, return the text that task needs.

Edit a file when the user requests a file rewrite, not merely because they
name one for review. In file mode, change prose only; preserve code blocks,
YAML metadata, data, and link targets unless their edits are also requested.
Then give a short summary.

Source: [Wikipedia: Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing),
maintained by WikiProject AI Cleanup; upstream attribution is in the metadata.
