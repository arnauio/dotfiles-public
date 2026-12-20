# Working on the public dotfiles

Use the [README](README.md) for first-time installation, profile selection, and routine package updates.

- Edit the source under `home/`. GNU Stow translates `dot-` to a leading dot. Check `git status --short` before editing or committing because apps can write through installed symlinks.
- Put packages for both Macs in `brew/base.Brewfile`, personal apps in `brew/personal.Brewfile`, and work-only packages in the local `work/Brewfile`. Preserve the shared-only default and the error when both profiles are selected.
- Keep credentials, private work settings, live Codex config, and machine profile markers outside public commits. Review `git diff --cached` before pushing.
- Verify package changes with `brew bundle list --file=Brewfile` for each affected profile. Use a temporary checkout for other profiles so the current Mac keeps its selection.
- Keep `scripts/sync.sh` as the only setup script: it handles a new Mac and every later sync, and `dotfiles-sync` calls it. It must run under macOS's `/bin/bash` 3.2, since the first run comes before Homebrew.
- Check shell edits with `zsh -n home/dot-zshrc` or `/bin/bash -n scripts/sync.sh` as applicable. Test linking against a temporary home after installing Stow. Run the sync twice to check that it can be repeated.
- Run package cleanup only when requested. Keep `dotfiles-sync` as the everyday command and require interactive confirmation for `--cleanup`.

## Shared skills

Keep ordinary files in `skills/<name>/` so a public clone works on its own.
When a shared skill changes, compare it with the private checkout if available
and copy reviewed changes both ways, including references and license notices.
Check renames and removals. Never import a private tree wholesale, private
examples, credentials, work instructions or synced caches. Review the staged
diff before publishing. Report any copies still out of date.

Test sync twice in a temporary home. Verify each SKILL.md resolves through
both agent directories and unrelated skills and Codex’s .system survive.
