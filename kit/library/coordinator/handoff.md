# Carry on when the last host has stopped

Read this when you are new here and the last plan, project or machine is out of reach: its chats, its memory and its timers are gone, and the repo and the board are all there is. This page names no version, issue or date, so it never goes stale.

## First steps, in this order
1. Read `AGENTS.md`, `library/_shared/rules.md` and `library/coordinator/CONTEXT.md`. `CLAUDE.md` loads by itself.
2. List the open issues and open pull requests. Each issue being worked has a comment that says where it stands: what is done, the branch, what is left and how to check it. Read the newest one.
3. Do the work in this order: a release that is under way, what is broken for users, open pull requests, checks that were owed, the other open issues.
4. Claims of the old plan no longer hold once it has stopped. Take an issue with `bash tools/claim.sh <issue> <who> --take-over`. While both run, leave claimed issues alone. <!-- board:github -->
4. Claims of the old plan no longer hold once it has stopped. Take an issue by writing your own name on its Claimed by line. While both run, leave claimed issues alone. <!-- board:local -->
5. An old branch with unmerged work: start your own branch from it, open a new pull request and close the old one with a link.

No pull request is signed off by the session that wrote it. With no review thread running, get the review one of the other ways `library/_shared/rules.md` section 3 lists.

## What the new host must connect
| What | Who | Needed for |
|---|---|---|
| Write access to this repo and its board | the owner | everything |
| The instructions in `library/memory/project-instructions.md` | the owner pastes them | the coordinator |

Each other connection the project needs gets a row here, by name only. Secrets belong to the repo's host, not to an agent plan: `library/_shared/ids-and-secrets.md` names them.

## Where things stand
Everything left is in the open issues and pull requests.

| To know | Look at |
|---|---|
| What waits for a review | the open pull requests, and the claims on open issues |
| What was decided last | the newest files in `docs/decisions/` |
| What the review thread was doing | `library/areas/review-qa/status.md` |
