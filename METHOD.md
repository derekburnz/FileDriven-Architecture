# The method

File-Driven Architecture is a way to run a project with AI agents where plain files hold the rules, the routes and the lessons. No session needs to remember the last one. This page says what the parts are and why each exists. How to take it on is in [ADOPT.md](ADOPT.md). The files are in [kit/](kit/).

## The problem
An agent starts every session knowing nothing about your project. As a project grows, three things go wrong.

- **It reads too much.** Rules pile up until each session spends its budget before the work starts. Long pages are also where a rule gets missed.
- **It forgets.** The owner states the same preference five times and the same kind of bug returns, because the lesson lived in a chat that ended.
- **It collides.** Two sessions change the same file, or each believes the other one is checking.

The method answers each with files: a small routed read, a vault that turns repeats into checks, and a board with claims.

## The test everything serves
**The cold start test.** A fresh agent with no memory opens the project's root. From files alone it must find where it is, what its job is, what to read, what to write, how the work is checked and what state the work is in. When an answer needs a person or an old chat, the files are wrong, and the fix is to the files.

## The parts
| Part | File in the kit | Job |
|---|---|---|
| Rules | `CLAUDE.md` | The one page every session loads: a Never list and numbered rules, each with its why |
| Router | `AGENTS.md` | Sends each kind of work to one area folder, and says what to read in what order |
| How a thread works | `library/_shared/rules.md` | The life of one piece of work, from claim to end report |
| Area contract | `library/areas/<area>/CONTEXT.md` | One job, its inputs as exact paths, what not to load, what it owns, how it is checked, its traps |
| Vault | `library/vault/` | The owner's dated calls, the problems that keep coming back, and one checklist built from them |
| Board | GitHub issues and pull requests, or the folder `board/` where there is no GitHub | All work state. Never a page in the library |
| Templates | `library/_templates/` | The shapes new pages and issues are copied from |
| Checks | `library/_tools/`, `tools/` | Scripts that hold the structure: links, routes, contract shape, read budget, the push check |
| Coordinator guide | `library/coordinator/` | Turning asks into issues, starting threads, the sweep, the upkeep passes |

## The rules of the method, and why

**1. Files are the memory.** Rules, routes, lessons and decisions live in the repo. A host's memory feature holds only pointers and the owner's newest calls, with a copy in the repo. Why: chats end, projects get rebuilt and plans run out. Files in git survive all three.

**2. One page of rules, always loaded.** It is short, each rule is numbered and has its why, and a number never changes, so every other page can cite "rule 7" for good. Why: a rule with its reason gets applied with judgment, and a stable number means one home for each rule.

**3. A router that only routes.** The entry page holds a reading order and a table from kind of work to area folder. It ends with "and nothing else". Why: an agent told to read everything reads too much, and an entry page that also holds content is said again elsewhere and drifts.

**4. One contract per area.** Every area has one page of the same shape. A thread reads its own area's contract and no other. "Do NOT load" is part of the shape. Why: the contract is what makes a short fresh thread possible. Without it, a thread either reads the whole library or guesses.

**5. A read budget.** What a fresh thread reads before its issue is measured by a script and has a cap. Why: nobody adds forty pages in a day. The read grows one helpful line at a time until every thread pays for all of it. In the project this came from, a thread read 55 to 103 KB of rules before its work until that was measured and cut.

**6. One home per fact.** A fact is written once and linked from everywhere else. Why: two copies of a rule drift until they disagree, and then the agent follows whichever it read last.

**7. Work state lives on the board.** An issue before any work, research included. One issue, one thread, one change, one pull request. A thread claims its issue before it touches a file and keeps one "Where it stands" line on it. Why: the board is the only place every thread, the owner and the checks all look. A status page in the repo is stale the hour it is written.

**8. Short fresh threads.** One thread per small issue, ended when the issue closes. The few threads that last (review, and anything tied to one machine) are replaced about daily and start from a status file. Why: a long context drifts and costs more each turn. A fresh thread that starts from files proves the files still work.

