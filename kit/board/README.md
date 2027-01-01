# Board: for a project with no GitHub

The board of a project that has no issues and pull requests to use. It keeps the same rule with plain files: work state lives on the board and never in a library page. A project on GitHub drops this folder (`python3 -I tools/init.py board github`).

## An issue
- **One file per issue:** `board/<number>-<short-name>.md`, numbered on from the highest number in `board/` and `board/done/`.
- **It starts with these lines.** The body then uses the headings of `library/_templates/issue.md`.

```
# <number>: <title>
Kind: task | bug | research
Area: <one area from AGENTS.md>
State: open | claimed | in review | checked
Claimed by: <thread or session name, or nobody>
Where it stands: <branch, done, next>
```

- **Board files change on main, each change in its own commit:** filing, claiming, a new Where it stands line, the review request, the verdict, closing. Why: a state written only on a work branch is hidden from every other session until the merge.
- One thread may take several issues, one after the other. It still works one at a time.

## Claim
Look that Claimed by says nobody. Write your name there, set State to claimed and commit. Read the file again before you start: two sessions never hold one issue.

## What stands in for a pull request
Where a page says "pull request", here it means the issue's branch plus this section at the end of the issue's file:

```
## Review request
Branch: <name>
Changed: <one line per part of the change>
Test plan: <what was run, and its result>
Way in: <for anything a user can notice>
Seen:
Not proven:
```

1. **Ask for review.** Run `bash tools/prepush.sh` on the branch. Then, on main, add the section and set State to in review.
2. **Review.** A session that did not write the change (`library/_shared/rules.md` section 3) reads the branch's diff against main, line by line against Done means. It writes `Verdict: PASS` or `Verdict: CHANGES NEEDED` with its points under the section.
3. **Merge.** On PASS the reviewer merges: `git merge --no-ff <branch>` on main. A change that needs no review (`library/_shared/rules.md` section 3, Who reviews what) is merged by its writer once the push check passes. Nothing else puts work on main.
4. **Check, then close.** Once the change is seen working in the real thing, write `Checked: <what was run or opened>, <result>`, set State to checked and move the file to `board/done/`.

## With no git at all
A folder of documents with no git still works this way, with two stand-ins.
- **The branch** is a copy of the files being changed, in `work/<issue>-<name>/`. The merge is putting the reviewed copies in place.
- **The record** is the board file: the Changed lines say which files were replaced and when.
