# Board: for a project with no GitHub

Only for a project that has no issues and pull requests to use. It keeps the same rule, work state lives on the board and never in a page, with files. A project on GitHub deletes this folder.

- **One file per issue:** `board/<number>-<short-name>.md`, numbered on from the highest. The body uses the headings of `library/_templates/issue.md`.
- **Its first lines say its state:**

```
State: open | claimed | in review | checked
Claimed by: <thread or session name, or nobody>
Where it stands: <what is done, what is next>
```

- **Claim:** look that Claimed by says nobody, write your name there and save, then read the file again before you start. Two sessions never hold one file.
- **Review:** a fresh session that did not write the change reads it against the Done means lines and writes PASS or CHANGES NEEDED at the end of the file.
- **Close:** once it is checked in the real thing, write `Checked: <what was run or opened>, <result>` and move the file to `board/done/`.
- One thread may work several issues, one after the other. It still works one at a time.
