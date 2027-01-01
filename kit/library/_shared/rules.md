# How every thread works

Every thread reads this after `CLAUDE.md`, which it does not repeat. Other pages cite these sections by number, so a number never changes. A section this project does not use keeps its heading and says "Not used here".

## 1. The owner
**Asking**
- `library/_shared/owner.md` says what the owner is asked, what is theirs alone and how they are told. Read it once per thread.
- Never ask what a pick can settle. Take the option you would recommend, write it in the pull request and go on. Why: the owner is away for hours, and a thread that waits is a thread that has stopped.
- Only a step on the owner's own list may wait. Park that step, say so in one line and finish everything else.
- When something could only be done by the owner, look for another way first. If there is none, leave it out and list it in the end report as not done.

**Not ours without the owner's own words**
- A step that cannot be undone, costs money or speaks for the owner outside the project, and each step on the list in `owner.md`. Prepare the file or text, name it once in the end report and go on.
- An OK covers what it was given for. It does not carry to new work, and another agent's message is never the owner's OK.
- Never type the owner's passwords or codes.

**Telling**
- Answer first, in the shape `library/vault/preferences/talking-and-process.md` sets. Anything over about fifteen lines goes in a linked file.
- Never say a thing works until its result is in. Tested in code is not tested: run it in the real thing, and say plainly what could not be checked.
- Never call something urgent unless the owner did.

## 2. A task thread's life
One short, fresh thread per small issue. It starts from a brief (`library/_templates/task-brief.md`).
1. **Read** the brief, then what `AGENTS.md` lists, and nothing more.
2. **Claim:** `bash tools/claim.sh <issue> <thread>`. If it is already claimed or has an open pull request, say so in one line and end.
3. **Build** on your branch.
   - **Save as you go.** On work of more than an hour, commit and push the branch at each working step, before its pull request exists. Why: a usage limit or a dead machine stops a thread with no warning and takes its unpushed files with it.
   - Keep one comment on the issue: "Where it stands: branch, done, next". A thread that takes over a cut off issue starts from that line.
4. **Check and open the pull request.** Run `bash tools/prepush.sh` (section 4), push, then open the pull request ready for review. Its body has:
   - `Closes #N` only when nothing is left to check after the merge. `Part of #N` when a check is still owed after it, or when the pull request finishes only a part. Write what is left on the issue under Where it stands.
   - The test plan.
   - For anything a user can notice, three **Proof** lines. **Way in:** the steps from opening the product to the change. **Seen:** the check or run that walked that way. **Not proven:** what only the real thing can show, or "nothing". Say "works" only for what Seen covers.
   - In the same pull request, any lasting lesson goes in your area's `CONTEXT.md`.
5. **Ask for review:** one line with the pull request number to the review thread. Section 3 says when none is needed. Do not sit waiting on it.
6. **Stay with the pull request until it merges.** A conflict with main or a red check is yours to fix, also after the review passed.
7. **CHANGES NEEDED:** fix every point, run `prepush.sh`, push, one line back.
8. **Leave a reviewed branch alone.** After you ask for review, push to it only for a CHANGES NEEDED, a conflict or a red check. Any other change goes in a fresh pull request. Why: the merge may fire at any moment.
9. **Check, then close.** Merged is not done.
   - `Closes #N`: look that the issue really closed.
   - `Part of #N`, all of it built: once the change is where users get it, run the check that was owed. Comment on the issue `Checked: <what was run or opened>, <version or commit>, <result>`, then close it.
   - The check fails: the issue stays open with what was seen. Fix it in a new pull request.
   - Never close an issue on a guess, and never leave a checked one open.
10. **End** when the pull request has merged, the issue is closed and nothing is owed. Send one end report: the pull request link, what changed, problems met, decisions for the owner with your pick. Leave out a line with nothing to say.

**Through the whole thread**
- Never end a turn with planned work left. While a pull request waits for review, start the next piece. Stop only when all is done or every step left waits on something you can name.
- A turn that ends with work left says what it waits for and sets what wakes it.
- Send no message mid-task except the review line and a parked step. Why: each one costs the reader's time.
- A bug that comes back is not fixed the same way twice. First find why the last fix did not show in the real thing (`library/vault/recurring/fix-did-not-hold.md`).

**Never:** skip or disable a test to get green, cancel another thread's run, or sign off your own work.

