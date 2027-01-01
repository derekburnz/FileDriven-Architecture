# Ids and secrets: names only

Where each id lives and which secrets exist, by name. Never a value (`CLAUDE.md` rule 9).

| Name | What it is for | Where its value lives | Who can change it |
|---|---|---|---|
| None yet. One row per name. | | | the owner |

- A script reads a secret from the environment, with the narrowest scope that does the job.
- A key that was ever printed, pasted or committed is burned. The owner makes a new one.
- Run logs of a public repo are public. Never print a key, another person's name or an id.
