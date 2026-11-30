#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
BACKUP="$ROOT/cli/log/doc-append-backup-v7-20261130-030509"
MARKER="HUSKY_DTB_DTBO_BUILD_AUDIT_V7_2026-11-30"

MODE="DRY-RUN"
if [[ "${1:-}" == "--apply" ]]; then
    MODE="APPLY"
elif [[ $# -gt 0 ]]; then
    echo "Usage: $0 [--apply]"
    exit 2
fi

if [[ ! -d "$ROOT/.git" ]]; then
    echo "ERROR: Project Git repository not found: $ROOT"
    exit 1
fi

if [[ ! -d "$BACKUP" ]]; then
    echo "ERROR: Required backup directory not found:"
    echo "  $BACKUP"
    exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: python3 is required."
    exit 1
fi

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$ROOT/cli/log/v7-documentation-repair-v2-$STAMP"
mkdir -p "$OUT"

LOG="$ROOT/cli/log/v7-documentation-repair-v2-$STAMP.log"
REPORT="$OUT/REPORT.txt"
CSV="$OUT/file-actions.csv"

exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "V7 DOCUMENTATION SCOPE REPAIR V2"
echo "============================================================"
echo "Mode:       $MODE"
echo "Project:    $ROOT"
echo "Backup:     $BACKUP"
echo "Output:     $OUT"
echo "Marker:     $MARKER"
echo
echo "Policy:"
echo "  KEEP: root README.md and ROADMAP.md"
echo "  KEEP: resources/omamobile/device/husky/*-PLAN.md"
echo "  RESTORE: imported upstream documentation and staging copies"
echo "  RESTORE: other affected documentation outside the allowlist"
echo "  SKIP: any file that does not match the exact backup-plus-append"
echo
echo "No Git commit, push, build, flash, or reboot will be performed."
echo

export ROOT BACKUP MARKER MODE OUT REPORT CSV

python3 <<'PY'
import csv
import hashlib
import os
import shutil
import sys
from pathlib import Path

root = Path(os.environ["ROOT"]).resolve()
backup_root = Path(os.environ["BACKUP"]).resolve()
marker = os.environ["MARKER"].encode()
mode = os.environ["MODE"]
out = Path(os.environ["OUT"])
report_path = Path(os.environ["REPORT"])
csv_path = Path(os.environ["CSV"])

def sha256(data):
    return hashlib.sha256(data).hexdigest()

def is_keep(rel):
    p = rel.as_posix()

    # Only project-root overview documents.
    if p in {"README.md", "ROADMAP.md"}:
        return True

    # Keep the six standalone Husky plans in the separate resources tree.
    # Do not keep their copies inside imported upstream repositories.
    prefix = "resources/omamobile/device/husky/"
    if p.startswith(prefix):
        name = p[len(prefix):]
        if "/" not in name and name.endswith("-PLAN.md"):
            return True

    return False

# Index backup files by their relative path.
# Duplicate relative paths are treated as ambiguous and never restored.
backup_index = {}
ambiguous = set()

for candidate in backup_root.rglob("*"):
    if not candidate.is_file():
        continue
    try:
        rel = candidate.relative_to(backup_root)
    except ValueError:
        continue

    key = rel.as_posix()
    if key in backup_index:
        ambiguous.add(key)
    else:
        backup_index[key] = candidate

rows = []
counts = {
    "KEEP": 0,
    "RESTORE": 0,
    "SKIP_MISSING_CURRENT": 0,
    "SKIP_AMBIGUOUS_BACKUP": 0,
    "SKIP_MISSING_BACKUP": 0,
    "SKIP_CONTENT_MISMATCH": 0,
    "SKIP_MARKER_COUNT": 0,
    "RESTORED": 0,
    "ERROR": 0,
}

for rel_text in sorted(backup_index):
    rel = Path(rel_text)
    backup_file = backup_index[rel_text]
    current_file = root / rel

    if rel_text in ambiguous:
        status = "SKIP_AMBIGUOUS_BACKUP"
        detail = "More than one backup maps to this relative path"
        counts[status] += 1
        rows.append((rel_text, status, detail))
        continue

    if is_keep(rel):
        status = "KEEP"
        detail = "Explicit project-document allowlist"
        counts[status] += 1
        rows.append((rel_text, status, detail))
        continue

    if not current_file.is_file():
        status = "SKIP_MISSING_CURRENT"
        detail = "Current file does not exist; no file will be created"
        counts[status] += 1
        rows.append((rel_text, status, detail))
        continue

    try:
        original = backup_file.read_bytes()
        current = current_file.read_bytes()
    except OSError as exc:
        status = "ERROR"
        detail = str(exc)
        counts[status] += 1
        rows.append((rel_text, status, detail))
        continue

    # Require exactly one marker in the appended portion.
    marker_count = current.count(marker)
    if marker_count != 1:
        status = "SKIP_MARKER_COUNT"
        detail = f"Expected exactly one V7 marker; found {marker_count}"
        counts[status] += 1
        rows.append((rel_text, status, detail))
        continue

    # Require exact original bytes at the beginning of the current file.
    # This prevents overwriting edits made after the original append.
    if not current.startswith(original):
        status = "SKIP_CONTENT_MISMATCH"
        detail = "Current file does not begin with exact backup bytes"
        counts[status] += 1
        rows.append((rel_text, status, detail))
        continue

    suffix = current[len(original):]

    # Require the marker to be in the appended suffix, not the original.
    if marker in original or suffix.count(marker) != 1:
        status = "SKIP_CONTENT_MISMATCH"
        detail = "V7 marker is not uniquely contained in appended suffix"
        counts[status] += 1
        rows.append((rel_text, status, detail))
        continue

    if mode == "APPLY":
        try:
            # Preserve existing file metadata where possible.
            shutil.copy2(backup_file, current_file)
            restored = current_file.read_bytes()

            if restored != original:
                raise RuntimeError("Post-restore byte verification failed")

            status = "RESTORED"
            detail = (
                f"Restored exact backup; sha256={sha256(restored)}"
            )
            counts[status] += 1
        except Exception as exc:
            status = "ERROR"
            detail = str(exc)
            counts[status] += 1
    else:
        status = "RESTORE"
        detail = (
            f"Verified exact backup-plus-append; "
            f"backup_sha256={sha256(original)}"
        )
        counts[status] += 1

    rows.append((rel_text, status, detail))

# Check for any expected root-level documents not represented in backup.
for required in ("README.md", "ROADMAP.md"):
    if not (root / required).is_file():
        rows.append((required, "ERROR", "Expected project document missing"))
        counts["ERROR"] += 1

with csv_path.open("w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f)
    writer.writerow(["path", "action", "detail"])
    writer.writerows(rows)

lines = [
    "V7 DOCUMENTATION SCOPE REPAIR V2",
    f"Mode: {mode}",
    f"Project: {root}",
    f"Backup: {backup_root}",
    "",
    "CLASSIFICATION / ACTION TOTALS",
]
for key, value in counts.items():
    lines.append(f"{key}: {value}")

lines.extend([
    "",
    f"Backup files indexed: {len(backup_index)}",
    f"Ambiguous backup paths: {len(ambiguous)}",
    f"CSV: {csv_path}",
    "",
    "SAFETY NOTES",
    "- Only explicit allowlist paths are retained.",
    "- No file is restored unless current bytes equal backup bytes plus the expected append.",
    "- Missing files and content conflicts are skipped.",
    "- No untracked file is created from a backup.",
    "- No Git commit or push is performed.",
])

report_path.write_text("\n".join(lines) + "\n", encoding="utf-8")

print("\n".join(lines))
print("\nPer-file results:")
for rel, status, detail in rows:
    print(f"{status:26} {rel}")
    if status in {"ERROR", "SKIP_CONTENT_MISMATCH",
                  "SKIP_MARKER_COUNT", "SKIP_AMBIGUOUS_BACKUP"}:
        print(f"  DETAIL: {detail}")

if counts["ERROR"]:
    print("\nRESULT: ERROR(S) FOUND. Review report; do not proceed blindly.")
    sys.exit(2)

if mode == "DRY-RUN":
    print("\nRESULT: DRY-RUN ONLY. No documentation was changed.")
    print("Review the report and CSV before running with --apply.")
else:
    print("\nRESULT: APPLY FINISHED.")
    print("Verify the Git diff and remaining V7 markers.")
PY

RC=$?

echo
echo "============================================================"
echo "REPAIR SCRIPT FINISHED"
echo "============================================================"
echo "Exit status: $RC"
echo "Report:      $REPORT"
echo "CSV:         $CSV"
echo "Log:         $LOG"
echo

exit "$RC"
