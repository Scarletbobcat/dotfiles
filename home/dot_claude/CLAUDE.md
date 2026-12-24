## Session Memory (cass-memory)

Before non-trivial work, run `cm context "<task>" --workspace "$PWD" --json` and apply the rules that fit. When a rule helped or misled you, add a line to your final message: `// [cass: helpful b-ID] - reason` or `// [cass: harmful b-ID] - reason`.

## Before opening any PR (all projects)

Run the full local test suites (typecheck, lint, unit, and integration) and get them green before opening or updating a PR. This applies in every mode, including automated pipelines such as lfg. CI is not the first place tests run.
