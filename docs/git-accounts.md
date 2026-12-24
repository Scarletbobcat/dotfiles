# Git identities and GitHub accounts

This repo is public, so names and emails stay out of it. Create these two files
by hand, once per machine. chezmoi doesn't manage either one.

**`~/.gitconfig`** is the work identity, used by default:

```gitconfig
[user]
	name = <work GitHub username>
	email = <work email>

[includeIf "gitdir:~/code/personal/"]
	path = ~/code/personal/.gitconfig
```

**`~/code/personal/.gitconfig`** takes over for repos in that folder:

```gitconfig
[user]
	name = <personal GitHub username>
	email = <personal email>

# Push and pull as the personal account, whichever account `gh` has active.
[credential "https://github.com"]
	helper =
	helper = "!f() { test \"$1\" = get && echo username=<personal GitHub username> && echo \"password=$(/opt/homebrew/bin/gh auth token --user <personal GitHub username>)\"; }; f"
```

Then run `gh auth login` once for each account and leave the work account active.

Commits include your email, and on a public repo anyone can read it. To hide it,
use the `noreply` address from GitHub → Settings → Emails as the personal email.

This covers `git` only. `gh` commands such as `gh pr create` always use the
active account; change it with `gh auth switch`.
