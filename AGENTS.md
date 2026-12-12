# Working on the public dotfiles

Use the [README](README.md) for first-time installation, profile selection, and routine package updates.

- Edit the source under `home/`. GNU Stow translates `dot-` to a leading dot. Check `git status --short` before editing or committing because apps can write through installed symlinks.
- Put packages for both Macs in `brew/base.Brewfile`, personal apps in `brew/personal.Brewfile`, and work-only packages in the local `work/Brewfile`. Preserve the shared-only default and the error when both profiles are selected.
- Keep credentials, private work settings, live Codex config, and machine profile markers outside public commits. Review `git diff --cached` before pushing.
- Verify package changes with `brew bundle list --file=Brewfile` for each affected profile. Use a temporary checkout for other profiles so the current Mac keeps its selection.
- Check shell edits with `zsh -n home/dot-zshrc` or `bash -n scripts/bootstrap.sh` as applicable. Test linking against a temporary home after installing Stow. Run bootstrap twice to check that it can be repeated.
- Run package cleanup only when requested. Keep `dotfiles-sync` as the everyday command and require interactive confirmation for `--cleanup`.
