# What the installer does

`scripts/install.sh` is safe to re-run. It:

1. Sets macOS keyboard preferences.
2. Installs Homebrew if it is missing, then everything in the `Brewfile`.
3. Installs Node through mise, plus global npm tools.
4. Installs Claude Code, `br`, `bv`, `ntm`, `ubs`, `am`, and the Basecamp CLI
   from their official installers into `~/.local/bin`.
5. Checks that each tool is on PATH and warns about duplicate copies.
6. Adds the posthog, granola, and betterstack MCP servers to Claude Code.

It does not touch config files; `chezmoi apply` does that.

## Tools from official installers

| Command | Tool |
|---------|------|
| `br` | Beads issue tracker |
| `bv` | Beads Viewer (pinned commit, per its README) |
| `ntm` | Named Tmux Manager |
| `am` | MCP Agent Mail CLI |
| `ubs` | Ultimate Bug Scanner |
| `claude` | Claude Code |
| `basecamp` | Basecamp CLI |

## Global npm tools

Install these with `mise use -g npm:<package>`, not `npm install -g`. npm ties a
tool to one Node version, so it disappears in repos that pin a different one.

## Postmark MCP server

Postmark is added only when its token is in the environment, so the token never
lives in this repo:

```sh
POSTMARK_SERVER_TOKEN="$(op read 'op://<vault>/<item>/credential')" \
DEFAULT_SENDER_EMAIL="you@example.com" \
    ./scripts/install.sh
```
