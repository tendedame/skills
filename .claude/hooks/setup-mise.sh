#!/usr/bin/env bash
# SessionStart and FileChanged hook. Gets this checkout ready the way a fresh
# clone is (see mise.toml): a new worktree has no Git hooks registered yet, and
# a branch switch or a version bump mid-session needs tools that are not
# installed yet.
set -euo pipefail

# In a worktree session of the desktop app, hooks start in the main checkout,
# and CLAUDE_PROJECT_DIR points there too. The `cwd` of the hook input is the
# checkout the session works in.
input="$(cat)"
field() {
	printf '%s' "$input" | sed -n "s/.*\"$1\" *: *\"\\([^\"]*\\)\".*/\\1/p" | head --lines=1
}
cwd="$(field cwd)"
cd "${cwd:-.}"
cd "$(git rev-parse --show-toplevel)"

# The FileChanged matcher also watches the main checkout's files during a
# worktree session (see watchPaths below). Ignore changes outside this
# checkout.
case "$(field file_path)" in
"" | "$PWD"/*) ;;
*) exit 0 ;;
esac

# A branch switch changes several watched files at once, and their hooks run
# in parallel; keep two `mise install` runs from installing the same tools and
# registering the Git hooks at the same time. Take a lock per worktree on a
# file descriptor, which the kernel releases when the hook exits, even when it
# is killed. macOS ships lockf, Linux flock.
exec 9>"$(git rev-parse --absolute-git-dir)/setup-mise.lock"
case "$(uname)" in
Darwin) lockf 9 ;;
*) flock 9 ;;
esac

# Claude Code resolves the file names of the FileChanged matcher in
# settings.json against its working directory, which is the main checkout when
# a worktree session starts. Also watch this checkout's files by absolute path.
# Keep the list in sync with that matcher.
if [ "$(field hook_event_name)" = SessionStart ]; then
	paths=""
	for f in mise.toml mise.local.toml mise.lock; do
		paths="${paths:+$paths,}\"$PWD/$f\""
	done
	printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","watchPaths":[%s]}}\n' "$paths"
fi

# Installs missing tools, then runs the postinstall hook in mise.toml
# (`hk install`). A SessionStart hook's stdout becomes part of Claude's context
# unless it is hook JSON, so the output goes to stderr.
mise install >&2
