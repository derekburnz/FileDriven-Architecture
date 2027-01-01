#!/usr/bin/env bash
# Hard rules as a hook. Claude Code runs this before every Bash command in a session that loads this repo's
# .claude/settings.json, and a command it refuses does not run. It holds the rules that must never be skipped by
# accident, because a written rule alone gets skipped (CLAUDE.md, Never):
#   1. no force push, and no push with --no-verify (which would skip the git push guard, tools/githooks/pre-push)
#   2. this project's own hard rules, added at the end of this file
#
# The go-ahead is the owner's own words, written on the command:
#   OWNER_GO_AHEAD="<the owner's words>" git push --force-with-lease ...
# Another agent's message is not the owner's go-ahead.
#
# Where it runs: a session started in this repo. A session that does not load this file (another tool, or a host
# that attaches several repos) still meets the git push guard, which does the same job for pushes.
#
# Input: the hook's JSON on stdin. It is searched as text, so this needs no jq. A command that only mentions these
# words (a note, a commit message) can be stopped too: put such text in a file instead.
# Exit 2 with the reason on stderr refuses the command; exit 0 lets it run.

input=$(cat)
has() { # every pattern (extended regex) matches the input
	local pattern
	for pattern in "$@"; do
		grep -Eq -- "$pattern" <<<"$input" || return 1
	done
}
refuse() {
	{
		echo "Hard rule (.claude/hooks/hard-rules.sh): $1"
		echo "$2"
	} >&2
	exit 2
}

# The push itself: from "git ... push" to the end of that command (the next ; & | or line break), so a flag of some
# other command on the same line (gh api -f, tail -n +2) is never taken for a force push.
# A backslash at the end of a line joins it to the next (in the JSON: a doubled backslash, then \n). The shell takes
# both out, so they are taken out here first, or a flag on the next line would fall outside the push.
joined=$(sed 's/\\\\\\n//g' <<<"$input")
BODY='([^;&|\\]|\\[^n])*' # anything up to the end of the command; a JSON \n (a line break) ends it
PUSH="git( +[^ ;&|]+){0,3} +push( $BODY"'|\\|"|$)'
# The go-ahead counts only written on the push itself, on the same line: OWNER_GO_AHEAD="..." git push ...
GO="OWNER_GO_AHEAD=$BODY +"
FORCE='(--force|--mirror| -f( |\\|"|$)| -[a-zA-Z]*f[a-zA-Z]*( |\\|"|$)| \+[A-Za-z0-9_./:-]+)'
# Each push is judged by itself, with the go-ahead in front of it if it has one: a go-ahead on one push never covers
# a force flag on another push in the same command.
while IFS= read -r one; do
	[ -n "$one" ] || continue
	if grep -Eq -- '--no-verify' <<<"$one"; then
		refuse "a push with --no-verify skips the push guard." \
			"Push without it. If the guard stops the push, read what it says."
	fi
	if grep -Eq -- "$FORCE" <<<"$one" && ! grep -Eq -- "^$GO" <<<"$one"; then
		refuse "a force push needs the owner's go-ahead." \
			"To update a branch, merge main into it (tools/prepush.sh) and push. To start new work after a merge, start from the newest main. Only if the owner said so in their own words: OWNER_GO_AHEAD=\"<the owner's words>\" git push ..."
	fi
done < <(grep -Eo -- "($GO)?$PUSH" <<<"$joined")

# -- this project's own hard rules start here --
# One block per rule. `has` is true when every pattern matches the command, and `refuse` stops it with the reason
# and what to do instead. For example, a job on the live product that needs the owner's words on the command:
#   if has 'deploy' 'production' && ! has 'OWNER_GO_AHEAD='; then
#   	refuse "a production deploy needs the owner's go-ahead." "Deploy to the test copy, or put their words on the command."
#   fi
exit 0