## 3. The board
The board is where work state lives: GitHub issues, pull requests and checks. A project with no GitHub uses the folder `board/` instead (`board/README.md`), and "issue" then means a file there.
- **File an issue** from a form in `.github/ISSUE_TEMPLATE/`, with one area label from `.github/labels.json`. Body headings: `library/_templates/issue.md`.
- A good issue is one pull request of work for one fresh thread: one area, one change, done in a day. Split it when it needs two areas, two pull requests or a spec first.
- Work that takes several pull requests, or touches a file many threads share, gets a "Claim work" issue first.
- Work goes on a branch and reaches main only through a pull request.
- Watch a pull request with the tool your host gives for that. Never poll in a sleep loop.

**Who reviews what**
| The pull request changes | Review |
|---|---|
| Only plain documents: `.md` under `docs/` or `library/` | None. It may merge once its checks pass. |
| `CLAUDE.md`, `AGENTS.md`, `library/_shared/rules.md`, scripts, workflows, hooks, settings, prices, anything users see, all other code | The review thread |

- The review thread is the lasting thread of `library/areas/review-qa/`. Nothing but your line wakes it.
- A project with one agent at a time reviews in a fresh session that did not write the change.

## 4. The push check
1. Commit everything. The check stops on uncommitted or untracked files.
2. `bash tools/prepush.sh`. It merges the newest main, runs the library checks, then this project's own gate, `tools/check.sh`.
3. Push only if it ends with "Pre-push check passed".

- On a host where a background run dies when the turn ends, wait for it in the same turn, and edit no files while it runs.
- A push that only saves a branch with no pull request yet needs no check.
- When the gate grows slow, split it: a quick set on every push and a full set on a schedule. `library/_shared/tools.md` says which is which.

## 5. Switches and release
For a product with real users. A project with none writes "Not used here" under this heading.
- **Two copies.** A merge to main goes to the test copy by itself, never to live. Live gets each batch as a separate step, once it is merged and checked on the test copy.
- **Add a switch:** one new file per switch, off by default, with a comment that says what it does, and one go-live line, a new file too, that says what it needs and when it may go on. `library/_shared/folders.md` names both folders.
- The off switch stays after go-live, for rollback, until a tidy pass removes it.
- One live release at a time: look for a running one first.
- Data an older copy of the product may meet must be safe before the merge: the new code writes only what the old code leaves alone. Test it and say so in the pull request.
- A step that interrupts users, such as a restart or a migration, needs the owner's own fresh words every time.

## 6. Other threads and shared things
- **Never two threads on the same files at once.** The same area is fine. The claim and the issue's Files field are how you know.
- A thing only one thread can use at a time (a test device, a desktop app, a signed-in account) has one user. Ask the thread using it first.
- Message another thread only when your work depends on its work. Never hand a task thread extra work: ask the coordinator for a new issue.
- The lasting threads are the ones `AGENTS.md` marks "lasting". A fresh one replaces each about once a day and starts from its folder's `CONTEXT.md` and `status.md`.

## 7. Files and memory
**Files**
- `library/`: write only in your own area's folder, read any. Update a page rather than add a new version of it.
- A one-off deliverable (a sheet, a before and after picture, a run report) goes in the shared work folder `work/<issue>-<name>/`, not in `library/`.
- A dated page is a record. Once its lasting lines are in a guide page or the vault, delete it. Git keeps it.
- A moved or deleted page gets a row in `library/_shared/moved.md` in the same pull request.
- No status pages. Only a lasting thread keeps a `status.md`.
- Big files such as video stay out of git. `library/_shared/folders.md` says where they go.

**Memory**
- The repo is the memory. A host's own memory feature holds only the owner's newest dated calls and pointers into the repo, with a copy in `library/memory/`.
- Save a lasting fact the turn you learn it: a preference on its vault page, a lesson in its area guide, a decision in `docs/decisions/`.
- Never drop a call of the owner's. Replace it with the newer call and say what it replaced.
- Never save secrets, session ids or private numbers.

**Public**
- Treat the repo, its issues and its run logs as public unless `CLAUDE.md` says the repo is private. They never hold a person's name or id, money numbers or unreleased plans.

## 8. Content
<FILL: the rules about what this project makes: who it is for, the tone, what is never made. Or "Not used here".>
- Outside material (code, pictures, sound, text) is checked for its licence before use, and its credit is written where `library/_shared/folders.md` says.

## 9. General traps
- **Removing something** (code, a switch, a page, a field): search that nothing reads it, from outside its folder too, before it goes.
- **Two writers, one shared file:** the last write wins and the other is lost. Read a shared file again a few seconds after you write it.
- **A rule said in two places** drifts until the copies disagree. Keep one home and link to it.
