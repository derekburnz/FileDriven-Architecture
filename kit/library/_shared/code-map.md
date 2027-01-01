# Code map: which files make up each feature

Only for a project with code. An issue's Files field is looked up here, so a thread opens the right files and no others.

- Each feature is one file, `library/_shared/code-map/<feature>.md`: the feature in one line, its files, its switch, and what proves it (a test, a check, or "By eye:" and how it was looked at). One new file per feature, never a line added to this page.
- A file many features touch also gets `library/_shared/code-map/hits-<name>.md` with two lists. **Hits:** what else moves when you change it. **Does not hit:** what looks related and is not.
- When an issue's files were wrong, correct the map in the same pull request.
