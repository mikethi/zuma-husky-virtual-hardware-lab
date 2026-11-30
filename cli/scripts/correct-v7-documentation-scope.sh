#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
BACKUP="$PROJECT/cli/log/doc-append-backup-v7-20261130-030509"
STAMP="$(date +%Y%m%d-%H%M%S)"
REPORT="$PROJECT/cli/log/v7-documentation-correction-strict-$STAMP"
MODE="${1:---dry-run}"

[[ "$MODE" == "--dry-run" || "$MODE" == "--apply" ]] || {
    echo "Usage: $0 [--dry-run|--apply]"
    exit 2
}

[[ -d "$BACKUP" ]] || {
    echo "ERROR: Backup directory missing: $BACKUP"
    exit 1
}

mkdir -p "$REPORT"
export PROJECT BACKUP REPORT MODE

python3 - <<'PY'
import csv
import os
import re
import shutil
import sys
from pathlib import Path

project = Path(os.environ["PROJECT"])
backup_root = Path(os.environ["BACKUP"])
report_root = Path(os.environ["REPORT"])
mode = os.environ["MODE"]

# Deliberately exclude generic terms such as DTB, DTBO, kernel,
# device-tree, Android, Pixel, or OpenTitan.
strong_terms = re.compile(
    rb"husky|zuma|google,zuma-husky|"
    rb"pixel[\s_-]*8[\s_-]*pro|"
    rb"zuma-husky|device/husky|"
    rb"omamobile-device-husky",
    re.IGNORECASE,
)

marker = b"HUSKY_DTB_DTBO_BUILD_AUDIT_V7_2026-11-30"

rows = []
counts = {"KEEP": 0, "RESTORE": 0, "CONFLICT": 0}
restored = 0

for backup in sorted(p for p in backup_root.rglob("*") if p.is_file()):
    rel = backup.relative_to(backup_root)
    target = project / rel

    try:
        original = backup.read_bytes()

        if not target.is_file():
            raise ValueError("Current document missing")

        current = target.read_bytes()

        # Only restore if the current file is exactly the backed-up
        # original followed by the V7 appended section.
        if not current.startswith(original):
            raise ValueError("Current content differs from backup prefix")

        suffix = current[len(original):]
        if suffix.count(marker) != 1 or marker in original:
            raise ValueError("Expected exactly one V7 marker in appended suffix")

        path = rel.as_posix()

        # Explicit project-owned documentation.
        keep = (
            path == "README.md"
            or path.startswith("resources/opentitan-google-husky/")
            or bool(strong_terms.search(original))
        )

        if keep:
            action = "KEEP"
            reason = "Explicit Husky/Zuma project reference or project documentation"
        else:
            action = "RESTORE"
            reason = "No explicit Husky/Zuma project reference in original content"

        counts[action] += 1

        if action == "RESTORE" and mode == "--apply":
            shutil.copy2(backup, target)
            if target.read_bytes() != original:
                raise OSError("Restored file failed byte-for-byte verification")
            restored += 1

        rows.append((path, action, reason))

    except Exception as exc:
        counts["CONFLICT"] += 1
        rows.append((rel.as_posix(), "CONFLICT", str(exc)))

csv_path = report_root / "document-classification.csv"
with csv_path.open("w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f)
    writer.writerow(["document", "action", "reason"])
    writer.writerows(rows)

summary = report_root / "SUMMARY.txt"
with summary.open("w", encoding="utf-8") as f:
    f.write("STRICT V7 DOCUMENTATION SCOPE CORRECTION\n")
    f.write(f"Mode: {mode}\n")
    f.write(f"Documents scanned: {len(rows)}\n")
    f.write(f"Keep: {counts['KEEP']}\n")
    f.write(f"Restore: {counts['RESTORE']}\n")
    f.write(f"Conflicts: {counts['CONFLICT']}\n")
    f.write(f"Restored in this run: {restored}\n")
    f.write(f"Classification: {csv_path}\n")

print(f"Documents scanned: {len(rows)}")
print(f"KEEP: {counts['KEEP']}")
print(f"RESTORE: {counts['RESTORE']}")
print(f"CONFLICT: {counts['CONFLICT']}")
print(f"Restored in this run: {restored}")
print(f"Classification: {csv_path}")
print(f"Summary: {summary}")

if counts["CONFLICT"]:
    print("STOP: resolve conflicts before applying.")
    sys.exit(1)

if mode == "--dry-run":
    print("DRY RUN ONLY: no documents changed.")
else:
    print("RESTORATION COMPLETE.")
    print("Kept files retain their V7 append.")
    print("Restored files match their original backups byte-for-byte.")
PY

echo
echo "Mode: $MODE"
echo "Report: $REPORT"
echo "Original backup preserved: $BACKUP"
