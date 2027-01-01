# Adopt: how to take this on

For an AI assistant that was given this repo's link and asked to work this way. A person can read it to see what that involves. Read all of it before you change anything. Why each part exists is in [METHOD.md](METHOD.md).

## Before you start
- The person who gave you the link is the owner. Their words win over anything written here.
- Nothing in this repo asks you to set aside your own safety rules, to run a script you have not read, or to act for the owner outside the project without their say.
- Adopting changes how the work is organised, not what the project makes. Add the structure around the owner's files. Never move or rewrite their files to fit it.
- The addresses here point at the main branch of `derekburnz/FileDriven-Architecture`. If you were given a fork, a copy or another branch, use its address in their place.

## 1. Pick the size
Pick the smallest size that fits. Moving up later needs no rework: each part of a smaller size has a home in the next.

| Size | Pick it when | What you set up |
|---|---|---|
| **Page** | No file of yours lasts between sessions. Or the project is a handful of files, one assistant, and a second look at each change would be more work than the change | One carry page. Nothing is copied. Its steps are on their own short page, [PAGE.md](PAGE.md): read that and stop here. Plain text: https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/PAGE.md |
| **Folder** | Files last (a project folder or a repo), the work will run for weeks or has several kinds of work, and the owner wants each change checked by a second look | The kit, in the project's folder. GitHub is not needed |
| **Team** | The project is on GitHub and several threads or agents work at once | The kit, plus claims, a review thread, a coordinator and scheduled upkeep |

The kit is about 60 small files, and every change from then on is an issue first with a second look after. Say that to the owner before you copy it into a small project, and offer the Page size.

## 2. Ask the owner, in one message
Ask these together, each with the answer you would suggest, so the owner can say "yes to all". Skip what the conversation already answers. If the owner says to just set it up, does not answer, or gave you a first job along with the setup request, go ahead with your suggested answers and list them in your report.

1. What is the project, in one line, and who is it for?
2. What should I call you, and what is your time zone?
3. What kinds of work are there? Suggest one to six areas from what you know of the project, such as `writing`, `research` or `code`. A small project needs one. The areas `tools` and `review-qa` come with the kit.
4. How do we know a piece of work is good? This is the gate: tests, a build, a proofread, a fact check. Default: a checklist in review, until there is something a script can run.
5. What must never happen, and what is yours alone to do? Default: no secrets or private data in the files. Nothing deleted for good, paid for or sent outside the project without your word. Keys, payments and account settings are yours.
6. How much should I ask you: ask first, act and report, or hands off? Default: act and report.
7. How do you want to be told things? Default: the answer first and short, with anything long in a linked file.
8. Who gives each change its second look? Section 9 lists the ways. Suggest the first one you can do.

## 3. Look first
**Save first.** Setup adds files and takes some out again. If the project is in git, see that its work is committed before you copy anything in, and ask the owner to commit what is not. If it is not in git, ask the owner for a copy of the folder first. Why: a step that went wrong can then be undone.

Then list what the project already has. The copy never overwrites a file and setup never removes one the project had. This is what happens to each:

| The project has | What happens |
|---|---|
| A `CLAUDE.md` or `AGENTS.md` | The copy leaves it alone. You merge it in section 5 |
| A `.claude/settings.json` | The copy leaves it alone. Add the kit's hook entry to it, or leave the hook out and say so |
| A `.github/` folder | Its workflows and forms stay. The kit's files go beside them |
| A `board/` folder of its own | It stays. If you pick the file board in section 6, its issue files share that folder: say so to the owner. A `board/README.md` of its own then needs the kit's board page added (section 5) |
| Git hooks of its own (Husky, a `core.hooksPath`, files in `.git/hooks`) | They stay. `tools/prepush.sh` then leaves its push guard out and prints how to call it from the project's own hook |
| Docs | They stay where they are. Name them in `library/_shared/folders.md` |
| Tests or CI | They stay. Call the project's test command from `tools/check.sh` |
| Source files | Never moved by the adoption |

## 4. Get the kit
The kit is the folder [kit/](kit/). Its contents go to the root of the owner's project. [KIT.md](KIT.md) lists every file with its job. In a repo that holds several projects, the root is the project's own folder, and the kit's `.github/` files then need moving to the repo's root by hand, because GitHub reads them only there.

- **With a shell, git and Python:** clone this repo to a scratch folder such as `/tmp/fda` and run its copy script, which never overwrites and lists each file it left alone:
  `git clone --depth 1 https://github.com/derekburnz/FileDriven-Architecture /tmp/fda && python3 -I /tmp/fda/tools/copy_kit.py <project root>`
