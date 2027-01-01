# Skills: which to use for which work

A skill is a folder of know-how a thread loads by name: `.claude/skills/<name>/SKILL.md`. An area's `CONTEXT.md` names the skills for its kinds of work, and an issue's Read first names the ones for that issue. This page is the list they pick from. `python3 -I library/_tools/skills.py` checks it.

| Skill | Use it for | From |
|---|---|---|

The From column is `ours`, `outside` (with its licence in `.claude/skills/THIRD_PARTY.md`) or `host` (the host provides it, so it has no folder here).

- No skill fits: finish with what we have and name the gap in your end report. A `tools` issue reads and routes a found skill before any thread uses it.
- An outside skill is read in full at a pinned commit and copied by hand, never with an installer. Leave out anything that installs, calls out, needs a key or waits on a person.
- A skill few tasks need is listed by name only, so its description does not load in every session.
