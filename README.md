# Dotfiles

Shell, editor, and app setup for my Apple Silicon Macs. Homebrew installs packages and GNU Stow links the files in `home/` into your home directory.

## First-time setup

1. On a new Mac, run `xcode-select --install` and finish the installer. Install Homebrew using the [Homebrew installation instructions](https://brew.sh/).
2. Clone the repo and enter it.

   ```sh
   git clone https://github.com/arnauio/dotfiles-public.git ~/dotfiles
   cd ~/dotfiles
   ```

3. Choose the apps for this Mac. Run the command in **one** row. The choice persists in the ignored `.local/` directory.

   | Mac | Command in the clone | Packages |
   | --- | --- | --- |
   | Personal | `mkdir -p .local && touch .local/personal-enabled` | Shared tools plus `brew/personal.Brewfile` |
   | Work | Restore your private `work/Brewfile`, then run `mkdir -p .local && touch .local/work-enabled` | Shared tools plus the private work list |
   | Shared tools only | Skip this step | `brew/base.Brewfile` |

4. Install the selected packages, then link the dotfiles.

   ```sh
   /opt/homebrew/bin/brew bundle install --no-upgrade --file=Brewfile
   ./scripts/bootstrap.sh
   ```

   If an existing config conflicts, compare it with the file in `home/`, save the settings you want to keep, move the conflicting file aside, and rerun bootstrap.

5. Open a new terminal. From the clone, run `brew bundle check --file=Brewfile` to verify packages and `test ~/.zshrc -ef home/dot-zshrc && echo linked` to verify the shell config.

## Daily maintenance

| Task | From the clone |
| --- | --- |
| Get the latest setup | Check `git status --short`, then `git pull --ff-only` on a clean checkout. Open a new terminal after shell changes and run `dotfiles-sync`. |
| Update apps and tools | Run `dotfiles-sync`. It installs missing entries, upgrades installed packages and restows home files. It does not pull changes. |
| Remove unlisted packages | Run `dotfiles-sync --cleanup` to review and confirm Homebrew removals after syncing. |
| Add an app | Add its cask token to the appropriate Brewfile, then run `dotfiles-sync`. Spotify and Todoist are shared. Messaging apps such as WhatsApp and Telegram belong in the personal list. |
| Change a preference | Edit its file under `home/`. Stow links files individually, so app settings changes can also appear in `git diff`. |

Safari updates through macOS. The personal profile adds Claude Desktop. The shared `chatgpt` cask installs the unified ChatGPT desktop app with Codex. Both use the current Homebrew cask releases. The separate `codex` cask supplies the terminal CLI. Rex is installed by the shared list. Its login shells select a project's Node version when nvm is installed and the project has a `.nvmrc`.

## Local settings

Use `~/.zshrc.local` for machine-specific shell settings, `~/.ssh/config.local` for SSH hosts, `~/.config/git/config` for Git identity, and `~/.config/jj/conf.d/user.toml` for jj identity. SSH keys and app sign-ins are configured per Mac. For Codex preferences, copy the settings you want from [the starter config](examples/codex-config.toml) into your local config.
