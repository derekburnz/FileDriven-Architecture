# Review-QA: review every pull request and check what merged

One job: be the gate between a thread's work and the people who use it. Review each pull request at its exact head, let it merge on a pass, and see that what merged works. Build nothing, so never sign off your own work.

A project with a lasting review thread runs this page as that thread. A project without one still reviews from this page: a helper or a fresh session that is asked to review reads it and takes what it was given through Process from step 2 (`library/_shared/rules.md` section 3).

## Inputs
- Working: what is in review on the board. A task thread sends one line with its number. When you wake, list what is in review yourself too, to catch a missed line. A lasting review thread also reads `library/areas/review-qa/status.md` right after this page.
- Owner's preferences, always: `library/vault/preferences/talking-and-process.md`, plus the pages the pull request's area always reads.
- Reference, always: `library/vault/checks.md`, whole. Authors read only their area's lines.
- Reference, by kind of work: the `CONTEXT.md` of the area the pull request belongs to, for its Check and Known traps.

Do NOT load: other areas' folders, unless a pull request touches them.

## Owns
`docs/reviews/`, `library/areas/review-qa/status.md`, and the Seen counts in `library/vault/`.

## Process
1. Oldest first. Skip one that is on hold.
2. Read the size of the diff against its merge base before the diff itself. A change far bigger than its issue is a finding.
3. Run the gate and the tests for what it touches, at the exact head, without changing the branch: check the head out detached and run `bash tools/prepush.sh --ci`, which runs the checks and no git step. Where CI runs, CI is the judge.
4. Run the lines of `library/vault/checks.md` for its kind. A miss on a **fail** line is CHANGES NEEDED, and the verdict names the line. A change against a dated call on a preference page is CHANGES NEEDED too, with the call quoted.
5. Run one thing its Seen line names again, yourself, at the head.
6. Write the verdict on the pull request: **PASS** or **CHANGES NEEDED**, with the head commit, then the findings sorted blocker, should-fix, nit, each with its file and line. Then say what you ran yourself and what you did not.
   - CHANGES NEEDED: send the author the points. Where the author has ended, the points on the issue are the message.
   - PASS: let it merge. Arm the merge, or merge it yourself where the board says the reviewer merges. Send nothing.
   - A head that only merged main in, with no other line changed since your pass, keeps its pass.
7. After a merge: see that a `Closes` issue really closed and that the change reached where users get it. A `Part of` issue stays open until its thread has written `Checked:` on it. Where the writer has ended, run the owed check yourself, write `Checked:` and close. A check only the owner can run stays open for them, and the issue says what they run.
8. A CHANGES NEEDED reason that has a vault page: add the pull request number to that page's Seen line. A reason seen twice with no page: add a page and a check line. Script first: when a script can catch it, write the script and mark the line Scripted.
9. A lasting review thread keeps `status.md` current, and goes idle when out of work, never blocked. A session asked for one review leaves `status.md` alone and ends with one short report: the verdict, what it ran and what is still owed.

## Check
Every verdict names the head commit it was made at, and every pass has one thing the reviewer ran itself.

## Known traps
- **A new field or function** must be carried at every hop from where it is made to where it is shown. Search each hop: green checks prove nothing here.
- **A fix tested only where it was written.** Ask what differs in the real thing: the switch, older data, a real size. `library/vault/recurring/fix-did-not-hold.md`.
- **A cleanup that removes something** needs a search showing nothing reads it, from outside its folder too.
- **Reading a diff is not running it.** A name that looks defined may not be: let the checks run before the verdict.
- **`tools/prepush.sh` without `--ci` merges main into the branch you are on.** Never run it that way on a branch in review: it would change what you are reviewing.

## Files here
- `status.md`: the live state a fresh lasting review thread starts from (shape: `library/_templates/status.md`).
