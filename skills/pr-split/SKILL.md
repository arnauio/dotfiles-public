---
name: pr-split
description: Restructure a big jj change or a messy stack into a clean, easy-to-review stack for stacked PRs (split, reorder, merge, move or rebuild changes), ending on the exact same tree. Invoke explicitly with /pr-split.
disable-model-invocation: true
---

Reshape the work into a stack where each change does one thing, reads well on its own and can be its own PR. Splitting a big change is the common case, but moving, merging, reordering or simplifying changes to make review easier is just as fair. Use whatever is simplest, including rebuilding changes by hand with `jj new` and writing the code. The one rule: the top of the new stack has exactly the original tree.

1. Plan before cutting. Propose the stack, bottom first: a title per change following `../pr-title/rules.md` (relative to this skill's directory, length counted), one sentence each, plus what goes where. Put mechanical changes, refactors and schema first, behaviour after. Each change should build on its own. Wait for an OK.
2. Record the original top commit id (`jj log -r <rev> -T commit_id --no-graph`) and the operation id (`jj op log -n 1`). `jj op restore <id>` backs everything out.
3. Build it. `ui.editor` waits on a GUI, so always pass `-m` and never use `-i`, `diffedit` or `arrange`.
   - Rebuild by hand: `jj new -B <rev> -m "<title>"`, write that change's version of the files, repeat bottom-up, then `jj restore --from <original commit id> --into <top>`. The top is the original tree again and any temporary conflict clears. Works for anything, including parts of files.
   - Whole files: `jj split -r <rev> -m "<title>" <filesets>` moves the named files into a new parent change, which takes the original change id; the rest keeps the original description and bookmark. `-B`/`-A`/`-o` place it elsewhere, `--parallel` makes siblings.
   - Move and reorder: `jj squash --from <a> --into <b> [paths]`, `jj rebase -r <x> -B <y>`, `jj absorb` to fold fixups into the change that last touched those lines, `jj parallelize` for independent changes.
4. Verify: `jj diff --git --from <original commit id> --to <top>` is empty, `jj log -r 'conflicts()'` shows nothing, and each change type-checks on its own when feasible. Read diffs with `--git`; the default formatter is difftastic.
5. Leave `@` on top of the stack. Don't push or create bookmarks; publishing is `jj-work`'s job.
