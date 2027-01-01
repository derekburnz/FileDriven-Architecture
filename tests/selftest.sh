#!/usr/bin/env bash
# Proves the kit works, the way a project that takes it would use it. This repo's own check runs it on every
# pull request (.github/workflows/check.yml), and it runs anywhere with bash, git and Python 3:
#   bash tests/selftest.sh
# It copies kit/ to a scratch folder and:
#   1. runs every library check on the untouched kit
#   2. fills the project's name, picks the board and adds an area with tools/init.py, as setup does
#   3. sees that the walk lists the fill-in marks still open, then fills them and runs the whole push check
#   4. breaks one thing at a time and sees that the right check fails: a link, an unrouted script, a contract
#      heading, a loose file, a vault page no check links, a read over the budget
#   5. feeds the push guard and the hard rules hook a push to main and a force push, and sees both refused
#   6. sets up a project with no GitHub and one with no git at all, and runs the push check in each
#   7. copies the kit into a project that already has a CLAUDE.md, and sees that file kept and then flagged
#   8. sets the kit up in a project that has files of its own where the kit's files go (.github/, board/, git
#      hooks, old docs with a dead link, a text file that is not UTF-8) and sees every one of them left alone,
#      and that a file board beside the project's own board page is flagged until the kit's page is added
#   9. sets the kit up in a subfolder of a larger git repo
set -uo pipefail

REPO=$(cd "$(dirname "$0")/.." && pwd)
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
FAILS=0
ok() { echo "ok    $1"; }
bad() {
	echo "FAIL  $1"
	FAILS=$((FAILS + 1))
}
passes() { # name, command...
	local name=$1
	shift
	if "$@" >"$WORK/out.txt" 2>&1; then ok "$name"; else
		bad "$name"
		sed 's/^/      /' "$WORK/out.txt"
	fi
}
fails() { # name, words the output must hold, command...
	local name=$1 words=$2
	shift 2
	if "$@" >"$WORK/out.txt" 2>&1; then
		bad "$name (it passed, and should have failed)"
	elif ! grep -q -- "$words" "$WORK/out.txt"; then
		bad "$name (it failed without saying: $words)"
		sed 's/^/      /' "$WORK/out.txt"
	else ok "$name"; fi
}
said() { # name, words the output of the command before must hold
	if grep -q -- "$2" "$WORK/out.txt"; then ok "$1"; else
		bad "$1"
		sed 's/^/      /' "$WORK/out.txt"
	fi
}
fill_marks() { # stand in for the hand-filled answers
	grep -rlE '<FILL:' --include='*.md' --include='*.txt' --include='*.json' --include='*.yml' . |
		grep -v '^./library/_templates/' | xargs sed -i -E 's/<FILL:[^>]*>/filled/g'
}
commit() { git add -A && git commit -q -m "$1"; }
fresh() { # a new copy of the kit, set up and filled, in $WORK/p. $1: github (default) or local
	rm -rf "$WORK/p"
	mkdir "$WORK/p"
	cp -a "$REPO/kit/." "$WORK/p/"
	cd "$WORK/p" || exit 1
	git init -q -b main .
	# a scratch identity, so the merge that prepush makes can commit on a machine that has none set (CI)
	git config user.name selftest && git config user.email selftest@example.invalid
	python3 -I tools/init.py project "Harbor Notes" pat/harbor-notes "Pat" >/dev/null
	python3 -I tools/init.py board "${1:-github}" >/dev/null
	python3 -I tools/init.py area writing "drafts, edits and fact checks" >/dev/null
	fill_marks
}

