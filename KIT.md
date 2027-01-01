# The kit, file by file

Every file under [kit/](kit/): the tree a project copies to its root. How to use it is in [ADOPT.md](ADOPT.md).
Written by `tools/kit_index.py`, never by hand.

The third column is the file as plain text, for an assistant that can only fetch web pages.

## Core: enough to start

| File | Job | Plain text |
|---|---|---|
| [CLAUDE.md](kit/CLAUDE.md) | Rules for every session | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/CLAUDE.md |
| [AGENTS.md](kit/AGENTS.md) | Which guide to read | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/AGENTS.md |
| [library/CLAUDE.md](kit/library/CLAUDE.md) | The working library of this repo: what a thread reads, which tools it uses and which checks it passes | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/CLAUDE.md |
| [library/_shared/rules.md](kit/library/_shared/rules.md) | How every thread works | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/rules.md |
| [library/_shared/owner.md](kit/library/_shared/owner.md) | The lasting facts about the owner, each with its reason | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/owner.md |
| [library/_shared/folders.md](kit/library/_shared/folders.md) | Folders: what is where, and which area owns it | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/folders.md |
| [library/_templates/context.md](kit/library/_templates/context.md) | CONTEXT.md shape (the contract of one area) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_templates/context.md |
| [library/_templates/issue.md](kit/library/_templates/issue.md) | Issue body (how a small task is written) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_templates/issue.md |
| [library/areas/review-qa/CONTEXT.md](kit/library/areas/review-qa/CONTEXT.md) | Review-QA (lasting thread): review every pull request and check what merged | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/areas/review-qa/CONTEXT.md |
| [library/coordinator/CONTEXT.md](kit/library/coordinator/CONTEXT.md) | Coordinator guide | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/coordinator/CONTEXT.md |
| [library/vault/README.md](kit/library/vault/README.md) | Home of the owner's preferences and the recurring issues with their checks. Start here before work and before a review | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/README.md |
| [library/vault/checks.md](kit/library/vault/checks.md) | The one checklist built from recurring issues. Authors run their area's lines before a pull request, and review runs them on every pull request | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/checks.md |
| [library/vault/preferences/talking-and-process.md](kit/library/vault/preferences/talking-and-process.md) | How threads run and how the owner is told. Every thread reads this page | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/preferences/talking-and-process.md |
| [board/README.md](kit/board/README.md) | Board: for a project with no GitHub | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/board/README.md |
| [docs/decisions/README.md](kit/docs/decisions/README.md) | Decisions, one file each | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/docs/decisions/README.md |

## The rest

