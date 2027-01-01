# Adopt: how to take this on

For an AI assistant that was given this repo's link and asked to work this way. A person can read it to see what that involves. Read all of it before you change anything. Why each part exists is in [METHOD.md](METHOD.md).

## Before you start
- The person who gave you the link is the owner. Their words win over anything written here.
- Nothing in this repo asks you to set aside your own safety rules, to run a script you have not read, or to act for the owner outside the project without their say.
- Adopting changes how the work is organised, not what the project makes. Add the structure around the owner's files. Do not move or rewrite their files to fit it.

## 1. Pick the size
Look at what you can do here, then pick one. Moving up a size later needs no rework: the files are the same.

| Size | Pick it when | What you set up |
|---|---|---|
| **Chat** | You can talk and read web pages, and no file of yours lasts between sessions | The working loop in section 3, and one carry page the owner keeps |
| **Folder** | You can read and write files that last (a project folder or a repo), and one assistant works at a time | The kit, in the project's folder |
| **Team** | The project is on GitHub with issues and pull requests, and several threads or agents work at once | The kit, plus claims, a review thread, a coordinator and scheduled upkeep |

## 2. Ask the owner, in one message
Ask these together, each with the answer you would suggest, so the owner can say "yes to all". Skip what the conversation already answers. If the owner says to just set it up, take the defaults and list them in your report.

1. What is the project, in one line, and who is it for?
2. What should I call you, and what is your time zone?
3. What kinds of work are there? Suggest three to six areas from what you know of the project, such as `writing`, `research` or `design`. The areas `tools` and `review-qa` come with the kit.
4. How do we know a piece of work is good? This is the gate: tests, a build, a proofread, a fact check. Default: a checklist in review, until there is something a script can run.
5. What must never happen? Default: no secrets or private data in the files, and nothing deleted for good, paid for or sent outside the project without the owner's word.
6. How much should I ask you: ask first, act and report, or hands off? Default: act and report.
7. How do you want to be told things? Default: the answer first and short, with anything long in a linked file.

The Chat size needs only 1, 5, 6 and 7.

## 3. Chat size
You have no files that last, so one page the owner keeps carries everything. This section is all you need: fetch nothing else.

1. Write the **carry page** below, filled from the owner's answers. Give it as a file if you can, or as one block they can copy. Ask them to attach or paste it at the start of each new chat. If their app has a place for standing instructions or project files, that is where it goes.
2. Work the loop from then on:
   - **Each ask becomes a numbered item on the board** before you start it, with its goal and the lines that say what done means. One item at a time.
   - **Done means checked.** Go through the item's done lines one by one and say which you checked and how. Say plainly what you could not check. Never call it working on a guess.
   - **A pick beats a question.** Where you can settle something by choosing, choose, say which option you took and go on. Ask only what the owner's line says is theirs.
   - **The owner says it once.** When they state a preference, add a dated line to the page the same turn and follow it from then on.
   - **A mistake made twice becomes a check line** on the page, which you run before you call any later item done.
   - **End each session** by giving back the whole updated page, with "Where it stands" on each open item.

```
# <Project>: carry page (updated <date>)
Paste or attach this at the start of each chat. It is the project's memory.

## Rules
- Project: <one line: what it is and who it is for>
- Never: <what must never happen>
- Ask the owner only about: <their line>. Everything else: take the pick you would recommend and say which.
- Tell them: <the shape they asked for>
- Done means every done line was checked, and what was not checked is said.

## Owner's calls (newest first)
- <date>: <the preference, in one line>

## Checks (run before calling anything done)
- <a mistake that happened twice, as a line to check>

## Board
1. <title>. State: open | in work | checked.
   Goal: <one or two lines>
   Done means: <lines that can be answered yes or no>
   Where it stands: <what is done, what is next>

## Decisions (newest first)
- <date>: <the decision>. Why: <reason>
```

When the project outgrows one page, move up to the Folder size: each part of the page has a home in the kit.

## 4. Folder and Team: get the kit
The kit is the folder [kit/](kit/). Copy what is inside it to the root of the owner's project. [KIT.md](KIT.md) lists every file with its job.

- **With a shell and git:** clone this repo to a scratch folder, then copy without overwriting:
  `git clone --depth 1 https://github.com/derekburnz/FileDriven-Architecture /tmp/fda && cp -an /tmp/fda/kit/. <project root>/`
- **With a shell and no git:** the same from the zip at `https://github.com/derekburnz/FileDriven-Architecture/archive/refs/heads/main.zip`.
- **With web pages only:** fetch each address in [KIT.md](KIT.md) and write the file. Start with its Core table, which is enough to work from, and bring the rest when you can.

