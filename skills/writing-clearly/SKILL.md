---
name: writing-clearly
description: >-
  Write or tighten prose so the reader gets it in one pass: list and order the
  points before drafting, pitch it at what the reader already knows, use plain
  words, then cut. Based on Edward T. Thompson's How to Write Clearly. Invoke
  explicitly with /writing-clearly.
disable-model-invocation: true
---

The job is to explain something, not to show what you know. Write a fine
phrase if it comes, then ask whether it helps the reader understand. If it
doesn't, cut it.

## Points first

For a short message, lead with the decision, request or result. Add only
the context the reader needs to act. Preserve who promised what and how
certain it is. A suggestion must still read as a suggestion.

For longer pieces, work out where the text ends before drafting.

1. Write down every point you need to make, one line each.
2. Group the points that belong together.
3. Order the groups: what must come first for the rest to make sense, and
   what matters most.
4. Order the points within each group.
5. Only now add an opening and a close, and keep both short.

Moving or dropping a point is cheap here and expensive once it's prose. Keep
the list to yourself unless asked.

To clarify existing text, work in reverse: pull out its points, fix the list,
then rewrite from the list. Keep every claim, name and number.

## Start where the reader is

Name the reader and what they already know before you write. They didn't see
this conversation, the files you read, or the names you made up along the
way. Don't write above what they know, and don't explain what they already
know.

For text people scan, read the headings and opening lines on their own.
Put the words people look for early. “Recover a deleted branch” gives
someone in a hurry more to go on than “What if something goes wrong?”

## Words

- **No jargon.** Jargon is a word only people with specialist knowledge
  know: code names, acronyms, internal identifiers, labels coined during the
  task. Say what the thing is or does. Keep a technical term the reader uses
  too, and define it once if they might not.
- **Familiar combinations.** Put words together the way people say them:
  "we want everyone to use it", not "we're endeavouring to drive broad
  adoption". Familiar is not loose. Every pronoun needs one possible referent.
- **First-degree words.** Pick the word that brings the thing straight to
  mind, not one the reader has to translate first: use, not leverage or
  utilize; help, not facilitate; enough, not sufficient; fix, not remediate.

These are defaults, not bans. The reader's own vocabulary wins.

## Stick to the point

Every sentence belongs to a point on the list. When one doesn't, add the
point to the list or cut the sentence.

## Cut

Read the draft once more only to make it shorter:

- Windy phrases: in order to → to; at this point in time → now; due to the
  fact that → because; in the event that → if.
- Passive verbs you can make active by naming who acts.
- Negatives the positive already covers: "it's not slow, it's blocked on the
  lock" → "it's blocked on the lock".
- Adjectives and adverbs that add no fact.
- Extra evidence. One good example beats three.
- Recaps of what the reader just read.

Stop when the next cut would lose something the reader needs.

The genre skills (`writing-spec`, `writing-rfd`, `writing-technical-docs`)
decide what a document contains; this one decides how it reads.
`writing-humanizer` rewrites text that sounds machine-written.

Source: Edward T. Thompson, editor-in-chief of Reader's Digest, "How to write
clearly", written for International Paper.
