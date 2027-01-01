# <FILL: project name> library

The working library of this repo: what a thread reads, which tools it uses and which checks it passes. Threads start at [AGENTS.md](../AGENTS.md) in the repo root, which routes each issue to one area folder here. This page is only the map.

**This folder's top level holds this page and folders, nothing else.** A new page goes in the folder for its subject.

| Folder | Holds |
|---|---|
| `_shared/` | what every thread may need: `rules.md` (how a thread works), `folders.md` (what is where and which area owns it), `tools.md`, `skills.md`, `owner.md`, `choices.md` (set up this way on purpose), `moved.md` (where a moved page went), `ids-and-secrets.md` (names only), `code-map.md` |
| `vault/` | the owner's preferences and the recurring issues with their checks ([home](vault/README.md)) |
| `areas/<area>/` | `CONTEXT.md` (the contract for that kind of work), `traps/` by kind of work, `past-work/` for dated one-offs a page still links |
| `coordinator/` | the coordinator guide, new project setup, the handoff page |
| `_templates/` | the shapes new pages are copied from |
| `_tools/` | the library checks |
| `memory/` | a copy of the host's memory and instructions |

## Keeping it clean
- Never secrets, another person's name or id, or private numbers.
- A one-off deliverable goes in the work folder (`library/_shared/folders.md`), not here. It comes here only when a guide page links it.
- A dated page is a record: once its lasting lines are in a guide page or the vault, delete it. Git keeps every deleted file.
- A moved or deleted page gets a row in [moved.md](_shared/moved.md) in the same pull request.
