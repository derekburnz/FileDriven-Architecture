# Decisions, one file each

Each decision is a file of its own in this folder. Why: when every pull request adds a line to one shared file, each merge makes the next pull request conflict.

- **Name:** `<date>-<issue>-<key>.md`. The date is the day of the decision, so the folder lists oldest first. The key is the switch, or two or three words. Before any issue exists, as at setup, the issue part is `setup`.
- **Holds** one entry, in the shape of `library/_templates/decision.md`: the decision, why, and who decided, with the owner's words when it was theirs.
- **Never rewrite an old one.** When a decision changes, add a new file that names the one it replaces.
- **Proposed:** a call that is not made yet, or a note for another area, says so in its first line.

Newest last: list this folder. To search, grep it for a word.