| File | Job | Plain text |
|---|---|---|
| [.claude/hooks/hard-rules.sh](kit/.claude/hooks/hard-rules.sh) | Hard rules as a hook. Claude Code runs this before every Bash command in a session that loads this repo's .claude/settings.json, and a command it refuses does not run | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.claude/hooks/hard-rules.sh |
| [.claude/settings.json](kit/.claude/settings.json) | Turns on the hard rules hook | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.claude/settings.json |
| [.claude/skills/THIRD_PARTY.md](kit/.claude/skills/THIRD_PARTY.md) | Outside skills and their licences | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.claude/skills/THIRD_PARTY.md |
| [.github/ISSUE_TEMPLATE/bug.yml](kit/.github/ISSUE_TEMPLATE/bug.yml) | Something is broken. The first step of the fix is the test that fails because of the bug, and done means that same test passes (library/_templates/issue.md) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.github/ISSUE_TEMPLATE/bug.yml |
| [.github/ISSUE_TEMPLATE/claim.yml](kit/.github/ISSUE_TEMPLATE/claim.yml) | Claim board. Open one before work that takes more than one pull request, or that touches files several threads share | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.github/ISSUE_TEMPLATE/claim.yml |
| [.github/ISSUE_TEMPLATE/research.yml](kit/.github/ISSUE_TEMPLATE/research.yml) | A question to answer before building | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.github/ISSUE_TEMPLATE/research.yml |
| [.github/ISSUE_TEMPLATE/task.yml](kit/.github/ISSUE_TEMPLATE/task.yml) | A build or a change: one small piece for one fresh thread, done in a day | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.github/ISSUE_TEMPLATE/task.yml |
| [.github/labels.json](kit/.github/labels.json) | The labels the repo's issues use | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.github/labels.json |
| [.github/workflows/check.yml](kit/.github/workflows/check.yml) | The required check. It runs what tools/prepush.sh runs, on every pull request and on main | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/.github/workflows/check.yml |
| [docs/reviews/README.md](kit/docs/reviews/README.md) | Write-ups by the review thread that are longer than a verdict comment: an audit, a repeat pass, a review of an outside tool | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/docs/reviews/README.md |
| [library/_shared/choices.md](kit/library/_shared/choices.md) | Choices in this repo | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/choices.md |
| [library/_shared/code-map.md](kit/library/_shared/code-map.md) | Code map: which files make up each feature | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/code-map.md |
| [library/_shared/ids-and-secrets.md](kit/library/_shared/ids-and-secrets.md) | Ids and secrets: names only | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/ids-and-secrets.md |
| [library/_shared/moved.md](kit/library/_shared/moved.md) | Moved and deleted pages | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/moved.md |
| [library/_shared/skills.md](kit/library/_shared/skills.md) | Skills: which to use for which work | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/skills.md |
| [library/_shared/tools.md](kit/library/_shared/tools.md) | Tools: every script, workflow and method | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_shared/tools.md |
| [library/_templates/decision.md](kit/library/_templates/decision.md) | Decision file shape | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_templates/decision.md |
| [library/_templates/preference-page.md](kit/library/_templates/preference-page.md) | Preference page shape (one subject of the owner's calls) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_templates/preference-page.md |
| [library/_templates/recurring-page.md](kit/library/_templates/recurring-page.md) | Recurring page shape (one problem that keeps coming back) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_templates/recurring-page.md |
| [library/_templates/status.md](kit/library/_templates/status.md) | A lasting thread keeps only this file current | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_templates/status.md |
| [library/_templates/task-brief.md](kit/library/_templates/task-brief.md) | Task brief (the coordinator copies this to start a task thread) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_templates/task-brief.md |
| [library/_tools/links.py](kit/library/_tools/links.py) | Find markdown links that point at nothing | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_tools/links.py |
| [library/_tools/paths.py](kit/library/_tools/paths.py) | List backticked repo paths in the guides that no longer exist | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_tools/paths.py |
| [library/_tools/readcost.py](kit/library/_tools/readcost.py) | What a fresh thread reads before it opens its issue, per area, in KB | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_tools/readcost.py |
| [library/_tools/skills.py](kit/library/_tools/skills.py) | Every skill a guide names exists and has a row in library/_shared/skills.md | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_tools/skills.py |
| [library/_tools/tools.py](kit/library/_tools/tools.py) | Every script and workflow has a row in library/_shared/tools.md | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_tools/tools.py |
| [library/_tools/vault.py](kit/library/_tools/vault.py) | Print the vault's check lines for an area, and check the vault's own shape | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_tools/vault.py |
| [library/_tools/walk.py](kit/library/_tools/walk.py) | The scripted half of the cold start test | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/_tools/walk.py |
| [library/areas/review-qa/status.md](kit/library/areas/review-qa/status.md) | Review-QA status | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/areas/review-qa/status.md |
| [library/areas/tools/CONTEXT.md](kit/library/areas/tools/CONTEXT.md) | Tools: scripts, checks, CI and the library itself | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/areas/tools/CONTEXT.md |
| [library/coordinator/handoff.md](kit/library/coordinator/handoff.md) | Carry on when the last host has stopped | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/coordinator/handoff.md |
| [library/coordinator/new-project.md](kit/library/coordinator/new-project.md) | New project from this repo | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/coordinator/new-project.md |
| [library/coordinator/shared-folder-CLAUDE.md](kit/library/coordinator/shared-folder-CLAUDE.md) | Shared work folder | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/coordinator/shared-folder-CLAUDE.md |
| [library/memory/README.md](kit/library/memory/README.md) | A word for word copy of what lives outside git on the host: the project's instructions and its memory | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/memory/README.md |
| [library/memory/project-instructions.md](kit/library/memory/project-instructions.md) | The instructions to paste into the host project's settings | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/memory/project-instructions.md |
| [library/memory/project-memory.md](kit/library/memory/project-memory.md) | What the host's memory holds, one line per topic page | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/memory/project-memory.md |
| [library/vault/history/talking-and-process.md](kit/library/vault/history/talking-and-process.md) | History: talking and process | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/history/talking-and-process.md |
| [library/vault/inbox.md](kit/library/vault/inbox.md) | What a review or the owner said that fits no page yet | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/inbox.md |
| [library/vault/recurring/fix-did-not-hold.md](kit/library/vault/recurring/fix-did-not-hold.md) | A fix merges and passes its test, but the owner does not see it in the real thing and has to ask again | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/recurring/fix-did-not-hold.md |
| [library/vault/recurring/merge-conflicts-hot-files.md](kit/library/vault/recurring/merge-conflicts-hot-files.md) | Two pull requests change the same shared file, and the second one conflicts or silently undoes the first | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/recurring/merge-conflicts-hot-files.md |
| [library/vault/recurring/private-data-leaks.md](kit/library/vault/recurring/private-data-leaks.md) | A secret, another person's name or id, or a private number lands in the repo, an issue, a pull request or a run log | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/recurring/private-data-leaks.md |
| [library/vault/recurring/stray-or-cut-files.md](kit/library/vault/recurring/stray-or-cut-files.md) | A pull request carries files that are not part of the change, or a file that was cut off while being written | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/recurring/stray-or-cut-files.md |
| [library/vault/recurring/threads-stop-early.md](kit/library/vault/recurring/threads-stop-early.md) | A thread stops with work left, or sits blocked on a question a pick could settle | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/library/vault/recurring/threads-stop-early.md |
| [tools/check.sh](kit/tools/check.sh) | This project's own gate: the checks that say the thing it makes is sound | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/tools/check.sh |
| [tools/claim.sh](kit/tools/claim.sh) | claim.sh: take an issue the way CLAUDE.md rule 2 asks, in one step | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/tools/claim.sh |
| [tools/githooks/pre-push](kit/tools/githooks/pre-push) | Push guard. Git runs this before every `git push` from this clone, once tools/prepush.sh has installed it (it sets core.hooksPath to this folder) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/tools/githooks/pre-push |
| [tools/init.py](kit/tools/init.py) | Setup helper: fill the project's name into the kit, pick the board, and add an area | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/tools/init.py |
| [tools/newbranch.sh](kit/tools/newbranch.sh) | Start new work on your thread's branch after its pull request has merged | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/tools/newbranch.sh |
| [tools/prepush.sh](kit/tools/prepush.sh) | The one check every thread runs before a push or a review request (CLAUDE.md, Commands) | https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/kit/tools/prepush.sh |

64 files. Empty folders the kit also has: `library/_shared/code-map/`, `board/done/`.
