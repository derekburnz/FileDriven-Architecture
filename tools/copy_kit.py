#!/usr/bin/env python3
"""Copy the kit into a project without overwriting anything the project already has.

    python3 -I tools/copy_kit.py <project root>

Every file under kit/ goes to the same path under the project root. A file the project already has is left alone
and listed with the kit file to merge from. ADOPT.md sections 3 and 5 say how to merge each kind.
Exit 0 when the copy ran, also when files were left alone. Standard library only.
"""
from __future__ import annotations

import os
import shutil
import sys
from pathlib import Path

KIT = Path(__file__).resolve().parents[1] / "kit"


def main() -> int:
    args = sys.argv[1:]
    if len(args) != 1 or args[0].startswith("-"):
        print(__doc__.strip(), file=sys.stderr)
        return 64
    root = Path(args[0]).resolve()
    if not root.is_dir():
        print(f"{root} is not a folder.", file=sys.stderr)
        return 1
    if root == KIT or KIT in root.parents:
        print("That is the kit itself. Give the project's root folder.", file=sys.stderr)
        return 1
    copied = 0
    kept: list[str] = []
    for folder, names, files in os.walk(KIT):
        names.sort()
        for name in sorted(files):
            source = Path(folder) / name
            rel = source.relative_to(KIT)
            target = root / rel
            if target.exists():
                kept.append(rel.as_posix())
                continue
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source, target)
            copied += 1
    print(f"Copied {copied} file(s) into {root}.")
    if kept:
        print(f"Left alone {len(kept)} file(s) the project already had. Merge each by hand from the kit's copy:")
        for rel in kept:
            print(f"  {rel}    (kit copy: {KIT / rel})")
        if any(rel in ("CLAUDE.md", "AGENTS.md") for rel in kept):
            print("Merge CLAUDE.md and AGENTS.md before you run tools/init.py: ADOPT.md section 5 gives the steps.")
        if "board/README.md" in kept:
            print("On a file board, add the kit's board/README.md to the project's own: ADOPT.md section 5.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
