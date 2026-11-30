#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
BACKUP="$ROOT/cli/log/doc-append-backup-v7-20261130-030509"
CLASS_DIR="$ROOT/cli/log/v7-documentation-correction-strict-20261130-031207"
CLASS_CSV="$CLASS_DIR/document-classification.csv"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$ROOT/cli/log/v7-keep-keyword-audit-$STAMP"
LOG="$ROOT/cli/log/v7-keep-keyword-audit-$STAMP.log"

mkdir -p "$OUT"

echo "============================================================"
echo "V7 KEEP CLASSIFICATION KEYWORD AUDIT"
echo "============================================================"
echo "Project: $ROOT"
echo "Backup:  $BACKUP"
echo "Input:   $CLASS_CSV"
echo "Output:  $OUT"
echo
echo "READ-ONLY: no source or documentation changes."
echo "No restore, commit, push, build, flash, or reboot."
echo

if [[ ! -f "$CLASS_CSV" ]]; then
    echo "ERROR: Classification CSV not found."
    exit 1
fi

if [[ ! -d "$BACKUP" ]]; then
    echo "ERROR: Original-document backup directory not found."
    exit 1
fi

python3 - "$ROOT" "$BACKUP" "$CLASS_CSV" "$OUT" <<'PY' | tee "$LOG"
import csv
import re
import sys
from pathlib import Path
from collections import Counter, defaultdict

root = Path(sys.argv[1])
backup = Path(sys.argv[2])
classification_csv = Path(sys.argv[3])
out = Path(sys.argv[4])

# These are the keyword families used by the strict classification policy.
patterns = [
    ("husky", re.compile(r"husky", re.I)),
    ("zuma", re.compile(r"zuma", re.I)),
    ("google,zuma-husky", re.compile(r"google,zuma-husky", re.I)),
    ("pixel-8-pro", re.compile(r"pixel[\s_-]*8[\s_-]*pro", re.I)),
    ("zuma-husky", re.compile(r"zuma-husky", re.I)),
    ("device/husky", re.compile(r"device/husky", re.I)),
    ("omamobile-device-husky",
     re.compile(r"omamobile-device-husky", re.I)),
]

with classification_csv.open(
    newline="", encoding="utf-8-sig"
) as f:
    rows = list(csv.DictReader(f))

keep_rows = [
    row for row in rows
    if row.get("action", "").strip().upper() == "KEEP"
]

def resolve_backup(document):
    rel = Path(document)

    direct = backup / rel
    if direct.is_file():
        return direct

    # Some backup implementations place files under an extra wrapper
    # directory. Match the complete relative path suffix, not basename alone.
    candidates = []
    for candidate in backup.rglob(rel.name):
        if not candidate.is_file():
            continue
        parts = candidate.parts
        rel_parts = rel.parts
        if len(parts) >= len(rel_parts) and parts[-len(rel_parts):] == rel_parts:
            candidates.append(candidate)

    if len(candidates) == 1:
        return candidates[0]
    if len(candidates) > 1:
        return None

    return None

details = []
unresolved = []
directory_counts = Counter()
keyword_counts = Counter()
directory_keywords = defaultdict(Counter)

for row in keep_rows:
    document = row.get("document", "").strip()
    original = resolve_backup(document)

    if original is None:
        unresolved.append({
            "document": document,
            "reason": "Original backup path missing or ambiguous",
        })
        continue

    try:
        content = original.read_text(encoding="utf-8", errors="replace")
    except OSError as exc:
        unresolved.append({
            "document": document,
            "reason": f"Could not read backup: {exc}",
        })
        continue

    matches = []
    excerpts = {}

    for label, pattern in patterns:
        found = list(pattern.finditer(content))
        if found:
            matches.append(label)
            excerpts[label] = [
                content[max(0, m.start()-70):min(len(content), m.end()+100)]
                .replace("\n", " ")
                .replace("\r", " ")
                for m in found[:3]
            ]
            keyword_counts[label] += len(found)

    parts = Path(document).parts
    directory = "/".join(parts[:2]) if len(parts) > 1 else "(project root)"
    directory_counts[directory] += 1

    for label in matches:
        directory_keywords[directory][label] += 1

    details.append({
        "document": document,
        "directory_group": directory,
        "backup_file": str(original.relative_to(backup)),
        "matched_keywords": ";".join(matches) if matches else "(none)",
        "match_count": sum(
            len(list(pattern.finditer(content)))
            for _, pattern in patterns
        ),
        "original_reason": row.get("reason", ""),
        "sample_matches": " || ".join(
            f"{label}: {' / '.join(excerpts[label])}"
            for label in matches
        ),
    })

detail_path = out / "keep-keyword-details.csv"
with detail_path.open("w", newline="", encoding="utf-8") as f:
    fields = [
        "document", "directory_group", "backup_file",
        "matched_keywords", "match_count",
        "original_reason", "sample_matches",
    ]
    writer = csv.DictWriter(f, fieldnames=fields)
    writer.writeheader()
    writer.writerows(details)

unresolved_path = out / "unresolved-originals.csv"
with unresolved_path.open("w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=["document", "reason"])
    writer.writeheader()
    writer.writerows(unresolved)

summary_path = out / "directory-summary.txt"
with summary_path.open("w", encoding="utf-8") as f:
    f.write("V7 KEEP CLASSIFICATION AUDIT\n")
    f.write("============================\n\n")
    f.write(f"KEEP entries in input: {len(keep_rows)}\n")
    f.write(f"Originals successfully inspected: {len(details)}\n")
    f.write(f"Missing/ambiguous/unreadable originals: {len(unresolved)}\n\n")

    f.write("DIRECTORY GROUPS\n")
    f.write("----------------\n")
    for directory, count in sorted(
        directory_counts.items(),
        key=lambda item: (-item[1], item[0])
    ):
        f.write(f"\n{directory}: {count}\n")
        for keyword, count_for_keyword in sorted(
            directory_keywords[directory].items()
        ):
            f.write(f"  {keyword}: {count_for_keyword} occurrences\n")

    f.write("\nKEYWORD TOTALS ACROSS ORIGINALS\n")
    f.write("-------------------------------\n")
    for keyword, count in sorted(keyword_counts.items()):
        f.write(f"{keyword}: {count}\n")

    f.write("\nUNRESOLVED ORIGINALS\n")
    f.write("--------------------\n")
    for item in unresolved:
        f.write(f"{item['document']} :: {item['reason']}\n")

print(f"KEEP entries: {len(keep_rows)}")
print(f"Originals inspected: {len(details)}")
print(f"Unresolved originals: {len(unresolved)}")
print()
print("=== DIRECTORY GROUPS ===")
for directory, count in sorted(
    directory_counts.items(),
    key=lambda item: (-item[1], item[0])
):
    print(f"{count:4d}  {directory}")

print()
print("=== KEYWORD TOTALS IN ORIGINAL DOCUMENTS ===")
for keyword, count in sorted(keyword_counts.items()):
    print(f"{keyword:24s} {count}")

print()
print("=== UNRESOLVED ORIGINALS ===")
for item in unresolved[:50]:
    print(f"{item['document']} :: {item['reason']}")
if len(unresolved) > 50:
    print(f"... plus {len(unresolved)-50} more")

print()
print("Reports:")
print(detail_path)
print(summary_path)
print(unresolved_path)
PY

echo
echo "============================================================"
echo "AUDIT COMPLETE"
echo "============================================================"
echo "Log: $LOG"
echo "Reports: $OUT"
echo
echo "No files were restored or modified."
