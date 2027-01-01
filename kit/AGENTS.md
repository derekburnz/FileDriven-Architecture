# Which guide to read

This page only routes. `CLAUDE.md` holds the rules and is already loaded. Every path is from the repo root.

## Read in this order, and nothing else
1. `library/_shared/rules.md`: how a thread works, from claim to end report.
2. Your area's `CONTEXT.md`, from the table below. It names the skills, tools and files for each kind of work.
3. The owner's preference pages: the ones your area always reads, plus the ones your issue names. The table in [library/vault/README.md](library/vault/README.md#preferences) says which.
4. What the issue's `Read first` field names.

Then, when you need them:
- **Before you open a pull request,** run the checks for your area: `python3 -I library/_tools/vault.py checks <area>`. Name a second area when your change touches its files. A miss is CHANGES NEEDED.
- **Before you write a script, check or workflow,** look in `library/_shared/tools.md` and use or extend what is there.
- **To find whose folder something is,** read `library/_shared/folders.md`.
- **To find a feature's files,** read `library/_shared/code-map.md`.
- **To find a skill for a kind of work,** read `library/_shared/skills.md`.

## Route by the issue's label
| Issue label or ask | Area folder | Thread |
|---|---|---|
| `tools` (scripts, checks, CI, the library itself) | [areas/tools](library/areas/tools/CONTEXT.md) | task |
| `qa`, reviewing a pull request, test plans | [areas/review-qa](library/areas/review-qa/CONTEXT.md) | lasting |
| Coordinator: writing issues, starting threads, upkeep | [coordinator](library/coordinator/CONTEXT.md) | coordinator |

- A new area is one row here and one folder: `python3 -I tools/init.py area <name> "<kinds of work>"`.
- An issue that spans areas goes to its first pipeline step: spec, then build, then review, then check.

## Where other things are
- Work state is on the board (issues, pull requests, checks), never in a page here.
- The map of `library/` is `library/CLAUDE.md`.
