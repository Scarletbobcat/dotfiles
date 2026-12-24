# Git identities and GitHub accounts

The directory decides both the commit identity and the GitHub account:

| Path | Commits as | Pushes as |
|------|------------|-----------|
| `~/code/personal/` | Scarletbobcat | Scarletbobcat |
| Everywhere else | tienhoang-k2vp (work) | The account `gh` has active, normally work |

- `home/dot_config/git/config` holds the work identity and an `includeIf` for
  `~/code/personal/`.
- `home/dot_config/git/config-personal` holds the personal identity and a
  credential helper that asks `gh` for the Scarletbobcat token.

Both accounts must be logged in. Run `gh auth login` once for each, and leave
the work account active.

This covers `git` only. `gh` commands such as `gh pr create` always use the
active account; change it with `gh auth switch`.
