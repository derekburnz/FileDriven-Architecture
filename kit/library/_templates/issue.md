# Issue body (how a small task is written)

Everything starts as an issue, research included. Pick the kind that fits: **Task** (build or change something), **Bug** (something is broken), **Research** (a question to answer before building) or **Claim work** (work of several pull requests, or on a file many threads share). A good issue is one pull request of work for one fresh thread: one area, one change, done in a day.

Filed from a form, by a script or by hand, the body uses these headings.

Task:
```
### Goal
<what a user sees, or what the thread delivers, in one or two lines>

### Area
<one area from the route table in AGENTS.md>

### Files
<exact paths the thread changes, and the values it needs>

### Steps
1. <step>

### Done means
- [ ] <a result that can be answered yes or no, and what answers it>
- [ ] Checks green, the change merged and checked, then the issue closed

### How to check
<what someone does in the real thing to see it work, or "not visible">

### Needs a switch
<switch key, or "no">

### Owner's words
"<their words>" (<name>, <date>). For an issue a thread found itself: found by <who>, while working on #<n>.

### Read first
<exact pages and skills the thread reads, from the area's CONTEXT.md, plus each preference page the subject calls for>

### Related issues
<numbers, or none>
```

- **Bug:** `### What happened`, `### What should happen`, `### Where`, `### Area`, `### Steps`, `### Done means`, `### How to check it is fixed`, `### Files`, `### Owner's words`, `### Read first`, `### Related issues`. Its first step is the test that fails because of the bug, and its Done means says that same test passes with the fix.
- **Research:** `### Question`, `### What the answer is for`, `### Area`, `### Done means`, `### Sources to start from`. Its result is a page linked on the issue, then follow-up Task issues.
- **A repeat ask** (the owner's words say "still" or "again", or Related issues names an earlier fix of the same thing) says so, and its first step is to find why the earlier fix did not hold.

Whoever files the issue fills every field, so the task thread never decides what to read: the exact files, the area, the skills and the tools for the kind of work.

**Done means:** each line can be answered yes or no. "The page looks better" is not a line. "The list shows two whole rows on the smallest phone" is.

**Title:** a verb and the thing, in the owner's words.

**Split it** when it needs two areas, two pull requests, a spec first (file that issue and write "depends on #n" under Steps), or a file another open issue also changes.

A thread that stops before the work is done leaves one line on the issue: what is done, what is left, the branch and the pull request.
