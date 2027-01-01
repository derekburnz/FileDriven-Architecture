# Board: for a project with no GitHub

The board of a project that has no issues and pull requests to use. It keeps the same rule with plain files: work state lives on the board and never in a library page. A project on GitHub drops this page (`python3 -I tools/init.py board github`).

## An issue
- **One file per issue:** `board/<number>-<short-name>.md`, numbered on from the highest number in `board/` and `board/done/`.
- **It starts with these lines.** The body then uses the headings of `library/_templates/issue.md`.

```
# <number>: <title>
Kind: task | bug | research
Area: <one area from AGENTS.md>
State: open | claimed | in review | changes needed | merged | checked | on hold
Claimed by: <a name for this piece of work, or nobody>
Where it stands: <branch, done, next>
```

- **Board files change on main only, one commit per event:** filing, claiming, a new Where it stands line, the review request, the verdict, closing. Never change one on a work branch. Why: a state written on a work branch is hidden from every other session, and a file changed on both sides conflicts at the merge.
- **To write the board from a work branch:** commit your work, `git checkout main`, change the file, commit, `git checkout -`.
- A board commit on main does not make a push check stale. The check covers the work, and board files are not work.
- **Claimed by** takes a name you give the piece of work, such as `fix-empty-amount`. Never a session id: it dies with its host.
- One session may take several issues, one after the other. It still works one at a time.

## Claim
Look that Claimed by says nobody. Write your name there, set State to claimed and commit. Read the file again before you start: two sessions never hold one issue.

## What stands in for a pull request
Where a page says "pull request", here it means the issue's branch plus this section at the end of the issue's file:

```
## Review request
Branch: <name>, head <commit>
Changed: <one line per part of the change>
Test plan: <what was run, and its result>
Way in: <for anything a user can notice>
Seen: <the run that walked that way, with the lines that show it>
Not proven:
After the merge: <nothing left to check | the check that is owed, and who can run it>
Reviewer: <nobody yet>
```

1. **Ask for review.** Run `bash tools/prepush.sh` on the branch. Then, on main, add the section and set State to in review. Put what the reviewer needs to see in the section itself: `work/` is outside git.
2. **Review.** A session that did not write the change (`library/_shared/rules.md` section 3) writes its name on the Reviewer line first, then works from `library/areas/review-qa/CONTEXT.md`.
   - The diff is `git diff main...<branch>`, with three dots: the branch against the point where it left main.
   - Run the checks at the head without changing the branch: `git checkout --detach <branch>`, then `bash tools/prepush.sh --ci`.
   - The verdict goes under the section, in the form that page's Process gives: `Verdict: PASS at <head>` or `Verdict: CHANGES NEEDED at <head>`, then the findings.
3. **Changes needed.** Set State to changes needed and Claimed by to nobody. Any later session claims it, fixes the points on the same branch and asks for review again. The session that reviewed does not fix it.
4. **Merge.** On PASS the reviewer merges: `git merge --no-ff <branch>` on main, then deletes the branch. A change that needs no review (`library/_shared/rules.md` section 3, Who reviews what) is merged by its writer once the push check passes. Nothing else puts work on main.
5. **Check, then close.** Run the check that After the merge names. Write the `Checked:` line of `library/_shared/rules.md` section 2 step 9, tick the Done means boxes, set State to checked and move the file to `board/done/`.
   - **A check only the owner can run** (their own data, their own device): set State to merged, say on Where it stands what the owner runs, and close when they report it.
   - Then look for open issues that wait on this one, and say on each that it can start.

## Words from the other pages
The pages were written for GitHub too. On this board they mean:

| A page says | Here it means |
|---|---|
| pull request | the issue's branch and its Review request section |
| push | nothing to do while there is no remote: the commit is the save |
| `Closes #N`, `Part of #N` | the After the merge line: nothing left to check, or the check that is owed |
| the issue's label | its Kind and Area lines. `on-hold` is State: on hold |
| a comment on the issue or pull request | a line in the issue's file |
| CI, the checks | `bash tools/prepush.sh --ci`, run by the reviewer at the head |
| arm the merge | merge it |
| the test copy | main after the merge |

## With no git at all
A folder of documents with no git still works this way, with two stand-ins.
- **The branch** is a copy of the files being changed, in `work/<issue>-<name>/`. The merge is putting the reviewed copies in place.
- **The record** is the board file: the Changed lines say which files were replaced and when.
