#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
SCRIPT="$PROJECT/cli/scripts/audit-imported-device-trees.sh"
LOG_DIR="$PROJECT/cli/log"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$LOG_DIR/fix-device-tree-audit-$STAMP.log"

mkdir -p "$LOG_DIR"
exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "DEVICE-TREE AUDIT CSV FIX AND RERUN"
echo "Started: $(date --iso-8601=seconds)"
echo "============================================================"

if [[ ! -f "$SCRIPT" ]]; then
    echo "ERROR: Audit script not found:"
    echo "$SCRIPT"
    exit 1
fi

echo
echo "=== Verify imported-only audit target ==="

IMPORTS="$PROJECT/resources/opentitan-google-husky/imports"

for source in omarchy omamobile linux-omamobile; do
    [[ -d "$IMPORTS/$source" ]] || {
        echo "ERROR: Missing imported source: $IMPORTS/$source"
        exit 1
    }
done

echo "Imported source directories verified."
echo "No original repository paths will be used."

echo
echo "=== Back up audit script ==="

BACKUP="$SCRIPT.pre-csv-fix-$STAMP"
cp -p "$SCRIPT" "$BACKUP"
echo "Backup: $BACKUP"

echo
echo "=== Repair CSV DictWriter field names ==="

python3 - "$SCRIPT" <<'PY'
import pathlib
import re
import sys

path = pathlib.Path(sys.argv[1])
text = path.read_text()

# Locate literal fieldnames lists used by csv.DictWriter.
pattern = re.compile(
    r'(?P<prefix>\bfieldnames\s*=\s*\[)'
    r'(?P<items>[^\]]*)'
    r'(?P<suffix>\])',
    re.MULTILINE
)

matches = list(pattern.finditer(text))

if not matches:
    print("ERROR: Could not find a literal fieldnames list.")
    print("No changes made. Inspect csv.DictWriter in the audit script.")
    sys.exit(2)

updates = []
for match in matches:
    items = match.group("items")
    if re.search(r"""['"]read_error['"]""", items):
        continue
    updates.append(match)

if len(updates) != 1:
    print(f"ERROR: Expected exactly one fieldnames list needing repair; found {len(updates)}.")
    for match in matches:
        line = text.count("\n", 0, match.start()) + 1
        print(f"fieldnames list at line {line}: {match.group(0)}")
    print("No changes made.")
    sys.exit(3)

match = updates[0]
new_items = match.group("items").rstrip()
if new_items and not new_items.rstrip().endswith(","):
    new_items += ","
new_items += " 'read_error'"

replacement = (
    match.group("prefix")
    + new_items
    + match.group("suffix")
)

fixed = text[:match.start()] + replacement + text[match.end():]
path.write_text(fixed)

print("Added 'read_error' to the CSV fieldnames list.")
print("Original script backup was preserved separately.")
PY

echo
echo "=== Verify repaired script ==="

grep -n -C 3 'read_error' "$SCRIPT"

echo
echo "=== Bash syntax check ==="
bash -n "$SCRIPT"

echo
echo "=== Rerun imported-only device-tree audit ==="
echo "Target: $IMPORTS"
echo "Mode: read-only source audit"

bash "$SCRIPT"

echo
echo "============================================================"
echo "AUDIT SCRIPT COMPLETED"
echo "Fix log: $LOG"
echo "Backup: $BACKUP"
echo "============================================================"