echo "== 1. the untouched kit"
cd "$REPO/kit" || exit 1
passes "links" python3 -I library/_tools/links.py
passes "paths" python3 -I library/_tools/paths.py --strict
passes "walk --kit" python3 -I library/_tools/walk.py --kit
passes "tools routed" python3 -I library/_tools/tools.py
passes "skills routed" python3 -I library/_tools/skills.py
passes "vault selftest" python3 -I library/_tools/vault.py selftest
passes "read budget" python3 -I library/_tools/readcost.py
passes "vault checks tools" python3 -I library/_tools/vault.py checks tools
for script in tools/*.sh tools/githooks/pre-push .claude/hooks/hard-rules.sh; do
	passes "bash syntax $script" bash -n "$script"
done

echo "== 2. setup"
rm -rf "$WORK/p" && mkdir "$WORK/p" && cp -a "$REPO/kit/." "$WORK/p/" && cd "$WORK/p" || exit 1
git init -q -b main .
passes "init project" python3 -I tools/init.py project "Harbor Notes" pat/harbor-notes "Pat" --date 2031-02-03
passes "the date given is the date written" grep -q "kit taken 2031-02-03" library/_shared/choices.md
passes "work/ is in .gitignore" grep -qx "work/" .gitignore
fails "walk says the board is not picked" "Pick one board" python3 -I library/_tools/walk.py
passes "init board github" python3 -I tools/init.py board github
passes "board/ is gone" test ! -e board
passes "no board comment is left" bash -c '! grep -rq "<!-- board:" --include="*.md" .'
passes "the GitHub lines stayed" grep -q "bash tools/claim.sh <issue> <thread>" library/_shared/rules.md
passes "the local lines went" bash -c '! grep -q "board/README.md" library/_shared/rules.md CLAUDE.md'
passes "init area" python3 -I tools/init.py area writing "drafts, edits and fact checks"
passes "a new area page has four marks" test "$(grep -o '<FILL:' library/areas/writing/CONTEXT.md | wc -l)" = 4
passes "init area twice changes nothing" python3 -I tools/init.py area writing "drafts, edits and fact checks"
passes "the name is filled in" grep -q "^# Harbor Notes: rules for every session" CLAUDE.md
passes "the area is routed" grep -q "library/areas/writing/CONTEXT.md" AGENTS.md
passes "the area has its label" grep -q '"name": "writing"' .github/labels.json
passes "the forms offer the area" grep -q "options: \[writing, tools, qa\]" .github/ISSUE_TEMPLATE/task.yml
fails "walk lists the open marks" "not filled yet" python3 -I library/_tools/walk.py

echo "== 3. a filled project passes the whole push check"
fresh
commit "kit"
passes "prepush" bash tools/prepush.sh
passes "prepush installed the push guard" test "$(git config --get core.hooksPath)" = tools/githooks
passes "vault checks for the new area" python3 -I library/_tools/vault.py checks writing
fails "vault checks for an area that is not there" "No area folder" python3 -I library/_tools/vault.py checks nope
echo scratch >scratch.txt
fails "prepush stops on an untracked file" "Uncommitted or untracked" bash tools/prepush.sh
rm scratch.txt
printf '#!/usr/bin/env bash\necho made by the gate >gate-left-this.txt\n' >tools/check.sh
commit "a gate that leaves a file"
fails "prepush stops when the gate leaves a file" "left files changed or untracked" bash tools/prepush.sh

echo "== 4. one thing broken at a time"
fresh
echo "[gone](library/_shared/nope.md)" >>AGENTS.md
fails "a broken link" "no such file" python3 -I library/_tools/links.py
fresh
echo "See [rules](library/_shared/rules.md#9-no-such-heading)." >>AGENTS.md
fails "a link to a heading that is not there" "no such heading" python3 -I library/_tools/links.py
fresh
echo "Run \`tools/nope.sh\` first." >>AGENTS.md
fails "a dead backticked path" "does not exist" python3 -I library/_tools/paths.py --strict
fresh
printf '#!/usr/bin/env bash\n' >tools/extra.sh
fails "a script with no row" "no row in library/_shared/tools.md" python3 -I library/_tools/tools.py
fresh
sed -i '/^## Check$/,/^## Known traps$/{/^## Known traps$/!d}' library/areas/tools/CONTEXT.md
fails "a contract with no Check heading" 'no "## Check" heading' python3 -I library/_tools/walk.py
fresh
sed -i '/^One job:/d' library/areas/tools/CONTEXT.md
fails "a contract with no One job line" 'no "One job:" line' python3 -I library/_tools/walk.py
fresh
mkdir library/areas/ghost && cp library/areas/tools/CONTEXT.md library/areas/ghost/CONTEXT.md
fails "an area AGENTS.md does not route" "no row in AGENTS.md routes here" python3 -I library/_tools/walk.py
fresh
echo note >library/notes.md
fails "a loose file at the top of library/" "a loose file at the top" python3 -I library/_tools/walk.py
fresh
head -c 9000 /dev/zero | tr '\0' 'x' >>CLAUDE.md
fails "CLAUDE.md over its size" "CLAUDE.md: .* over 8 KB" python3 -I library/_tools/walk.py
fresh
cp library/vault/recurring/stray-or-cut-files.md library/vault/recurring/unlinked.md
fails "a recurring page no check links" "no line in checks.md links it" python3 -I library/_tools/vault.py selftest
fresh
sed -i 's/^## Every change (areas: all)$/## Every change/' library/vault/checks.md
fails "a checks section with no areas" "has no (areas: ...) list" python3 -I library/_tools/vault.py selftest
fresh
head -c 70000 /dev/zero | tr '\0' 'x' >>library/_shared/rules.md
fails "a read over the budget" "area(s) over" python3 -I library/_tools/readcost.py
fresh
mkdir -p .claude/skills/made-up && echo "# made up" >.claude/skills/made-up/SKILL.md
fails "a skill with no row" "no row in library/_shared/skills.md" python3 -I library/_tools/skills.py
fresh
echo "- Reference, always: skill \`not-there\`." >>library/areas/tools/CONTEXT.md
fails "a guide that names a skill with no row" "names skill" python3 -I library/_tools/skills.py

echo "== 5. the push guard and the hard rules hook"
fresh
commit "kit"
HEAD_SHA=$(git rev-parse HEAD)
ZERO=0000000000000000000000000000000000000000
fails "guard refuses a push to main" "a push to main" \
	bash -c "echo 'refs/heads/work $HEAD_SHA refs/heads/main $ZERO' | bash tools/githooks/pre-push"
passes "guard lets a new branch through" \
	bash -c "echo 'refs/heads/work $HEAD_SHA refs/heads/work $ZERO' | bash tools/githooks/pre-push"
git commit -q --allow-empty -m "two"
NEW_SHA=$(git rev-parse HEAD)
git commit -q --amend --allow-empty -m "rewritten"
AMENDED=$(git rev-parse HEAD)
fails "guard refuses a force push" "force push" \
	bash -c "echo 'refs/heads/work $AMENDED refs/heads/work $NEW_SHA' | bash tools/githooks/pre-push"
passes "guard lets it through on the owner's words" \
	bash -c "echo 'refs/heads/work $AMENDED refs/heads/work $NEW_SHA' | OWNER_GO_AHEAD='the owner: yes' bash tools/githooks/pre-push"
hook() { printf '{"tool_name":"Bash","tool_input":{"command":"%s"}}' "$1" | bash .claude/hooks/hard-rules.sh; }
export -f hook
fails "hook refuses git push --force" "force push" bash -c 'hook "git push --force origin work"'
fails "hook refuses git push --no-verify" "no-verify" bash -c 'hook "git push --no-verify origin work"'
passes "hook lets a plain push run" bash -c 'hook "git push -u origin work"'
passes "hook lets an unrelated -f flag run" bash -c 'hook "gh api repos/a/b/issues -f title=x"'
passes "hook lets a force push run on the owner's words" \
	bash -c 'hook "OWNER_GO_AHEAD=\\\"the owner: yes\\\" git push --force-with-lease origin work"'

echo "== 6. a project with no GitHub, and one with no git"
fresh local
passes ".github/ is gone" test ! -e .github
passes "claim.sh and newbranch.sh are gone" bash -c '! test -e tools/claim.sh && ! test -e tools/newbranch.sh'
passes "no board comment is left" bash -c '! grep -rq "<!-- board:" --include="*.md" .'
passes "the rules send claims to board/README.md" grep -q "board/README.md" library/_shared/rules.md
passes "no page names claim.sh" bash -c '! grep -rq "claim\.sh" --include="*.md" .'
commit "kit"
passes "prepush on main" bash tools/prepush.sh
said "prepush on main says it passed" "^Pre-push check passed.$"
passes "the reading order names the board page" grep -q '^1\. .*`board/README.md`' AGENTS.md
passes "paths are all alive" python3 -I library/_tools/paths.py --strict
git checkout -q -b 1-first
echo "- One more line." >>library/areas/writing/CONTEXT.md
commit "work on a branch"
git checkout -q main
printf '# 1: first\nState: claimed\n' >board/1-first.md
commit "board: claim 1"
git checkout -q 1-first
passes "prepush on a branch merges the local main" bash tools/prepush.sh
said "prepush on a branch says to ask for review" "Pre-push check passed. Ask for review now."
git checkout -q --detach
passes "prepush --ci on a detached head" bash tools/prepush.sh --ci
passes "it left the branch where it was" test "$(git rev-parse 1-first)" = "$(git rev-parse HEAD)"
git checkout -q 1-first
passes "the board file came over from main" test -f board/1-first.md
HEAD_SHA=$(git rev-parse HEAD)
passes "guard lets the reviewer's merge reach main" \
	bash -c "echo 'refs/heads/main $HEAD_SHA refs/heads/main $ZERO' | bash tools/githooks/pre-push"
rm -rf "$WORK/p" && mkdir "$WORK/p" && cp -a "$REPO/kit/." "$WORK/p/" && cd "$WORK/p" || exit 1
python3 -I tools/init.py project "Harbor Notes" harbor-notes "Pat" >/dev/null
python3 -I tools/init.py board local >/dev/null
python3 -I tools/init.py area writing "drafts, edits and fact checks" >/dev/null
fill_marks
passes "prepush in a folder with no git" bash tools/prepush.sh
said "it says git was skipped" "not a git repo"

echo "== 7. a project that already has a CLAUDE.md"
rm -rf "$WORK/q" && mkdir "$WORK/q" && cd "$WORK/q" || exit 1
printf '# My tool\n\nAlways run the tests.\n' >CLAUDE.md
passes "copy_kit runs" python3 -I "$REPO/tools/copy_kit.py" "$WORK/q"
said "copy_kit lists the file it left alone" "^  CLAUDE.md "
passes "the old CLAUDE.md is untouched" grep -q "Always run the tests." CLAUDE.md
passes "the rest of the kit arrived" test -f library/_shared/rules.md -a -x tools/prepush.sh
python3 -I tools/init.py project "My Tool" my-tool "Sam" >/dev/null
python3 -I tools/init.py board local >/dev/null
fill_marks
fails "walk flags a CLAUDE.md that is not in the kit's shape" 'no "## Never" heading' python3 -I library/_tools/walk.py

echo "== 8. a project with files of its own where the kit's files go"
own() { # a project with its own files, then the kit copied in, in $WORK/o
	rm -rf "$WORK/o"
	mkdir -p "$WORK/o/.github/workflows" "$WORK/o/board" "$WORK/o/docs" "$WORK/o/tools"
	cd "$WORK/o" || exit 1
	git init -q -b main .
	git config user.name selftest && git config user.email selftest@example.invalid
	echo "name: tests" >.github/workflows/tests.yml
	echo "* @pat" >.github/CODEOWNERS
	echo "name: my own check" >.github/workflows/check.yml
	echo "(kicad_pcb)" >board/main.kicad
	echo "board notes" >board/notes.md
	[ "${1:-}" = boardpage ] && echo "# Board: the circuit board" >board/README.md
	printf 'caf\xe9 notes\n' >docs/old.txt # Latin-1, not UTF-8
	printf 'caf\xe9 notes\n' >old.md
	printf 'caf\xe9\n' >tools/legacy.txt
	python3 -I "$REPO/tools/copy_kit.py" "$WORK/o" >"$WORK/copy.txt"
}
own
passes "init project runs past a text file that is not UTF-8" python3 -I tools/init.py project "Own" pat/own "Pat"
passes "init left runs past it too" python3 -I tools/init.py left
passes "init board local" python3 -I tools/init.py board local
said "it names the file it left alone" "not the kit's own file: .github/workflows/check.yml"
passes "the project's own .github files stayed" test -f .github/workflows/tests.yml -a -f .github/CODEOWNERS
passes "the project's own check.yml is as it was" grep -qx "name: my own check" .github/workflows/check.yml
passes "the kit's forms and labels went" bash -c '! test -e .github/ISSUE_TEMPLATE && ! test -e .github/labels.json'
passes "the kit's claim.sh went" test ! -e tools/claim.sh
passes "the project's other files are as they were" bash -c 'test "$(wc -c <old.md)" = 11 && test "$(wc -c <tools/legacy.txt)" = 5'
own
python3 -I tools/init.py project "Own" pat/own "Pat" >/dev/null
passes "init board github" python3 -I tools/init.py board github
passes "the project's own board files stayed" test -f board/main.kicad -a -f board/notes.md
passes "the kit's board page went" bash -c '! test -e board/README.md && ! test -e board/done'
passes "init area leaves the project's own check.yml alone" python3 -I tools/init.py area writing "drafts"
echo "# Board: the circuit board" >board/README.md
fill_marks
passes "walk takes a board/README.md of the project's own for what it is" python3 -I library/_tools/walk.py
HEAD_SHA=$(git rev-parse -q --verify HEAD || echo 1111111111111111111111111111111111111111)
fails "the guard still refuses a push to main beside it" "a push to main" \
	bash -c "echo 'refs/heads/work $HEAD_SHA refs/heads/main $ZERO' | bash tools/githooks/pre-push"
passes "the project's own check.yml is still as it was" grep -qx "name: my own check" .github/workflows/check.yml
own boardpage
passes "the copy says what to do with a board page of the project's own" grep -q "add the kit's board/README.md" "$WORK/copy.txt"
python3 -I tools/init.py project "Own" pat/own "Pat" >/dev/null
passes "init board local beside a board page of the project's own" python3 -I tools/init.py board local
said "it says the kit's board rules are missing there" "does not hold the kit's board rules"
python3 -I tools/init.py area writing "drafts" >/dev/null
fill_marks
fails "walk flags a file board whose page lacks the kit's rules" "does not hold the kit's board rules" \
	python3 -I library/_tools/walk.py
passes "the project's own board page is as it was" grep -qx "# Board: the circuit board" board/README.md
fails "the guard refuses the reviewer's merge until then" "a push to main" \
	bash -c "echo 'refs/heads/main $HEAD_SHA refs/heads/main $ZERO' | bash tools/githooks/pre-push"
cat "$REPO/kit/board/README.md" >>board/README.md
passes "walk passes once the kit's board page is added to it" python3 -I library/_tools/walk.py
passes "and the guard lets the reviewer's merge reach main" \
	bash -c "echo 'refs/heads/main $HEAD_SHA refs/heads/main $ZERO' | bash tools/githooks/pre-push"
fresh
mkdir -p docs/old && echo "[gone](nowhere.md)" >docs/old/notes.md
commit "kit, and old docs with a dead link"
fails "a dead link in the project's old docs fails the push check" "no such file" bash tools/prepush.sh
sed -i 's|^LINKS_SKIP=""$|LINKS_SKIP="docs/old"|' tools/prepush.sh
commit "leave the old docs to the owner"
passes "the push check passes with that folder in LINKS_SKIP" bash tools/prepush.sh
fresh
commit "kit"
git config core.hooksPath .husky
passes "prepush in a clone with its own core.hooksPath" bash tools/prepush.sh
said "it says the guard was not installed" "push guard was not installed"
passes "the project's core.hooksPath stayed" test "$(git config --get core.hooksPath)" = .husky
fresh
commit "kit"
printf '#!/bin/sh\n' >.git/hooks/pre-commit
passes "prepush in a clone with a hook in .git/hooks" bash tools/prepush.sh
said "it says the guard was not installed over them" "not installed over them"
passes "core.hooksPath stayed unset" bash -c '! git config --get core.hooksPath'

echo "== 9. the kit in a subfolder of a larger repo"
rm -rf "$WORK/big" && mkdir -p "$WORK/big/apps/notes" && cd "$WORK/big" || exit 1
git init -q -b main .
git config user.name selftest && git config user.email selftest@example.invalid
echo "# the larger repo" >README.md
cp -a "$REPO/kit/." apps/notes/ && cd apps/notes || exit 1
python3 -I tools/init.py project "Harbor Notes" pat/harbor-notes "Pat" >/dev/null
python3 -I tools/init.py board github >/dev/null
python3 -I tools/init.py area writing "drafts, edits and fact checks" >/dev/null
fill_marks
commit "the kit in a subfolder"
passes "prepush from the subfolder" bash tools/prepush.sh
passes "the guard is installed from the subfolder" test "$(git config --get core.hooksPath)" = apps/notes/tools/githooks
passes "work/ is ignored in the subfolder" grep -qx "work/" .gitignore
HEAD_SHA=$(git rev-parse HEAD)
fails "the guard still refuses a push to main there" "a push to main" \
	bash -c "cd '$WORK/big' && echo 'refs/heads/work $HEAD_SHA refs/heads/main $ZERO' | bash apps/notes/tools/githooks/pre-push"

echo
if [ "$FAILS" -gt 0 ]; then
	echo "selftest: $FAILS failed"
	exit 1
fi
echo "selftest: all passed"