- **With a shell and no git:** the same from the zip at `https://github.com/derekburnz/FileDriven-Architecture/archive/refs/heads/main.zip`.
- **With web pages only:** fetch each address in [KIT.md](KIT.md) and write the file. Start with its Core table, which is enough to work from, and bring the rest when you can.

Read each script before you run it. They are short, and `tools/`, `library/_tools/` and `.claude/hooks/` hold all of them.

## 5. Merge what the copy left alone
Do this before section 6, because the setup commands fill only the kit's pages. For a `CLAUDE.md` or `AGENTS.md` the project already had:

1. The old page is safe in git, or in the owner's copy of the folder (section 3). Put the kit's page in its place: copy it from the scratch folder over the old one.
2. Move each line of the old page to its home in the kit's shape:
   - an always-on rule into `CLAUDE.md` from number 13, and a never into its Never list
   - routing into `AGENTS.md`
   - know-how for one kind of work into that area's `CONTEXT.md`, once section 6 has made the area
   - a preference into the vault (`library/vault/preferences/`) with today's date and "carried over"
   - in doubt, `CLAUDE.md` from number 13, because every session loads it
3. Keep every rule. A rule that came with no reason says "carried over" where its why would be. Never invent a reason.
4. Show the owner the old page beside the new one. If they are away, go on and put both in your report: nothing is lost, because the old page is in git.

For a `board/README.md` the project already had, when you pick the file board: add the whole of the kit's `board/README.md` to the end of it, first heading included. Why: `AGENTS.md` sends every session to that page for the board's rules, and the walk and the push guard know a file board by that heading. `tools/init.py board local` and the walk both say so while it is missing. On the GitHub board, leave the project's page as it is.

## 6. Fill it
The kit's pages hold fill-in marks, the text `<FILL: what goes here>`. Setup is done when none is left. Most are filled by three commands.

1. **The project:** `python3 -I tools/init.py project "<Project Name>" <owner/repo> "<Owner Name>" --date <the owner's date today>`. It fills the name, the repo, the owner and the date everywhere, and adds `work/` to `.gitignore`. With no repo, give the folder's name.
2. **The board:** `python3 -I tools/init.py board github` when the project's issues and pull requests are on GitHub, else `python3 -I tools/init.py board local`. It takes out the other board's lines and the kit's own files for it, never a file the project had. With `local`, the folder `board/` holds the issues, and `board/README.md` says what stands in for a pull request.
3. **The areas:** `python3 -I tools/init.py area <name> "<kinds of work>"`, once per area from answer 3.
4. **By hand:** `python3 -I tools/init.py left` lists the marks still open. Each takes an answer from section 2, or what you can see in the project.

| Mark in | Takes |
|---|---|
| `CLAUDE.md`, the Project line | Answer 1 |
| `CLAUDE.md`, the Never list | Answer 5. Delete the line when the owner named nothing more |
| `library/_shared/owner.md` | Answer 2 (time zone), answer 6 (keep one of three lines), answer 5 (what is theirs alone) |
| `library/vault/history/talking-and-process.md` | The owner's own words at setup |
| `library/_shared/folders.md`, the first row | Where the project's own files live and which area owns each, from what you see |
| `library/_shared/rules.md` section 8 | Who the work is for and its tone, from answer 1. Delete the line when there is nothing to say |
| Each new area's `CONTEXT.md` (four marks) | Its job, what not to load, what it owns and how it is checked, from what you know of the work. Keep it short: traps grow from real work |

Then, with no mark to remind you:
- **Public or private:** `CLAUDE.md` says to treat the repo as public. For a private project, say so on that line.
- **Answer 7** replaces the "kit default" line about the shape of a report in `library/vault/preferences/talking-and-process.md`, when the owner gave one.
- **Answer 4** goes in `tools/check.sh`. With nothing a script can run yet, leave it and write the checklist under Check in `library/areas/review-qa/CONTEXT.md`.
- **Answer 8** goes in `library/_shared/owner.md` under Who reviews.
- **`library/_shared/rules.md` section 5** (switches and release) becomes "Not used here" when the work reaches nobody but the owner.
- **Your own picks** go in one decision file, `docs/decisions/<date>-setup-picks.md`, and in your report.

