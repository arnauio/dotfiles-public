---
name: pr-explain
description: Explain PRs (or a PR stack) at a high level to a senior engineer who hasn't followed the work. Invoke explicitly with /pr-explain.
disable-model-invocation: true
metadata:
  argument-hint: "<PR numbers, links or bookmarks>"
---

Start with who is affected, what they could do before and what changes.
Give a compact before/after table for a senior engineer new to the work.
For a stack, explain the combined result once, then give one line per PR
in dependency order. Keep the overview at user or architecture level.
When preparing a review, use this analysis as context for the findings.

Use short tables for changed contracts. Skip untouched areas.

- **API.** Compare each affected endpoint's method, path and purpose.
  Show changed request fields, responses, status codes and auth scopes.
  Identify public and internal endpoints and explain any caller breakage.
- **Persistence.** Compare each affected table, collection, stored file
  or cache key. Identify readers, writers and new meanings for existing
  fields even without a schema change. Check whether a migration or
  backfill is needed and whether old and new code can run together.

Keep endpoint, field and table names in these sections.

## Check the evidence

Read each PR's description, actual base and head SHA, diff and relevant
reviews with the hosting tool or `gh`. Read added design docs in full.
Check claims against the implementation. Cite the PR or changed file for
surprising behavior and flag anything the evidence doesn't settle.

For a merged child, follow the base branch to its parent PR in the correct
repository. Verify that the parent actually carried the change to the
default branch. Check the resulting code when a squash, rebase or reused
branch makes ancestry ambiguous. Stop at an open parent, missing evidence
or a repeated link. Report what merged, what reached the default branch and
what is known about rollout separately.

Keep the checkout unchanged. In JJ use `jj --ignore-working-copy file show -r <rev> <path>` to read a revision without moving `@`.
