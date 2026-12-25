#!/bin/sh
set -eu
db="${1:?sqlite db path required}"
[ -f "$db" ] || exit 2
active=$(tmux list-panes -a -F '#{pane_current_path}' 2>/dev/null || true)
git worktree list --porcelain | awk '/^worktree /{print $2}' | while read -r wt; do
  case "$active" in
    *"$wt"*) printf 'worktree=%s state=active\n' "$wt" ;;
    *) printf 'worktree=%s state=stale db=%s\n' "$wt" "$db" ;;
  esac
done