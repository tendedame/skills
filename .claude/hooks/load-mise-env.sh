#!/usr/bin/env bash
# SessionStart hook. The Bash tool never runs the prompt hook of
# `mise activate`, so its commands only see the PATH the app started with.
# Claude Code runs $CLAUDE_ENV_FILE in the Bash tool's shell before each
# command. Evaluating `mise env` there, instead of writing its output now, puts
# the mise environment on top of that shell's own PATH and picks up config
# changes made mid-session.
set -euo pipefail

: "${CLAUDE_ENV_FILE:?}"

# In the sandbox mise cannot write its cache and warns on every command;
# --quiet hides warnings but not errors, such as an untrusted config.
# Resuming or compacting runs this hook again and appends to the same file, so
# write the line only once.
# The line is written as is and expands in the Bash tool's shell later.
# shellcheck disable=SC2016
line='eval "$(mise env --shell=bash --quiet)"'
grep --quiet --no-messages --line-regexp --fixed-strings -- "$line" "$CLAUDE_ENV_FILE" ||
	printf '%s\n' "$line" >>"$CLAUDE_ENV_FILE"
