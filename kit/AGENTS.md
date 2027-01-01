# Which guide to read

This page only routes. `CLAUDE.md` holds the rules and is already loaded. Every path is from the repo root.

## Read in this order, and nothing else
1. `library/_shared/rules.md`: how a thread works, from claim to end report. Then `library/_shared/owner.md`: how much the owner is asked and who reviews. <!-- board:github -->
1. `library/_shared/rules.md`: how a thread works, from claim to end report. Then `library/_shared/owner.md`: how much the owner is asked and who reviews. Then `board/README.md`: how this project's board works. <!-- board:local -->
2. Your area's `CONTEXT.md`, from the table below. It names the skills, tools and files for each kind of work.
3. The owner's preference pages: the ones your area always reads, plus the ones your issue names. The table in [library/vault/README.md](library/vault/README.md#preferences) says which.
4. What the issue's `Read first` field names.

Then, when you need them:
- **Before you open a pull request,** run the checks for your area: `python3 -I library/_tools/vault.py checks <area>`. Name a second area when your change touches its files. A miss is CHANGES NEEDED.
- **Before you write a script, check or workflow,** look in `library/_shared/tools.md` and use or extend what is there.
- **To find whose folder something is,** read `library/_shared/folders.md`.
- **To find a feature's files,** read `library/_shared/code-map.md`.
- **To find a skill for a kind of work,** read `library/_shared/skills.md`.

## Route by the issue's area
The area is the issue's label on GitHub, and its Area line on a file board.

| Area or ask | Area folder | Thread |
|---|---|---|
| `tools` (scripts, checks, CI, the library itself) | [areas/tools](library/areas/tools/CONTEXT.md) | task |
| `qa`, reviewing a pull request, test plans | [areas/review-qa](library/areas/review-qa/CONTEXT.md) | lasting, or one fresh session per review |
| Coordinator: writing issues, starting threads, upkeep | [coordinator](library/coordinator/CONTEXT.md) | coordinator |

- A new area is one row here and one folder: `python3 -I tools/init.py area <name> "<kinds of work>"`.
- An issue that spans areas goes to its first pipeline step: spec, then build, then review, then check.

## When the owner starts you with a line, not an issue
| The owner says | Do |
|---|---|
| "review what is in review" | Take each issue in review that you did not write through [areas/review-qa](library/areas/review-qa/CONTEXT.md) |
| "work the board", or names an issue | Claim it, or the oldest open issue that is not on hold, and route by its area |
| Anything new | File it as an issue first (`CLAUDE.md` rule 2), then route by its area |

## Where other things are
- Work state is on the board (issues, pull requests, checks), never in a page here.
- The map of `library/` is `library/CLAUDE.md`.
