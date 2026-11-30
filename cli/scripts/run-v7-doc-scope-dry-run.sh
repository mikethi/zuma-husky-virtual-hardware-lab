#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
FIXER="$ROOT/cli/scripts/correct-v7-documentation-scope.sh"
BACKUP="$ROOT/cli/log/doc-append-backup-v7-20261130-030509"

mkdir -p "$ROOT/cli/log"

STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$ROOT/cli/log/v7-doc-scope-dry-run-$STAMP.log"

echo "============================================================"
echo "V7 DOCUMENTATION SCOPE CORRECTION — DRY RUN"
echo "============================================================"
echo "Project: $ROOT"
echo "Correction script: $FIXER"
echo "Backup: $BACKUP"
echo "Log: $LOG"
echo
echo "SAFETY:"
echo "- No --apply argument will be supplied."
echo "- This wrapper does not restore or edit documentation."
echo "- No commit, push, build, flash, or reboot."
echo

if [[ ! -d "$ROOT/.git" ]]; then
    echo "ERROR: Project Git directory not found."
    exit 1
fi

if [[ ! -f "$FIXER" ]]; then
    echo "ERROR: Correction script not found."
    exit 1
fi

if [[ ! -d "$BACKUP" ]]; then
    echo "ERROR: Expected V7 documentation backup not found."
    exit 1
fi

cd "$ROOT"

echo "=== Correction script syntax check ==="
bash -n "$FIXER"

echo
echo "=== Running default dry-run ==="
echo "The correction script is invoked without --apply."
echo

set +e
bash "$FIXER" 2>&1 | tee "$LOG"
RESULT=${PIPESTATUS[0]}
set -e

echo
echo "============================================================"
echo "DRY-RUN FINISHED"
echo "============================================================"
echo "Correction script exit code: $RESULT"
echo "Captured output: $LOG"
echo
echo "No restoration was requested by this wrapper."
echo "Review the KEEP / RESTORE classifications before proceeding."

exit "$RESULT"
