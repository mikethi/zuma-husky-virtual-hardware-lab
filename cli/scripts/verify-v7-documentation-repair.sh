#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
cd "$ROOT"

echo "V7 DOCUMENTATION REPAIR — POST-APPLY CHECK"
echo "Project: $ROOT"
echo

REPORT="$(find cli/log -maxdepth 2 -type f \
  -path '*/v7-documentation-repair-v2-*/REPORT.txt' \
  -printf '%T@ %p\n' 2>/dev/null |
  sort -nr | head -n1 | cut -d' ' -f2-)"

if [[ -z "$REPORT" || ! -f "$REPORT" ]]; then
    echo "FAIL: No repair report found."
    exit 1
fi

OUTDIR="$(dirname "$REPORT")"
CSV="$OUTDIR/file-actions.csv"

echo "Latest report: $REPORT"
echo
cat "$REPORT"
echo

if [[ ! -f "$CSV" ]]; then
    echo "FAIL: Missing file-actions.csv"
    exit 1
fi

python3 - "$CSV" "$ROOT" <<'PY'
import csv
import pathlib
import sys
from collections import Counter

csv_path = pathlib.Path(sys.argv[1])
root = pathlib.Path(sys.argv[2])
counts = Counter()
errors = []

with csv_path.open(newline="", encoding="utf-8") as f:
    rows = list(csv.DictReader(f))

for row in rows:
    action = row.get("action", "UNKNOWN")
    counts[action] += 1

print("ACTION COUNTS")
for action, count in sorted(counts.items()):
    print(f"  {action}: {count}")

restored = counts.get("RESTORED", 0)
kept = counts.get("KEEP", 0)
bad = sum(counts.get(x, 0) for x in (
    "ERROR", "SKIP_CONTENT_MISMATCH", "SKIP_MARKER_COUNT",
    "SKIP_MISSING_BACKUP", "SKIP_AMBIGUOUS_BACKUP",
    "SKIP_MISSING_CURRENT"
))

print()
print("RESTORATION CHECK")
print(f"  Restored: {restored} (expected 1228)")
print(f"  Kept:     {kept} (expected 7)")
print(f"  Errors/skips: {bad} (expected 0)")

if restored != 1228:
    errors.append(f"Expected 1228 restored files, got {restored}")
if kept != 7:
    errors.append(f"Expected 7 kept files, got {kept}")
if bad:
    errors.append(f"Found {bad} errors or skipped files")

marker = "HUSKY_DTB_DTBO_BUILD_AUDIT_V7_2026-11-30"
scan_roots = [
    root / "resources/opentitan-google-husky/imports",
    root / "resources/opentitan-google-husky/.opentitan-google-husky.stage-20261129-102552",
]
found = []

for base in scan_roots:
    if not base.exists():
        continue
    for path in base.rglob("*"):
        if not path.is_file():
            continue
        try:
            if marker.encode() in path.read_bytes():
                found.append(str(path.relative_to(root)))
        except (OSError, PermissionError):
            pass

print()
print("IMPORTED-TREE MARKER CHECK")
if found:
    print(f"  FAIL: Marker remains in {len(found)} imported/staging files:")
    for path in found[:30]:
        print(f"    {path}")
    errors.append("V7 marker remains in imported/staging content")
else:
    print("  PASS: No V7 marker found in imported or staging trees")

if errors:
    print()
    print("RESULT: FAIL")
    for error in errors:
        print(f"  - {error}")
    sys.exit(1)

print()
print("RESULT: PASS — expected restoration counts and imported-tree check verified.")
PY