**9. Nobody signs off their own work.** Every change goes spec, build, review, check, and the review is by a session that did not write it: a review thread, a helper given only the issue and the diff, or a fresh session. An owner may choose to be the second look for small changes. Why: the writer reads what it meant to write.

**10. Done means seen working.** The gate passes, the checks pass and the change was seen working in the real thing. A pull request says what was seen and what was not proven. Merged is not done: the issue closes after the check, not at the merge. Why: a fix tested only where it was written passes its test and still fails for the person who asked.

**11. The owner says it once.** Every call the owner makes goes on a vault page the same day: one dated line, with their exact words kept in a history page. A thread reads the pages for its area before it works, and review sends back a change that goes against a dated line. Why: an owner who has to repeat themselves stops trusting the whole setup.

**12. Repeats harden.** A mistake seen twice gets a page and a check line. A check that keeps being missed becomes a script with a failure message that names the fix. A rule that must never be broken becomes a hook that refuses the command. Why: a reader forgets and a script does not.

**13. One new file per entry.** A list many threads add to (decisions, switches, map lines) is a folder with one file per entry. Why: when every pull request appends to the same file, each merge makes the next one conflict.

**14. Risky changes ship behind a switch.** Where the work reaches people other than the owner, anything they can notice is off by default and goes live as its own step. Why: a switch flips back in a minute, and a bad release does not.

**15. The owner's time is the scarce thing.** The owner draws one line: what they are asked and what is theirs alone. Everything on the near side of that line is a pick the thread takes, writes down and reports. Reports are short and put the answer first. Why: a thread that waits for an owner who is away has stopped, and an owner sent ten questions answers none.

**16. Upkeep is scheduled, and rules get deleted.** A tidy pass trims what is stale or said twice, runs the checks and walks one area cold. A repeat pass reads a week of verdicts and repeated asks and puts each repeat where it stops. Why: plain files still go stale. A setup that only ever adds rules ends up where it started, with too much to read.

## What a piece of work looks like
1. The owner says what they want, in their own words.
2. It becomes an issue: the goal, the files, lines that say what done means, and what to read first.
3. A fresh thread claims it, reads the router, the thread rules, its area's contract and the vault pages named, and nothing else.
4. It builds on a branch, saves as it goes, runs the push check and opens a pull request with its test plan and proof lines.
5. A session that did not write it reviews it against the vault's checks and the owner's dated calls.
6. It merges. The thread checks it in the real thing, writes what it ran on the issue and closes it.
7. Any lesson went into the area's contract in the same pull request. Any new call of the owner's went into the vault.

## What it costs
- Setup takes an hour or two, and upkeep is real work every few days.
- The full kit suits a project that lasts weeks or more, or one that several sessions work on. A handful of files needs only the one page of the smallest size ([PAGE.md](PAGE.md)), and a single afternoon's task needs nothing.
- It does not make an agent right. It makes what went wrong findable, and fixable in one place.

## Where it came from
The method is what was left standing after six weeks of building and running a live game with Claude: more than 5,000 issues and pull requests, worked by short threads, many at once, for an owner who wanted to be asked almost nothing. Each rule above is there because its absence hurt.

The starting point was **ICM, the Interpretable Context Methodology**: the paper [Interpretable Context Methodology: Folder Structure as Agent Architecture](https://arxiv.org/abs/2603.16021) by Van Clief and McDermott, and the agent skill [RinDig/icm-architect](https://github.com/RinDig/icm-architect) (MIT licence). From it come the ideas of an entry page that only routes, one contract per folder, a small read by design, one home per fact and the cold start walk. No text or code from it is in this repo.

What this adds is what many agents at once need and a single agent walking a staged folder does not: the board with claims, review by another session, the vault of owner calls and recurring checks, checking after the merge, switches, and scheduled upkeep.
