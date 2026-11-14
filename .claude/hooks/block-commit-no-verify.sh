#!/usr/bin/env bash
# PreToolUse hook for the Bash tool. Blocks `git commit -n`, the short form of
# `--no-verify`, also inside a group of short options such as `-anm`.
#
# The deny rules in settings.json cover the long form, but a rule is a pattern
# over the whole command line and cannot tell a commit's own `-n` from a later
# one: a rule for ` -n` also denies `git commit -m x && git log -n 1`.
set -euo pipefail

# The hook input is JSON with the command as one string in it. The checks below
# only need the words of the command, so they read the JSON text as it is,
# without a JSON parser.
input="$(cat)"

# Drop quoted strings, so that a commit message can neither hide the option
# behind a `;` or `&` nor look like one. JSON writes a double quote inside the
# command as \".
stripped="$(printf '%s' "$input" | sed -e 's/\\"[^"]*\\"//g' -e "s/'[^']*'//g")"

# `git`, then only options of git itself (and their values) before `commit`, so
# that `git log --grep commit -n 5` does not match.
git_commit='(^|[^[:alnum:]_.-])git([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:]][^[:space:]]*)?)*[[:space:]]+commit'
# The rest of that one command: it ends at `&`, `|` or `;`, and at the quote
# that closes the JSON string.
same_command='([[:space:]][^&|;"]*)?'
# A group of short options with `n` in it. Only options that take no value may
# come before the `n`: in `-mn`, the `n` is the message.
short_n='[[:space:]]-[aeiopqsvz]*n'

if printf '%s' "$stripped" | grep --quiet --extended-regexp -- "$git_commit$same_command$short_n"; then
	cat >&2 <<'EOF'
Blocked: `-n` on `git commit` is the short form of `--no-verify` and skips the
hk checks of this repository. Commit without it and fix what the checks report.
If a check itself is wrong, stop and tell the user.
EOF
	# Exit code 2 blocks the tool call and shows stderr to Claude.
	exit 2
fi
