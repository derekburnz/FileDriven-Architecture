#!/usr/bin/env python3
"""Write KIT.md: every file of the kit with its job and its plain-text address.

    python3 -I tools/kit_index.py            # write KIT.md
    python3 -I tools/kit_index.py --check    # exit 1 when KIT.md is not what this would write

An assistant that can only read web pages cannot list a folder, and many may fetch only an address they have
already been shown. KIT.md shows every address. The job of each file is its own first heading, or the first line
of its header comment, so this page is never edited by hand. After a rename of the repo, change REPO below and
run it again. Standard library only.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

REPO = "derekburnz/FileDriven-Architecture"
REF = "main"
ROOT = Path(__file__).resolve().parents[1]
KIT = ROOT / "kit"
RAW = f"https://raw.githubusercontent.com/{REPO}/{REF}/kit/"
CORE = [
    "CLAUDE.md", "AGENTS.md", "library/CLAUDE.md", "library/_shared/rules.md", "library/_shared/owner.md",
    "library/_shared/folders.md", "library/_templates/context.md", "library/_templates/issue.md",
    "library/areas/review-qa/CONTEXT.md", "library/coordinator/CONTEXT.md", "library/vault/README.md",
    "library/vault/checks.md", "library/vault/preferences/talking-and-process.md", "board/README.md",
    "docs/decisions/README.md",
]


NO_HEADING = {"library/memory/project-instructions.md": "The instructions to paste into the host project's settings"}
JSON_JOBS = {"labels.json": "The labels the repo's issues use", "settings.json": "Turns on the hard rules hook"}


def sentences(text: str, least: int = 30) -> str:
    """The first sentence, or the first two when the first is only a label."""
    parts = re.split(r"(?<=[.])\s+", " ".join(text.split()))
    out = parts[0] if parts else ""
    if len(out) < least and len(parts) > 1:
        out = f"{out} {parts[1]}"
    return out.rstrip(".")


def job(path: Path) -> str:
    """One line on what a file is for, taken from the file itself."""
    name = path.relative_to(KIT).as_posix()
    if name in NO_HEADING:
        return NO_HEADING[name]
    if path.suffix == ".json":
        return JSON_JOBS.get(path.name, "")
    lines = path.read_text(encoding="utf-8").splitlines()
    if path.suffix == ".md":
        body = lines
        if lines and lines[0] == "---" and "---" in lines[1:]:
            close = lines.index("---", 1)
            for line in lines[1:close]:
                if line.startswith("description:"):
                    return line.split(":", 1)[1].strip().rstrip(".")
            body = lines[close + 1:]
        at = next((i for i, line in enumerate(body) if line.startswith("# ")), None)
        title = body[at][2:].strip() if at is not None else ""
        title = re.sub(r"\(\s*\)", "", re.sub(r"<FILL:[^>]*>:?\s*", "", title)).strip()
        title = title[:1].upper() + title[1:]
        if len(title) >= 15 and "<" not in title:
            return title
        para = []
        for line in body[(at + 1 if at is not None else 0):]:
            if line.strip():
                para.append(line.strip())
            elif para:
                break
        first = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", " ".join(para)).replace("**", "")
        return sentences(first, least=0) or title
    if path.suffix == ".py":
        doc = re.search(r'"""(.*?)(?:\n\n|""")', "\n".join(lines), re.S)
        return sentences(doc.group(1)) if doc else ""
    header = []
    for line in lines:
        if line.startswith("#!"):
            continue
        if not line.startswith("#") or line.strip() == "#":
            break
        header.append(line.lstrip("#").strip())
    return sentences(" ".join(header))


def build() -> str:
    files = sorted(p.relative_to(KIT).as_posix() for p in KIT.rglob("*")
                   if p.is_file() and p.name != ".gitkeep" and "__pycache__" not in p.parts)
    rest = [f for f in files if f not in CORE]
    missing = [f for f in CORE if f not in files]
    if missing:
        raise SystemExit(f"kit_index: CORE names files that are not in kit/: {', '.join(missing)}")

    def row(name: str) -> str:
        return f"| [{name}](kit/{name}) | {job(KIT / name)} | {RAW}{name} |"

    out = [
        "# The kit, file by file",
        "",
        "Every file under [kit/](kit/): the tree a project copies to its root. How to use it is in [ADOPT.md](ADOPT.md).",
        "Written by `tools/kit_index.py`, never by hand.",
        "",
        "The third column is the file as plain text, for an assistant that can only fetch web pages.",
        "",
        "## Core: enough to start",
        "",
        "| File | Job | Plain text |",
        "|---|---|---|",
        *[row(name) for name in CORE],
        "",
        "## The rest",
        "",
        "| File | Job | Plain text |",
        "|---|---|---|",
        *[row(name) for name in rest],
        "",
        f"{len(files)} files. Empty folders the kit also has: `library/_shared/code-map/`, `board/done/`.",
        "",
    ]
    return "\n".join(out)


def main() -> int:
    text = build()
    target = ROOT / "KIT.md"
    if sys.argv[1:] == ["--check"]:
        if not target.is_file() or target.read_text(encoding="utf-8") != text:
            print("KIT.md is out of date. Run: python3 -I tools/kit_index.py")
            return 1
        print("KIT.md is current.")
        return 0
    target.write_text(text, encoding="utf-8")
    print(f"Wrote KIT.md ({len(text.splitlines())} lines).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
