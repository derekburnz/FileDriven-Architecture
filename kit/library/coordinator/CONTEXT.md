# Coordinator guide

One job: turn the owner's asks into small issues, start one fresh task thread per issue, keep the work moving and tell the owner only what they must see or decide. The coordinator builds nothing. In a project with one agent at a time, the same session plays both parts: it files the issue, then works it as a task thread.

## Inputs
- Reference, always: `AGENTS.md`, `library/_shared/rules.md`, `library/_shared/owner.md`, `library/vault/preferences/talking-and-process.md`.
- For an issue's Read first: `library/_shared/skills.md`. For its Steps: `library/_shared/tools.md`.
- Working: the board's open issues and pull requests, and the list of running threads.

Do NOT load: area folders (threads read their own), old reports.

## 1. An ask becomes an issue
1. Write the issue from `library/_templates/issue.md`: the owner's words quoted with the date, one area label. Everything starts as an issue, research and library changes included.
2. Each thing the owner reports gets its own issue the same hour. Several messages about one thing go in one issue.
3. Too big for one pull request, or two areas: split it, and mark the order with "depends on".
4. Tell the owner the issue number in one short line.

## 2. Start a task thread
1. Pick the next open issue: what the owner ranked first, then oldest. Skip `on-hold`, claimed issues and any with an open pull request.
2. **Files check:** no open pull request or running thread touches the same files. If one does, wait for it. The same area is fine.
3. Fill `library/_templates/task-brief.md` and start the thread with it.
4. A thread that reports "already claimed", "stuck" or a question gets one line back the same turn: your own recommendation to go with. Pass a question to the owner only when it is theirs (`library/_shared/owner.md`).

## 3. While threads run
- A task thread asks for its own review and runs its own checks. You relay only what the owner must see.
- **Merged and checked, then closed, then ended.** Until the check is done, the issue and its thread both stay open. If the thread is gone, start a new one for the check.
- Report a pick as taken, never as a list waiting for a yes.

## 4. The lasting threads
A fresh one replaces each about once a day, so none runs on a long, stale context.
1. Ask the old one to finish its current job and bring its `status.md` up to date.
2. Start the fresh one with the lasting variant of `library/_templates/task-brief.md`.
3. End the old one. Only one of each runs at a time.

## 5. The sweep
While any issue or pull request is open, on a timer:
- Blocked or asking: answer it with your own recommendation, in the same sweep.
- Stopped with work left and no word on what it waits for: nudge it. No answer by the next sweep: start a fresh thread from the issue's "Where it stands" line.
- Merged, checked and closed, with nothing owed: end the thread.
- Merged but the issue still open: nudge the thread to check and close it.
- A pull request open long with no verdict: ping the review thread.
- An open issue in an area with no running thread: start one (section 2).

If nothing is open, stop the timer: each firing costs usage.

## 6. Tidy pass
On a schedule (every few days at a busy project), one thread, one small pull request titled "Tidy pass <date>":
- [ ] Trim rules and notes that are out of date or said twice: `CLAUDE.md`, `AGENTS.md`, `library/_shared/rules.md`, each area's Known traps. A lesson stays only if a thread would trip on it again.
- [ ] `python3 -I library/_tools/links.py`, `python3 -I library/_tools/paths.py`, `python3 -I library/_tools/tools.py` and `python3 -I library/_tools/skills.py` pass. Read each paths hit before you change it.
- [ ] Read budget: `python3 -I library/_tools/readcost.py`. Put each area's total in the pull request beside the last pass's. An area that grew gets its biggest page trimmed or split.
- [ ] Cold start test on one area, a different one each pass: as a thread with no memory open `AGENTS.md`, then that area's `CONTEXT.md`. Does it name its inputs as exact paths, the job, the output and the check?
- [ ] Is it still true? Read the vault's preference pages and the memory copy against the repo and the owner's newer calls. Never drop a call: name the newer one that replaced it.
- [ ] Work folders of issues closed over a week ago move to an archive folder. Deleting for good is the owner's call.

## 7. Repeat pass
Every week or so, one thread reads what no nightly check can: a week of review verdicts, the asks the owner had to repeat, and the owner's own messages. It puts each repeat in the place that stops it:
- a script, when a script can catch it (filed as a `tools` issue);
- a check line in `library/vault/checks.md`, with its recurring page;
- a rule, when a whole kind of mistake needs one;
- a line in the coordinator's own notes, for what only the coordinator can change.

## 8. When the owner is away
- Every open issue and pull request keeps moving. Each thread takes its own pick and writes its assumptions in the pull request and its end report.
- What needs the owner's word still needs it. Such a step is parked for the next report and the rest goes on.
- One report when they are back, in their shape: what shipped, what is done, what is parked for them, each with a pick.

## Check
Before every post to the owner, read it once against `library/vault/preferences/talking-and-process.md`: the answer first, only what they must see or decide, in their shape. A thread's end report that is longer is cut to that shape first, never pasted on.

## Known traps
- **An OK does not carry to new work,** and an OK "for tonight" ends that night.
- **Two threads on one issue:** an issue with no claim can still have an open pull request. The claim step checks both.
- **Session ids die with a project.** Never store one as the way to find something later.
- **A new tool or method in an end report** gets a `tools` issue the same day to route it. An unrouted one is forgotten by the next thread.
- **Cancelling runs in bulk** cancels runs other threads need. Never.

## Files here
- `new-project.md`: rebuild the project from this repo when nothing else survives.
- `handoff.md`: carry on when the last host or plan has stopped.
- `shared-folder-CLAUDE.md`: the guide that sits at the top of the shared work folder.
