#!/usr/bin/env bash
# The one check every thread runs before a push or a review request (CLAUDE.md, Commands). It runs what CI runs on
# a pull request, against the branch merged with the newest main, so work that passes here passes there:
#   1. installs the push guard (tools/githooks/pre-push), once per clone: it sets this clone's core.hooksPath
#   2. stops on uncommitted or untracked files: a review tests the commit, not this folder
#   3. merges the newest main into the branch, and stops on a conflict: origin/main, or the local main branch
#      when the clone has no origin remote
#   4. the library checks: links, the cold start walk, tools and skills routed, the vault's shape, the read budget
#   5. this project's own gate, tools/check.sh
#   6. stops when the checks left files changed or untracked
# A folder with no git runs steps 4 and 5 only.
#
#   bash tools/prepush.sh             # from anywhere in the repo
#   bash tools/prepush.sh --no-merge  # skip step 3 (only when main was merged a moment ago)
#   bash tools/prepush.sh --ci        # steps 4 and 5 only: what .github/workflows/check.yml runs
#   bash tools/prepush.sh --kit       # fill-in marks may remain (only the kit's own repo uses this)
# The main branch is MAIN_BRANCH, else main.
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

GIT=0
git rev-parse --git-dir >/dev/null 2>&1 && GIT=1
ORIGIN=0
[ "$GIT" = 1 ] && git remote get-url origin >/dev/null 2>&1 && ORIGIN=1

if [ "$CI" = 0 ] && [ "$GIT" = 1 ]; then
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
		BRANCH=$(git symbolic-ref --short -q HEAD || true)
		THEIRS=""
		if [ "$ORIGIN" = 1 ]; then
			echo "== merge origin/$MAIN"
			git fetch -q origin "$MAIN"
			THEIRS=FETCH_HEAD
		elif [ -n "$BRANCH" ] && [ "$BRANCH" != "$MAIN" ] && git rev-parse -q --verify "refs/heads/$MAIN" >/dev/null; then
			echo "== merge $MAIN (the local branch: this clone has no origin remote)"
			THEIRS=$MAIN
		else
			echo "== nothing to merge: no origin remote, and this is $MAIN or there is no $MAIN branch"
		fi
		if [ -n "$THEIRS" ] && ! git merge --no-edit -q "$THEIRS"; then
			if git rev-parse -q --verify MERGE_HEAD >/dev/null; then
				echo "The merge with $MAIN has conflicts. Resolve them (or git merge --abort), then run this again." >&2
			else
				echo "Git could not merge $MAIN: its own message is above. Fix that, then run this again." >&2
			fi
			exit 1
		fi
	fi
elif [ "$CI" = 0 ]; then
	echo "== not a git repo: no clean tree check and no merge"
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

if [ "$CI" = 0 ] && [ "$GIT" = 1 ] && [ -n "$(git status --porcelain --untracked-files=normal)" ]; then
	echo "The checks left files changed or untracked. Commit them or name them in .gitignore, then run this again:" >&2
	git status --short >&2
	exit 1
fi

if [ "$ORIGIN" = 1 ]; then
	echo "Pre-push check passed. Push now, before main moves again."
else
	echo "Pre-push check passed. Ask for review now, before main moves again."
fi
