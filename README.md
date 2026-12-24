# dotfiles

My Mac setup, managed by [chezmoi](https://www.chezmoi.io).

```
Brewfile        Apps and command-line tools
home/           Everything that lands in ~ (dot_zshrc becomes ~/.zshrc)
scripts/        Installers you run by hand
docs/           Details on setup, git accounts, and Tailscale
```

## Set up a new Mac

```sh
git clone https://github.com/Scarletbobcat/dotfiles ~/code/personal/dotfiles
cd ~/code/personal/dotfiles
./scripts/install.sh
chezmoi init --apply -S "$(pwd)"
exec zsh
```

Then set your git names and emails by hand, once per machine:
[docs/git-accounts.md](docs/git-accounts.md). They are not in this repo.

The installer prints the remaining logins at the end. See
[docs/setup.md](docs/setup.md) for what it installs.

## Change something

Edit the file under `home/`, then:

```sh
chezmoi diff     # preview
chezmoi apply    # copy to ~
```

If you or an app edited the live file instead, `chezmoi re-add <file>` copies the
change back here.

## Add a tool

1. Add it to the `Brewfile` and run `brew bundle`.
2. If it needs shell setup, create `home/dot_config/zsh/tools/<name>.zsh`:

   ```zsh
   command -v <name> &>/dev/null || return
   eval "$(<name> init zsh)"
   ```

3. If it has a config file, run `chezmoi add ~/.config/<name>/<file>`.

To remove a tool, delete those same pieces, then delete the live copies.
`chezmoi apply` doesn't delete files from `~`.

## How the shell loads

`.zshrc` loads `~/.config/zsh/*.zsh` in number order:

| File | Holds |
|------|-------|
| `00-path` | PATH and Homebrew |
| `10-options` | History, key bindings, editor |
| `20-completion` | Completion and shell plugins |
| `30-tools` | Loads every file in `tools/` |
| `40-aliases` | Aliases and small functions |
| `50-local` | `~/.localrc` |
| `90-prompt` | Starship |

## Good to know

- **Secrets** go in `~/.localrc`, which is not tracked. This repo is public.
- **Git accounts** switch by directory, using files outside this repo. See
  [docs/git-accounts.md](docs/git-accounts.md).
- **Themes** are plain values in `home/dot_config/ghostty/config` and
  `home/dot_config/nvim/lua/plugins/theme.lua`.
- **SSH from a phone or another laptop** is covered in
  [docs/tailscale.md](docs/tailscale.md).
