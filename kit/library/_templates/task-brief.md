# Task brief (the coordinator copies this to start a task thread)

Fill every `<...>`. Keep it under 20 lines: the thread reads the rest from the library.

```
You are a task thread for <project>. Your one job: issue <owner/repo>#<N>, "<title>".
Area: <area>. Model: <model and effort from CLAUDE.md rule 12>.

Start: read AGENTS.md, library/_shared/rules.md and library/areas/<area>/CONTEXT.md,
then only the skills and pages that CONTEXT.md names for this kind of work. CLAUDE.md loads by itself.

Done when: <one or two lines, from the issue>.
Files or values: <paths, switch name, numbers>.
Out of scope: <what not to touch, and other open work in nearby files>.
Depends on: <issue or pull request, or "nothing">.

Claim it first (library/_shared/rules.md section 3). Go with your own recommendation where a pick can settle it.
Finish: tools/prepush.sh passes, the pull request is open and ready for review with "Closes #<N>",
or "Part of #<N>" when a check is owed after the merge. Ask for review the way rules.md section 3 says.
Stay with it until it merges, run the owed check, close the issue, then send one end report and end.
```

## Lasting thread variant (a daily fresh start)

```
You are the <review | ...> thread for <project>, replacing yesterday's. Model: <model>.
Read AGENTS.md, library/_shared/rules.md, library/areas/<area>/CONTEXT.md and the status.md beside it,
then the skills CONTEXT.md names. Pick up from status.md.
Keep status.md current before you are replaced. Out of work: go idle, never blocked.
```
