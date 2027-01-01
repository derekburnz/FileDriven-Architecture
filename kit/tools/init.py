#!/usr/bin/env python3
"""Setup helper: fill the project's name into the kit, pick the board, and add an area.

    python3 -I tools/init.py project "<Project Name>" <owner/repo> "<Owner Name>" [--date YYYY-MM-DD]
        Fills the three fill-in marks that repeat across pages (project name, owner/repo, owner name) and
        today's date, in every page and config file. Safe to run again: a mark already filled is left alone.
        --date sets the date to write: give the owner's date when this machine's clock is in another time zone.
        In a git repo it also adds work/ to .gitignore, the folder for one-off deliverables.

    python3 -I tools/init.py board github|local
        Picks where work state lives and removes the other board's files and lines.
        github: issues and pull requests on GitHub. Removes the folder board/.
        local:  the folder board/, one file per issue. Removes .github/, tools/claim.sh and tools/newbranch.sh.
        Lines that fit one board only end with an HTML comment naming it. The other board's lines are deleted
        and the comments are taken off the ones that stay.

    python3 -I tools/init.py area <name> "<the kinds of work that land here>"
        Makes library/areas/<name>/CONTEXT.md from library/_templates/context.md, adds its row to the route table
        in AGENTS.md and, on GitHub, its label in .github/labels.json and the issue forms. Then fill the new
        page's marks by hand.

    python3 -I tools/init.py left
        Lists the fill-in marks still open, page by page. Setup is done when it prints none.

Every other mark ("<FILL: ...>") is an answer only the owner or the work can give, so it is filled by hand.
Standard library only.
"""
from __future__ import annotations

import datetime
import json
import os
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TEXT = {".md", ".txt", ".json", ".yml", ".yaml"}
OPEN = "<" + "FILL:"
TAG = re.compile(r"[ \t]*<!-- board:(github|local) -->")
# What a new area's page says where the template asks for something that grows from real work. The marks that
# stay open are the four only the adopter can answer: the job, what not to load, what it owns, how it is checked.
DEFAULTS = {
    "the issue, and the pages it always needs": "the issue, and what its Read first field names.",
    "at most three vault pages. The issue names any other": "`library/vault/preferences/talking-and-process.md`.",
    "the skills and pages every task here uses": "nothing yet.",
    "kind, then its page or skill, one line each": "nothing yet. One line per kind of work, with its page or skill.",
    "only the steps that differ from `library/_shared/rules.md` section 2":
        "As `library/_shared/rules.md` section 2. A step that differs here goes below.",
    "at most ten lines every task here trips on. More than that: pages in `traps/` by kind of work, linked from here":
        "None yet. A trap goes here the day a thread trips on it.",
    "each page and folder beside this one, one line each. Dated one-offs go in `past-work/`": "Only this page so far.",
}


def pages():
    for folder, names, files in os.walk(ROOT):
        rel = Path(folder).relative_to(ROOT).as_posix()
        names[:] = sorted(n for n in names if n not in {".git", "node_modules"})
        for name in sorted(files):
            path = Path(folder) / name
            if path.suffix.lower() in TEXT:
                yield path, rel.startswith("library/_templates")


def project(name: str, repo: str, owner: str, today: str) -> int:
    swaps = {f"{OPEN} project name>": name, f"{OPEN} owner/repo>": repo, f"{OPEN} owner name>": owner,
             f"{OPEN} today>": today}
    changed = 0
    for path, template in pages():
        if template:
            continue
        text = path.read_text(encoding="utf-8")
        new = text
        for mark, value in swaps.items():
            new = new.replace(mark, value)
        if new != text:
            path.write_text(new, encoding="utf-8")
            changed += 1
    print(f"Filled the project's name, repo, owner and the date {today} in {changed} file(s).")
    ignore = ROOT / ".gitignore"
    if (ROOT / ".git").exists() or ignore.is_file():
        have = ignore.read_text(encoding="utf-8") if ignore.is_file() else ""
        if "work/" not in [line.strip() for line in have.splitlines()]:
            ignore.write_text(have + ("" if have.endswith("\n") or not have else "\n") + "work/\n", encoding="utf-8")
            print("Added work/ to .gitignore.")
    return left()


