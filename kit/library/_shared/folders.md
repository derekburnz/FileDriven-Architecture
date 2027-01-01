# Folders: what is where, and which area owns it

Read this before you write outside your own area's folders, or to find where a kind of file lives.

| What | Path | Owner area |
|---|---|---|
| <FILL: what the project makes: one row per kind, with its path and its area> | | |
| Rules every session loads, the router | `CLAUDE.md`, `AGENTS.md` | tools |
| Shared rules, templates, library checks | `library/_shared/`, `library/_templates/`, `library/_tools/` | tools |
| Project scripts, the gate, hooks | `tools/`, `.claude/` | tools |
| Issue forms, labels, CI | `.github/` | tools <!-- board:github --> |
| The board | `board/` | each thread writes its own issue's file; tools keeps `board/README.md` <!-- board:local --> |
| Area guides | `library/areas/<area>/` | that area |
| Preferences and recurring checks | `library/vault/` | any thread adds a line; review-qa keeps the Seen counts |
| Coordinator guide, copy of the host's memory | `library/coordinator/`, `library/memory/` | coordinator |
| Decisions | `docs/decisions/` | any thread adds a file |
| Reviews | `docs/reviews/` | review-qa |
| One-off deliverables | `work/<issue>-<name>/`: a folder at the repo root that git ignores, or the host's shared folder | the thread that made them |
| Big files such as video | not used yet: name a place outside git here | |
| Switches and their go-live lines | not used yet: name the two folders here (`library/_shared/rules.md` section 5) | |
| Credits and licences of outside material | not used yet: name the file here | |
