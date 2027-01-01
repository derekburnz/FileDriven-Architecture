# Tools: every script, workflow and method

Look here before you write a script, a check or a workflow, and use or extend what is there. A new one is done when it has a row here and a line in the `CONTEXT.md` of each area that should use it. `python3 -I library/_tools/tools.py` fails on a script or workflow with no row.

| Tool | Use it when | More |
|---|---|---|
| `tools/prepush.sh` | Before every push or review request. `LINKS_SKIP` at its top names folders the link check leaves alone | `library/_shared/rules.md` section 4 |
| `tools/check.sh` | Never by hand: `prepush.sh` and CI run it. It is this project's own gate | its header |
| `tools/claim.sh` | Taking, dropping or checking a claim on an issue | its header <!-- board:github --> |
| `tools/newbranch.sh` | Starting new work on your branch after its pull request merged | its header <!-- board:github --> |
| `tools/init.py` | Setup: fill the project's name, pick the board, add an area | its header |
| `tools/githooks/pre-push` | Never by hand: git runs it. It refuses a force push and, on GitHub, a push to main | its header |
| `.claude/hooks/hard-rules.sh` | Never by hand: Claude Code runs it before each shell command | its header |
| `.github/workflows/check.yml` | Never by hand: runs the push check on every pull request | the file <!-- board:github --> |
| `library/_tools/links.py` | After moving or deleting a page: links that no longer resolve | its header |
| `library/_tools/paths.py` | The tidy pass: backticked repo paths that no longer exist | its header |
| `library/_tools/readcost.py` | The tidy pass: what a fresh thread reads per area, in KB | its header |
| `library/_tools/walk.py` | After changing `AGENTS.md` or an area guide: the scripted half of the cold start test | its header |
| `library/_tools/vault.py` | Before a pull request: `checks <area>`. After changing the vault: `selftest` | its header |
| `library/_tools/tools.py` | In the push check: every script and workflow has a row here | its header |
| `library/_tools/skills.py` | In the push check: every skill a guide names exists and has a row | its header |

## Methods
Ways of doing a thing that are not scripts, one row each.

| Method | Use it when | More |
|---|---|---|
| None yet. One row per method, such as how to test on a real device. | | |
