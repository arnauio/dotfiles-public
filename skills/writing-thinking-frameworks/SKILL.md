---
name: writing-thinking-frameworks
description: Analyze written material (PRs, design docs, Slack messages) through structured thinking frameworks to anticipate colleague reactions, surface weaknesses, and improve decision quality
---

## Purpose

Analyze written material to surface weak assumptions, likely reader questions,
and consequential risks. Use frameworks to improve a decision or message,
not to produce six versions of the same critique.

Match the request's depth. A short Slack message usually needs a few concrete
observations; a design decision may justify deeper analysis.

## Select useful lenses

Read the material and identify its purpose, intended audience, and decision
or action. Use only lenses that reveal something material; one can be enough.
Framework names need not appear in the output unless useful or requested.

| Lens | Questions that make it useful |
| --- | --- |
| First principles | What problem must be solved? Which constraints are real, which are assumed, and does the solution follow from them? |
| Six thinking hats | Consider facts, reactions, caution, benefits, alternatives, and process separately. Which perspective exposes a real missing consideration? |
| Socratic questioning | What is ambiguous? Which claim lacks evidence or contradicts another? What would change the conclusion? |
| Theory of constraints | What currently limits progress or throughput? Does the proposal use that constraint well, align other work around it, or credibly relieve it? |
| Mental models | Change one condition in a worked example. Can a reader predict the result from the stated rules? If two outcomes seem plausible, which missing rule would settle it? |
| Systems thinking | Who and what else is affected? What dependencies, feedback loops, delayed effects, or downstream consequences matter? |
| OODA: observe, orient, decide, act | Are the observations sufficient, the interpretation justified, the decision explicit, and the next action and feedback clear? |

For six hats, distinguish white (evidence), red (reactions), black (risks),
yellow (benefits), green (alternatives), and blue (process). These are thinking
modes, not fixed personality types. Don't force all six into the answer.

## Ground the analysis

- Tie each observation to a passage, claim, or specific omission.
- Separate facts in the material from assumptions and your inferences.
- Describe **possible** reader objections, not invented internal monologues
  or confident predictions of named colleagues' reactions.
- Attribute a question to a role only when its responsibilities make it
  relevant: for example, an operator may need rollback criteria.
- Consider strengths or supporting evidence when they affect the decision;
  don't manufacture weaknesses to make the review look thorough.
- Follow external references only when needed for a material claim, and
  disclose what remains unverified.
- Scale recommendations to the decision. Don't ask a casual announcement to
  become an architecture proposal.

For a disputed decision, state the strongest opposing case in terms its
advocate could accept. Identify the assumption both options turn on and
the smallest observation that would change the recommendation. If the
disagreement is about priorities, name the tradeoff for the decision maker.

## Return actionable findings

Follow the user's format. Otherwise give a brief assessment, then prioritized
findings that combine:

1. The claim or gap and why it matters.
2. The relevant reader question or consequence, if useful.
3. A concrete improvement, evidence to gather, or decision to resolve.

Consolidate overlapping framework findings. Avoid separate repeated lists of
observations, predicted reactions, suggestions, and priority actions. No
finding quota or obligatory content-type header.

Reviewing is read-only. Offer wording when helpful, but rewrite the full
document or edit its file only when requested. The goal is better reasoning
and communication, not an unnecessarily adversarial tone.
