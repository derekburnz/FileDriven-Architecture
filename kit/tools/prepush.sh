#!/usr/bin/env bash
# The one check every thread runs before `git push` (CLAUDE.md, Commands). It runs what CI runs on a pull request,
# against the branch merged with the newest main, so a push that passes here passes there:
#   1. installs the push guard (tools/githooks/pre-push), once per clone
#   2. stops on uncommitted or untracked files: CI tests the commit, not this folder
#   3. merges origin/main into the branch, and stops on a conflict
#   4. the library checks: links, the cold start walk, tools and skills routed, the vault's shape, the read budget
#   5. this project's own gate, tools/check.sh
#
#   bash tools/prepush.sh             # from anywhere in the repo
#   bash tools/prepush.sh --no-merge  # skip step 3 (only when main was merged a moment ago)
#   bash tools/prepush.sh --ci        # steps 4 and 5 only: what .github/workflows/check.yml runs
#   bash tools/prepush.sh --kit       # fill-in marks may remain (only the kit's own repo uses this)
# The main branch is MAIN_BRANCH, else main. A clone with no origin remote skips step 3.
set -euo pipefail

MERGE=1
CI=0
KIT=""
for arg in "$@"; do
	case "$arg" in
	--no-merge) MERGE=0 ;;
	--ci) CI=1 ;;
	--kit) KIT=--kit ;;
	*)
		echo "unknown option $arg" >&2
		exit 2
		;;
	esac
done

ROOT=$(git rev-parse --show-toplevel 2>/dev/null || (cd "$(dirname "$0")/.." && pwd))
cd "$ROOT"
MAIN=${MAIN_BRANCH:-main}

if [ "$CI" = 0 ] && git rev-parse --git-dir >/dev/null 2>&1; then
	HOOKS=tools/githooks
	if [ -f "$HOOKS/pre-push" ] && [ "$(git config --get core.hooksPath || true)" != "$HOOKS" ]; then
		git config core.hooksPath "$HOOKS"
		echo "Installed the push guard ($HOOKS/pre-push)."
	fi
	if [ -n "$(git status --porcelain --untracked-files=normal)" ]; then
		echo "Uncommitted or untracked files. Commit (or stash) them first, so this checks what you will push:" >&2
		git status --short >&2
		exit 1
	fi
	if [ "$MERGE" = 1 ]; then
		if git remote get-url origin >/dev/null 2>&1; then
			echo "== merge origin/$MAIN"
			git fetch -q origin "$MAIN"
			if ! git merge --no-edit -q FETCH_HEAD; then
				echo "The merge with $MAIN has conflicts. Resolve them (or git merge --abort), then run this again." >&2
				exit 1
			fi
		else
			echo "== no origin remote: nothing to merge"
		fi
	fi
fi

PY=$(command -v python3 || command -v python || true)
[ -n "$PY" ] || {
	echo "prepush.sh needs Python 3 for the library checks." >&2
	exit 1
}
step() {
	echo "== $1"
	shift
	"$@"
}
step "links" "$PY" -I library/_tools/links.py
step "cold start walk" "$PY" -I library/_tools/walk.py $KIT
step "tools routed" "$PY" -I library/_tools/tools.py
step "skills routed" "$PY" -I library/_tools/skills.py
step "vault shape" "$PY" -I library/_tools/vault.py selftest
step "read budget" "$PY" -I library/_tools/readcost.py
step "project gate" bash tools/check.sh

echo "Pre-push check passed. Push now, before main moves again."