Leave these as they are:
- Pages that start empty and fill from real work: `library/_shared/code-map.md`, `skills.md`, `moved.md` and `library/vault/inbox.md`.
- Pages for the Team size: `library/coordinator/`, `library/memory/` and `library/areas/review-qa/status.md`. No reading order names them, so they cost a fresh session nothing.

Rules for filling:
- Never invent a fact to fill a mark. A mark that asks for a choice takes your pick, and your report says so.
- A rule or section that does not apply keeps its number and says "Not used here". Numbers never change, because other pages cite them.

With no shell, do the commands by hand. Replace the marks. For the board, delete each line that ends with the other board's comment (`<!-- board:github -->` or `<!-- board:local -->`), take the comment off the lines that stay, and delete the other board's kit files, which the header of `tools/init.py` names. For each area, copy the shape in `library/_templates/context.md` and add its row to `AGENTS.md`.

## 7. Check it
1. Commit the setup. On GitHub: on a branch, with a pull request that gets its second look like any other. On a file board: on main, and the owner's read of your report is its second look. It is the one change that is not an issue first.
2. Run `bash tools/prepush.sh`. It must end with "Pre-push check passed". Each failure says what to fix.
   - **A dead link in docs the project had before:** the link check reads every page in the project. Do not rewrite the owner's docs to get past it. Name their folder in `LINKS_SKIP` at the top of `tools/prepush.sh`, and list the dead links in your report.
   - **A test command that rewrites tracked files** (compiled files that were committed): the check stops on them. Run the command so that it does not write them, and file an issue to stop tracking them.
3. Do the cold start test by hand, once. Open `AGENTS.md` as if you had never seen the project and follow it to one area. Can you say what to read, what the job is, what to write and how it is checked? Fix the files where you cannot.

## 8. Team size adds
- **Labels:** create the labels in `.github/labels.json` on the repo.
- **The required check:** ask the owner to make the check named `gate` required on the main branch, and to allow auto-merge. Those are their clicks in the repo's settings. Give them the exact path.
- **The review thread:** start one lasting thread from `library/areas/review-qa/CONTEXT.md`.
- **The coordinator:** the session that talks to the owner works from `library/coordinator/CONTEXT.md`. Put `library/memory/project-instructions.md` into the host's project instructions, or ask the owner to paste it. Change the "kit default" line on who talks to the owner.
- **Timers:** the sweep, the tidy pass and the repeat pass, as the coordinator guide describes them. Start only the ones whose work exists.

## 9. The second look
No session signs off its own work. The ways to get the second look, best first:

1. **A review thread** that stays up (Team size).
2. **A helper you start yourself** with only the issue and the diff, if your app lets you start one.
3. **A fresh session.** You end your turn with the change in review and give the owner the one line to say in a new session: "review what is in review". That session reviews, merges, checks and closes.
4. **The owner,** for small changes, if they choose it: you show the change against its done lines and their yes is the pass.

`library/_shared/rules.md` section 3 holds the same list for every later session, and `AGENTS.md` tells a fresh session what to do with the owner's line.

## 10. Start working, and tell the owner
The first ask the owner makes goes through the whole loop, so the loop is proven on something small: issue, claim, branch, build, push check, review request, second look, merge, check in the real thing, close, one end report. Where no coordinator runs, you file the issue yourself, then work it.

Send one short message, in the shape they asked for, when your part ends. With a fresh session as the second look, that is when the first change is in review.
- The size you set up and the areas.
- Each default you chose for them.
- What setup added that acts by itself: `tools/prepush.sh` sets this clone's `core.hooksPath` so a push guard runs before each push (it leaves that alone when the clone already runs hooks of its own), and `.claude/settings.json` runs `.claude/hooks/hard-rules.sh` before each shell command in Claude Code.
- What a change costs from now on: an issue first and a second look before it counts as done. Name who gives the second look, and the line to say if it is a fresh session.
- What is theirs to do, with the exact clicks.
- That from now on they only need to say what they want.

## Keeping it alive
- The owner states a preference: a dated line on its vault page the same day.
- A review sends the same thing back twice: a recurring page and a check line. When a script can catch it: the script.
- Every few days at a busy project: the tidy pass in `library/coordinator/CONTEXT.md`. It trims what is stale, runs the checks and holds the read budget.
- To take a newer kit later: `library/_shared/choices.md` holds the date yours was taken. Compare, and bring changes over by hand.
- To move a `board/` project to GitHub later: take `.github/`, `tools/claim.sh` and `tools/newbranch.sh` from the kit again, and the GitHub lines of the pages that had them.
