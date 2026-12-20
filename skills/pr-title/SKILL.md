---
name: pr-title
description: >-
  Write a scope-first title for a jj change or PR (Linux/Git/Go style, not
  Conventional Commits), and apply it with jj commit or jj describe. Invoke
  explicitly with /pr-title.
disable-model-invocation: true
---

Write a one-line title for a change or PR, following [the title rules](rules.md).

- Read the change first (`jj diff --git -r <rev>`, `gh pr diff`) and describe the final diff. An empty working copy may mean an existing revision or PR.
- Return one copyable line; alternatives only when useful.
- Most changes need only the title. Add a short body when the title can't carry the why: the broken before-state, motivation the code doesn't show, or a rollout consequence.

Then do exactly what was asked:
- Commit: `jj commit -m …` describes `@` and starts a new empty change on top. With paths, only those stay in the described change and the rest moves up. Bookmarks don't move forward.
- Describe: `jj describe -r <rev> -m …` sets the description and stays where you are. Use it for any revision other than `@`, or to retitle `@` without moving on.
- A PR title: `gh pr edit <pr> --title …`.
- Only a title: return it as text and run nothing.

Pass the message as `-m "$(cat <<'EOF'` … `EOF` `)"`: title, a blank line, then any body. The quoted heredoc stops the shell from running backticks or `$` in the text, and `-m` skips the editor, which waits on a GUI.
