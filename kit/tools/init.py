#!/usr/bin/env python3
"""Setup helper: fill the project's name into the kit, and add an area.

    python3 -I tools/init.py project "<Project Name>" <owner/repo> "<Owner Name>"
        Fills the three fill-in marks that repeat across pages (project name, owner/repo, owner name) and
        today's date, in every page and config file. Safe to run again: a mark already filled is left alone.

    python3 -I tools/init.py area <name> "<the kinds of work that land here>"
        Makes library/areas/<name>/CONTEXT.md from library/_templates/context.md, adds its row to the route table
        in AGENTS.md and adds the label to .github/labels.json. Then fill the new page's marks by hand.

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
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TEXT = {".md", ".txt", ".json", ".yml", ".yaml"}
OPEN = "<" + "FILL:"


def pages():
    for folder, names, files in os.walk(ROOT):
        rel = Path(folder).relative_to(ROOT).as_posix()
        names[:] = sorted(n for n in names if n not in {".git", "node_modules"})
        for name in sorted(files):
            path = Path(folder) / name
            if path.suffix.lower() in TEXT:
                yield path, rel.startswith("library/_templates")


def project(name: str, repo: str, owner: str) -> int:
    today = datetime.date.today().isoformat()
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
    print(f"Filled the project's name, repo, owner and today's date in {changed} file(s).")
    return left()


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
    print(f"Added the area {name}: {context.relative_to(ROOT)}, its row in AGENTS.md and its label.\n"
          f"Now fill the marks in {context.relative_to(ROOT)}, and give the area its row in "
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
    if len(args) == 4 and args[0] == "project":
        return project(args[1], args[2], args[3])
    if len(args) == 3 and args[0] == "area":
        return area(args[1], args[2])
    if args == ["left"]:
        return left()
    print(__doc__.strip(), file=sys.stderr)
    return 64


if __name__ == "__main__":
    sys.exit(main())
