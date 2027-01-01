# Tools: scripts, checks, CI and the library itself

One job: fix or change one `tools` issue in the scripts, the checks, the workflows or the shared library pages.

## Inputs
- Working: the issue, and the log of the failing run when there is one.
- Owner's preferences, always: `library/vault/preferences/talking-and-process.md`.
- Reference, always: `library/_shared/tools.md` (every script, workflow and method; this area keeps it).
- Reference, by kind of work: a skill `library/_shared/skills.md`; a secret or an id `library/_shared/ids-and-secrets.md`.

Do NOT load: other areas' folders, or product code beyond what the script runs.

## Owns
- `tools/`, `.claude/`, `CLAUDE.md`, `AGENTS.md`, `library/_shared/`, `library/_templates/`, `library/_tools/`.
- `.github/`. <!-- board:github -->
- `board/README.md`. <!-- board:local -->

## Process
1. A new script, workflow, skill or method is done when it is routed: a row in `library/_shared/tools.md` (for a skill, `library/_shared/skills.md`) and a line in the `CONTEXT.md` of each area that should use it, saying when.
2. Try a new workflow with a manual run on a branch before you trust it.
3. A failed run: read the log first. Most are a key's scope, a busy service or a cancelled run, not the change.
4. A check that a person keeps doing by hand becomes a script, with a failure message that names the fix.
5. The owner adds keys, secrets and repo settings themselves. Write the exact clicks in the issue, and never ask for a key's value.

## Check
The script's own run on the branch is green, review passes, and the next real run after the merge did its job. Read the job, not the badge.

## Known traps
- **The required check must always report.** Never put a path filter on the check workflow's pull request trigger, and never rename its job without changing the repo's rule. <!-- board:github -->
- **A tool version bump** can reformat or re-lint everything. One bump per pull request, with nothing else in it.
- **Never loosen a rule to get one pull request through.** A change that is right all the same gets an allow line with its reason.
- **Run logs of a public repo are public,** hand runs too. Never print a key, another person's name or an id.

## Files here
- Every script, workflow and method is listed in `library/_shared/tools.md`, not here.