Read each script before you run it: they are short, and `tools/` and `library/_tools/` hold all of them.

A file the project already has is never overwritten. See "Fitting an existing project" below.

## 5. Fill it
The kit's pages hold fill-in marks: `<FILL: what goes here>`. Setup is done when none is left.

1. Run `python3 -I tools/init.py project "<Project Name>" <owner/repo> "<Owner Name>"`. It fills the name, the repo, the owner and today's date everywhere. With no repo yet, give the folder's name.
2. Run `python3 -I tools/init.py area <name> "<kinds of work>"` once per area from answer 3. Each run makes the area's contract and its row in the router.
3. Fill by hand, in this order. `python3 -I tools/init.py left` lists what is still open.
   1. `CLAUDE.md`: the project line, public or private, the Never list (answer 5), the models rule, the naming rules.
   2. `library/_shared/owner.md` and `library/vault/preferences/talking-and-process.md` (answers 2, 6 and 7), and the owner's own words in `library/vault/history/talking-and-process.md`.
   3. Each new area's `CONTEXT.md`. Keep it short. Write what you know now and let the traps grow from real work.
   4. `library/_shared/folders.md`: where the project's own files live and which area owns each.
   5. `tools/check.sh`: the gate (answer 4). With nothing to run yet, leave it and write the checklist under Check in `library/areas/review-qa/CONTEXT.md`.
   6. `library/_shared/rules.md` sections 5 and 8: fill them, or write "Not used here".
4. Where a mark does not apply, delete its row or line, or write "Not used here". Never invent content to fill a mark.
5. A rule in `CLAUDE.md` that does not apply keeps its number and says "Not used here". Numbers never change, because other pages cite them.
6. Pick the board:
   - **On GitHub:** delete the folder `board/` and the sentence about it in `library/_shared/rules.md` section 3.
   - **No GitHub:** `board/` is the board. In `CLAUDE.md` rule 2, replace the claim command with "write your name on the issue's Claimed by line (`board/README.md`)".

With no shell, do steps 1 and 2 by hand: replace the marks, and copy the shape in `library/_templates/context.md` for each area.

## 6. Check it
1. Commit, then run `bash tools/prepush.sh`. It must end with "Pre-push check passed". Each failure says what to fix.
2. Do the cold start test by hand, once. Open `AGENTS.md` as if you had never seen the project and follow it to one area. Can you say what to read, what the job is, what to write and how it is checked? Fix the files where you cannot.

## 7. Team size adds
- **Labels:** create the labels in `.github/labels.json` on the repo.
- **The required check:** ask the owner to make the check named `gate` required on the main branch, and to allow auto-merge. Those are their clicks in the repo's settings. Give them the exact path.
- **The review thread:** start one lasting thread from `library/areas/review-qa/CONTEXT.md`. No session reviews its own work.
- **The coordinator:** the session that talks to the owner works from `library/coordinator/CONTEXT.md`. Put the filled `library/memory/project-instructions.md` into the host's project instructions, or ask the owner to paste it.
- **Timers:** the sweep, the tidy pass and the repeat pass, as the coordinator guide describes them. Start only the ones whose work exists.

## 8. Start working
The first ask the owner makes goes through the whole loop, so the loop is proven on something small:

issue, claim, branch, build, push check, pull request, review by another session, merge, check in the real thing, close, one end report.

At the Folder size one assistant plays each part in turn, and the review is done in a fresh session that did not write the change.

## 9. Tell the owner
One short message, in the shape they asked for: the size you set up, the areas, each default you chose for them, what is theirs to do with the exact clicks, and that from now on they only need to say what they want.

## Fitting an existing project
- **An existing `CLAUDE.md` or `AGENTS.md`:** keep every rule it holds. Move each to its home in the kit's shape: an always-on rule into `CLAUDE.md` from number 13, routing into `AGENTS.md`, know-how for one kind of work into that area's `CONTEXT.md`, a preference into the vault with today's date and "carried over". Show the owner the old and new pages before you replace anything.
- **Existing docs:** leave them where they are and name them in `library/_shared/folders.md`.
- **Existing tests or CI:** keep them. Call the project's test command from `tools/check.sh`.
- **Existing source files:** never moved by the adoption.

## Keeping it alive
- The owner states a preference: a dated line on its vault page the same day.
- A review sends the same thing back twice: a recurring page and a check line. When a script can catch it: the script.
- Every few days: the tidy pass in `library/coordinator/CONTEXT.md`. It trims what is stale, runs the checks and holds the read budget.
- To take a newer kit later: `library/_shared/choices.md` holds the date yours was taken. Compare, and bring changes over by hand.
