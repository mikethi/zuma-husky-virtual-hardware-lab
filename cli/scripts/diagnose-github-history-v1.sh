#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$ROOT/manifests/github-history-diagnostic-$STAMP"
LOG="$ROOT/cli/log/github-history-diagnostic-$STAMP.log"

mkdir -p "$OUT" "$ROOT/cli/log"
exec > >(tee -a "$LOG") 2>&1

cd "$ROOT"

echo "READ-ONLY Git history diagnostic"
echo "Repository: $ROOT"
echo "Timestamp: $STAMP"
echo

git fetch origin main

LOCAL="$(git rev-parse HEAD)"
REMOTE="$(git rev-parse origin/main)"
BASE="$(git merge-base "$LOCAL" "$REMOTE" 2>/dev/null || true)"

{
    echo "LOCAL_HEAD=$LOCAL"
    echo "REMOTE_MAIN=$REMOTE"
    echo "MERGE_BASE=${BASE:-NONE}"
    echo
    echo "LOCAL_BRANCH=$(git branch --show-current)"
    echo
    echo "WORKTREE_STATUS"
    git status --short
    echo
    echo "LOCAL_COMMITS_NOT_ON_REMOTE"
    git log --oneline --decorate origin/main..HEAD
    echo
    echo "REMOTE_COMMITS_NOT_LOCAL"
    git log --oneline --decorate HEAD..origin/main
    echo
    echo "LOCAL_RECENT_HISTORY"
    git log --oneline --decorate -12 HEAD
    echo
    echo "REMOTE_RECENT_HISTORY"
    git log --oneline --decorate -12 origin/main
    echo
    echo "LOCAL_ROOT_TREE"
    git ls-tree HEAD
    echo
    echo "REMOTE_ROOT_TREE"
    git ls-tree origin/main
    echo
    echo "LOCAL_SUBMODULE_GITLINKS"
    git ls-tree -r HEAD | awk '$1=="160000"'
    echo
    echo "REMOTE_SUBMODULE_GITLINKS"
    git ls-tree -r origin/main | awk '$1=="160000"'
    echo
    echo "GIT CONFIG"
    git remote -v
} | tee "$OUT/diagnostic.txt"

echo
if [[ -n "$BASE" ]]; then
    echo "RESULT: COMMON ANCESTOR FOUND"
    echo "Merge base: $BASE"
    echo "Local-only commits: $(git rev-list --count origin/main..HEAD)"
    echo "Remote-only commits: $(git rev-list --count HEAD..origin/main)"
else
    echo "RESULT: NO COMMON ANCESTOR FOUND"
    echo "The histories may be unrelated; do not merge with --allow-unrelated-histories yet."
fi

echo
echo "Diagnostic: $OUT/diagnostic.txt"
echo "Log: $LOG"
echo "No files, branches, commits, or remote refs were changed."
