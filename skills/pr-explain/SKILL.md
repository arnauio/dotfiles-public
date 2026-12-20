---
name: pr-explain
description: Explain PRs (or a PR stack) at a high level to a senior engineer who hasn't followed the work. Invoke explicitly with /pr-explain.
disable-model-invocation: true
metadata:
  argument-hint: "<PR numbers, links or bookmarks>"
---

Explain the before and after in tables. Keep it super high level: the reader is a senior software engineer who hasn't been tracking this feature or work. Start with something they can understand, with its context and explanations. Don't get technical into code paths or concrete services; keep everything at user level or high-level architecture. They'll ask follow-up questions later; use cheaper sub-agents to explore code as needed.

Use `gh` to read the PR descriptions and diffs. Also:
- If a PR adds a design doc (RFC/ADR), read it in full; it carries the why.
- Check whether the PRs actually reached main: stacked PRs can merge into each other's branches. Follow `baseRefName` (`gh pr view <n> --json state,baseRefName`, then `gh pr list --head <base> --state all`) until it reaches main.
- Only state what the PRs, docs or reviews say; write "not stated" rather than guess.
- The repo uses jj: never run git commands that change anything, and never move `@`. Read a PR's code with `gh pr diff` or `jj file show -r <rev> <path>`.
