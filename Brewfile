# macOS package list — installed via `scripts/install.sh`.
# Run `brew bundle` in this directory to install anything missing.
#
# Formulae from third-party taps need `trusted: true`: Homebrew 7+ refuses to
# load formulae from taps you have not trusted.

# Shell: prompt, plugins, smart cd
brew "starship"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"
brew "zsh-completions"
brew "fzf-tab"
brew "zoxide"
brew "fzf"

# Modern CLI tools
brew "eza"
brew "bat"            # file preview in the `ff` picker
brew "fd"             # fast `find` replacement; required by snacks.nvim projects picker
brew "mddog"          # terminal Markdown viewer; the command is `mdd`

# Terminal multiplexer
brew "tmux"

# Networking / remote access
brew "tailscale"     # headless daemon for Tailscale SSH (see scripts/setup-tailscale.sh)
brew "cloudflared"
cask "ngrok"
cask "localsend"

# Dev tooling
brew "mise"
brew "gh"
brew "git"
brew "chezmoi"        # dotfiles manager (this very repo)
brew "jq"             # required by jackknife setup.sh
brew "lazygit"
brew "lazydocker"
brew "just"
brew "gum"
brew "actionlint"
brew "git-filter-repo"
brew "mkcert"         # local HTTPS certs; run `mkcert -install` once after install
brew "vite"

# Languages and runtimes (Node and Python versions come from mise)
brew "oven-sh/bun/bun", trusted: true
brew "uv"
brew "openjdk@21"
brew "maven"
brew "php"

# Cloud, infra, and service CLIs
brew "awscli"
brew "doctl"
brew "render"
brew "hashicorp/tap/terraform", trusted: true
brew "stripe/stripe-cli/stripe", trusted: true
brew "crane"
brew "mongosh"
cask "1password-cli"

# Containers (Docker Desktop ships the docker and compose CLIs)
cask "docker-desktop"

# Media and data
brew "homebrew-ffmpeg/ffmpeg/ffmpeg", trusted: true
brew "imagemagick"
brew "handbrake"      # HandBrakeCLI
brew "gdal"
brew "humansignal/tap/label-studio", trusted: true

# UBS runtime and scanning dependencies (git and jq are listed above).
# br, bv, ntm, ubs, and am come from their official installers in install.sh.
brew "bash"           # UBS requires Bash 4+; macOS ships Bash 3.2
brew "python"         # scanner helpers
brew "ripgrep"
brew "ast-grep"       # syntax-aware JavaScript/TypeScript scans

# Editors
brew "neovim"

# Terminal emulators (trying cmux alongside Ghostty; cmux also reads ~/.config/ghostty/config)
cask "ghostty"
cask "cmux"

# Fonts
cask "font-fira-code-nerd-font"
cask "font-menlo-for-powerline"

# GUI dev apps
cask "tableplus"

# AI coding assistants and apps
cask "codex"          # CLI; Claude Code uses its native installer in install.sh
cask "claude"
cask "chatgpt"

# Everyday apps
cask "1password"
cask "google-chrome"
cask "slack"
cask "discord"
cask "granola"
cask "obsidian"
cask "spotify"
cask "rectangle"

# Hardware drivers
cask "displaylink"
cask "logi-options+"
