# Dotfiles

My Apple Silicon Mac setup for zsh, Git, jj, Neovim, Zed, and Homebrew.

With Xcode Command Line Tools and Homebrew installed, run:

```sh
git clone https://github.com/arnauio/dotfiles-public.git ~/dotfiles
cd ~/dotfiles
# On your personal Mac, enable personal apps first:
# mkdir -p .local && touch .local/personal-enabled
/opt/homebrew/bin/brew bundle install --no-upgrade --file=Brewfile
./scripts/bootstrap.sh
```

Open a new terminal to load the shell settings. Stow links each file into your home directory. If it reports a conflict, review the existing file before moving it aside and rerunning bootstrap.

Put machine-specific shell settings in ~/.zshrc.local and SSH hosts in ~/.ssh/config.local. Set your Git identity in ~/.config/git/config and your jj identity in ~/.config/jj/conf.d/user.toml. The optional Codex starter settings are in examples/codex-config.toml.

Run `brew-sync` to install and upgrade packages. Use `brew-sync --cleanup` to also remove unlisted packages. To include private packages, put them in work/Brewfile and create .local/work-enabled in this checkout.

Rex login shells select a project's Node version when nvm is installed and the project has a .nvmrc.
