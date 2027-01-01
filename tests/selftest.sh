#!/usr/bin/env bash
# Proves the kit works, the way a project that takes it would use it. This repo's own check runs it on every
# pull request (.github/workflows/check.yml), and it runs anywhere with bash, git and Python 3:
#   bash tests/selftest.sh
# It copies kit/ to a scratch folder and:
#   1. runs every library check on the untouched kit
#   2. fills the project's name and adds an area with tools/init.py, as setup does
#   3. sees that the walk lists the fill-in marks still open, then fills them and runs the whole push check
#   4. breaks one thing at a time and sees that the right check fails: a link, an unrouted script, a contract
#      heading, a loose file, a vault page no check links, a read over the budget
#   5. feeds the push guard and the hard rules hook a push to main and a force push, and sees both refused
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
fresh() { # a new copy of the kit, set up and filled, in $WORK/p
	rm -rf "$WORK/p"
	mkdir "$WORK/p"
	cp -a "$REPO/kit/." "$WORK/p/"
	cd "$WORK/p" || exit 1
	git init -q -b main .
	python3 -I tools/init.py project "Harbor Notes" pat/harbor-notes "Pat" >/dev/null
	python3 -I tools/init.py area writing "drafts, edits and fact checks" >/dev/null
	grep -rlE '<FILL:' --include='*.md' --include='*.txt' --include='*.json' --include='*.yml' . |
		grep -v '^./library/_templates/' | xargs sed -i -E 's/<FILL:[^>]*>/filled/g'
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
passes "init project" python3 -I tools/init.py project "Harbor Notes" pat/harbor-notes "Pat"
passes "init area" python3 -I tools/init.py area writing "drafts, edits and fact checks"
passes "init area twice changes nothing" python3 -I tools/init.py area writing "drafts, edits and fact checks"
passes "the name is filled in" grep -q "^# Harbor Notes: rules for every session" CLAUDE.md
passes "the area is routed" grep -q "library/areas/writing/CONTEXT.md" AGENTS.md
passes "the area has its label" grep -q '"name": "writing"' .github/labels.json
passes "the forms offer the area" grep -q "options: \[writing, tools, qa\]" .github/ISSUE_TEMPLATE/task.yml
fails "walk lists the open marks" "not filled yet" python3 -I library/_tools/walk.py

echo "== 3. a filled project passes the whole push check"
fresh
git add -A && git -c user.name=t -c user.email=t@example.invalid commit -q -m "kit"
passes "prepush" bash tools/prepush.sh
passes "prepush installed the push guard" test "$(git config --get core.hooksPath)" = tools/githooks
passes "vault checks for the new area" python3 -I library/_tools/vault.py checks writing
fails "vault checks for an area that is not there" "No area folder" python3 -I library/_tools/vault.py checks nope
echo scratch >scratch.txt
fails "prepush stops on an untracked file" "Uncommitted or untracked" bash tools/prepush.sh
rm scratch.txt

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
git add -A && git -c user.name=t -c user.email=t@example.invalid commit -q -m "kit"
HEAD_SHA=$(git rev-parse HEAD)
ZERO=0000000000000000000000000000000000000000
fails "guard refuses a push to main" "a push to main" \
	bash -c "echo 'refs/heads/work $HEAD_SHA refs/heads/main $ZERO' | bash tools/githooks/pre-push"
passes "guard lets a new branch through" \
	bash -c "echo 'refs/heads/work $HEAD_SHA refs/heads/work $ZERO' | bash tools/githooks/pre-push"
git -c user.name=t -c user.email=t@example.invalid commit -q --allow-empty -m "two"
NEW_SHA=$(git rev-parse HEAD)
git -c user.name=t -c user.email=t@example.invalid commit -q --amend --allow-empty -m "rewritten"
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

echo
if [ "$FAILS" -gt 0 ]; then
	echo "selftest: $FAILS failed"
	exit 1
fi
echo "selftest: all passed"
