# <FILL: project name>: rules for every session

Loaded in every session in this repo. Read `AGENTS.md` next: it says which area guide to open. How a thread works is in `library/_shared/rules.md`.

- Project: <FILL: one line, what this is and who it is for>.
- This repo, `<FILL: owner/repo>`, is the source of truth. Treat it as public. A private project says so on this line.
- Use judgment where a case is not covered. Other pages cite these rules by number, so a number never changes.

## Never
- Put a secret, another person's private data or a private number in the repo, an issue, a log or chat (rule 9).
- Force-push, push to main, use `--no-verify`, or reset a branch whose pull request is open. Why: a merge that fires by itself could take the wrong change. `tools/githooks/pre-push` refuses a force push and a push to main unless the command carries `OWNER_GO_AHEAD="<the owner's words>"`. <!-- board:github -->
- Force-push, use `--no-verify`, put work on main, or change a branch that is in review. Main takes only board files and the reviewer's merge (`board/README.md`). Why: the reviewer would pass one thing and merge another. `tools/githooks/pre-push` refuses a force push unless the command carries `OWNER_GO_AHEAD="<the owner's words>"`. <!-- board:local -->
- Do a step that needs the owner's word without their words for that step (rule 11).
- <FILL: each other thing that must never happen here, with its why. Delete this line when there is none.>

## Rules
1. **Files are the memory.** Rules, routes, lessons and decisions live in this repo. Work state lives on the board (rule 2). Nothing lives only in a chat. Why: the next session starts knowing nothing.
2. **Issue first.** Every request, research included, is an issue on the board before work starts. Claim it before you touch a file (`library/_shared/rules.md` section 3 says how). Why: two threads must not build the same thing.
3. **Small steps.** One issue, one thread, one change, one pull request with a test plan. Why: easy to review and to roll back.
4. **Pipeline.** Each change goes spec, build, review, check. No one signs off their own work.
5. **Done** means three things: the gate passes (`bash tools/prepush.sh`), you went through the vault checks for your area line by line, and the change was seen working in the real thing. Merged is not done: check, then close (`library/_shared/rules.md` section 2, step 9).
6. **Whose files.** Write only in your own area's folders (`library/_shared/folders.md`). For a change elsewhere, open an issue for that area. A small fix to a shared page your issue tripped on may ride along when the pull request names it. Why: two agents in one file is the main source of merge conflicts.
7. **One new file per entry.** A list that many threads add to (decisions, switches, code map lines) is a folder with one file per entry, never one file everyone appends to. Why: two pull requests that append to one file conflict.
8. **Decisions.** Each is a new file `docs/decisions/<date>-<issue>-<key>.md` with its date and reason (`docs/decisions/README.md`). Never rewrite an old one.
9. **Secrets** stay in environment variables or the host's secret store, never in the repo, chat or memory. Names only: `library/_shared/ids-and-secrets.md`.
10. **Switches.** Where the work reaches people other than the owner, a change they can notice ships behind a switch that is off by default (`library/_shared/rules.md` section 5). Why: a bad change flips back in a minute.
11. **The owner.** How much <FILL: owner name> is asked, what needs their word and what is theirs alone is in `library/_shared/owner.md`. For everything else take the option you would recommend, write it down and go on.
12. **Models.** Not set: threads run on what the owner's app gives them. A project that sets models and effort writes them here.

This project's own rules start at 13. Number them on and never renumber.

## Commands
- Before every push or review request: `bash tools/prepush.sh`. Go on only after "Pre-push check passed".
- The vault checks for your area: `python3 -I library/_tools/vault.py checks <area>` prints them. Going through them is yours.
- To start new work on your branch after its pull request merged: `bash tools/newbranch.sh`. <!-- board:github -->

## Naming
- Area names and labels: lower case with hyphens.
- A branch: `<issue>-<short-name>`, unless the host names branches itself.
- A decision: `docs/decisions/<date>-<issue>-<key>.md`.
- The project's own naming rules go below these.

## Known traps
Each area guide has more. Keep at most ten here: a trap stays only while a thread would trip on it again.
- **A fix that passes its test and still fails for real:** it was tested only where it was written. `library/vault/recurring/fix-did-not-hold.md`.
- **A green pull request that does not merge:** its newest run was cancelled, or a required check never reported. Run the check again first. <!-- board:github -->
