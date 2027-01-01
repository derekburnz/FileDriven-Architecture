# Folders: what is where, and which area owns it

Read this before you write outside your own area's folders, or to find where a kind of file lives.

| What | Path | Owner area |
|---|---|---|
| <FILL: what the project makes, one row per kind> | <FILL: path> | <FILL: area> |
| Rules every session loads, the router | `CLAUDE.md`, `AGENTS.md` | tools |
| Shared rules, templates, library checks | `library/_shared/`, `library/_templates/`, `library/_tools/` | tools |
| Project scripts, the gate, CI, hooks | `tools/`, `.github/`, `.claude/` | tools |
| Area guides | `library/areas/<area>/` | that area |
| Preferences and recurring checks | `library/vault/` | any thread adds a line; review-qa keeps the Seen counts |
| Coordinator guide, copy of the host's memory | `library/coordinator/`, `library/memory/` | coordinator |
| Decisions | `docs/decisions/` | any thread adds a file |
| Reviews | `docs/reviews/` | review-qa |
| One-off deliverables | `work/<issue>-<name>/` in the shared work folder, not in git | the thread that made them |
| Big files such as video | <FILL: where, outside git> | <FILL: area> |
| Switches and their go-live lines | <FILL: two folders, or "not used"> | <FILL: area> |
| Credits and licences of outside material | <FILL: file> | <FILL: area> |