def board(kind: str) -> int:
    other = "local" if kind == "github" else "github"
    changed = 0
    for path, _template in pages():
        text = path.read_text(encoding="utf-8")
        if "<!-- board:" not in text:
            continue
        keep = []
        for line in text.split("\n"):
            tag = TAG.search(line)
            if tag and tag.group(1) == other:
                continue
            keep.append(TAG.sub("", line) if tag else line)
        path.write_text("\n".join(keep), encoding="utf-8")
        changed += 1
    gone = ["board"] if kind == "github" else [".github", "tools/claim.sh", "tools/newbranch.sh"]
    removed = []
    for name in gone:
        target = ROOT / name
        if target.is_dir():
            shutil.rmtree(target)
            removed.append(name + "/")
        elif target.is_file():
            target.unlink()
            removed.append(name)
    where = "GitHub issues and pull requests" if kind == "github" else "the folder board/ (board/README.md)"
    print(f"The board is {where}. Took the other board's lines out of {changed} page(s)"
          + (f" and removed {', '.join(removed)}." if removed else "."))
    return 0


def area(name: str, kinds: str) -> int:
    if not re.fullmatch(r"[a-z0-9][a-z0-9-]*", name):
        print("An area name is lower-case letters, digits and hyphens, for example: design", file=sys.stderr)
        return 64
    folder = ROOT / "library" / "areas" / name
    context = folder / "CONTEXT.md"
    if context.exists():
        print(f"{context.relative_to(ROOT)} is already there. Nothing changed.")
        return 0
    shape = (ROOT / "library/_templates/context.md").read_text(encoding="utf-8")
    block = re.search(r"```\n(.*?)```", shape, re.S)
    if not block:
        print("library/_templates/context.md has no fenced shape to copy.", file=sys.stderr)
        return 1
    body = block.group(1)
    body = body.replace(f"{OPEN} area>", name.capitalize(), 1)
    body = body.replace(f"{OPEN} the kinds of work that land here>", kinds, 1)
    for mark, value in DEFAULTS.items():
        body = body.replace(f"{OPEN} {mark}>", value, 1)
    folder.mkdir(parents=True)
    context.write_text(body, encoding="utf-8")

    agents = ROOT / "AGENTS.md"
    lines = agents.read_text(encoding="utf-8").splitlines()
    row = f"| `{name}` ({kinds}) | [areas/{name}](library/areas/{name}/CONTEXT.md) | task |"
    at = next((i for i, line in enumerate(lines) if line.startswith("|---")), None)
    if at is None:
        print("AGENTS.md has no route table. Add this row by hand:\n" + row, file=sys.stderr)
    else:
        lines.insert(at + 1, row)
        agents.write_text("\n".join(lines) + "\n", encoding="utf-8")

    labels = ROOT / ".github" / "labels.json"
    if labels.is_file():
        data = json.loads(labels.read_text(encoding="utf-8"))
        if not any(entry.get("name") == name for entry in data.get("labels", [])):
            data["labels"].insert(0, {"name": name, "color": "1d76db", "description": kinds[:100]})
            rows = ",\n".join("    " + json.dumps(entry, ensure_ascii=False) for entry in data["labels"])
            labels.write_text('{\n  "labels": [\n' + rows + "\n  ]\n}\n", encoding="utf-8")
    for form in sorted((ROOT / ".github/ISSUE_TEMPLATE").glob("*.yml")):
        text = form.read_text(encoding="utf-8")
        new = re.sub(r"(label: Area\n(?:.*\n)*?\s*options: \[)([^\]]*)\]",
                     lambda m: m.group(0) if name in [o.strip() for o in m.group(2).split(",")]
                     else f"{m.group(1)}{name}, {m.group(2)}]", text, count=1)
        if new != text:
            form.write_text(new, encoding="utf-8")
    print(f"Added the area {name}: {context.relative_to(ROOT)} and its row in AGENTS.md.\n"
          f"Now fill the four marks in {context.relative_to(ROOT)}, and give the area its row in "
          "library/_shared/folders.md.")
    return 0


def left() -> int:
    count = 0
    for path, template in pages():
        if template:
            continue
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            for mark in re.findall(re.escape(OPEN) + r"[^>]*>?", line):
                count += 1
                print(f"{path.relative_to(ROOT).as_posix()}:{number}: {mark}")
    print(f"{count} fill-in mark(s) left." if count else "No fill-in marks left.")
    return 0


def main() -> int:
    args = sys.argv[1:]
    today = datetime.date.today().isoformat()
    if "--date" in args:
        at = args.index("--date")
        try:
            today = datetime.date.fromisoformat(args[at + 1]).isoformat()
        except (IndexError, ValueError):
            print("--date takes a date like 2026-05-17", file=sys.stderr)
            return 64
        del args[at:at + 2]
    if len(args) == 4 and args[0] == "project":
        return project(args[1], args[2], args[3], today)
    if len(args) == 2 and args[0] == "board" and args[1] in ("github", "local"):
        return board(args[1])
    if len(args) == 3 and args[0] == "area":
        return area(args[1], args[2])
    if args == ["left"]:
        return left()
    print(__doc__.strip(), file=sys.stderr)
    return 64


if __name__ == "__main__":
    sys.exit(main())
