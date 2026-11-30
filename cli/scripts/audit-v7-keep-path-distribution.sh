#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
INPUT="$ROOT/cli/log/v7-documentation-correction-strict-20261130-031207/document-classification.csv"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$ROOT/cli/log/v7-keep-path-distribution-$STAMP"
LOG="$ROOT/cli/log/v7-keep-path-distribution-$STAMP.log"

mkdir -p "$OUT"

if [[ ! -f "$INPUT" ]]; then
    echo "ERROR: Classification CSV not found: $INPUT" >&2
    exit 1
fi

echo "============================================================"
echo "V7 KEEP PATH DISTRIBUTION AUDIT"
echo "============================================================"
echo "Input:  $INPUT"
echo "Output: $OUT"
echo "READ-ONLY: no documentation changes."
echo

python3 - "$INPUT" "$OUT" <<'PY' | tee "$LOG"
import csv
import sys
from pathlib import Path
from collections import Counter

source = Path(sys.argv[1])
out = Path(sys.argv[2])

with source.open(newline="", encoding="utf-8-sig") as f:
    rows = list(csv.DictReader(f))

keep = [
    r["document"].strip()
    for r in rows
    if r.get("action", "").strip().upper() == "KEEP"
]

restore = [
    r["document"].strip()
    for r in rows
    if r.get("action", "").strip().upper() == "RESTORE"
]

def show_groups(title, depth, paths):
    counts = Counter()
    for path in paths:
        parts = Path(path).parts
        prefix = "/".join(parts[:depth])
        counts[prefix] += 1

    print(f"\n=== {title} ===")
    for prefix, count in counts.most_common():
        print(f"{count:4d}  {prefix}")

for depth in (2, 3, 4, 5, 6):
    show_groups(f"KEEP: FIRST {depth} PATH COMPONENTS", depth, keep)

categories = {
    "imports": lambda p: "/imports/" in f"/{p}/",
    "staging": lambda p: ".stage-" in p,
    "opentitan-earlgrey": lambda p: "opentitan-earlgrey" in p,
    "linux-omamobile": lambda p: "linux-omamobile" in p,
    "omamobile": lambda p: "omamobile" in p,
    "husky-device-path": lambda p: "/device/husky/" in f"/{p}/",
    "project-owned-docs-candidate": lambda p: (
        p == "README.md"
        or p.startswith("docs/")
        or p.startswith("project/")
        or p == "ROADMAP.md"
    ),
}

category_rows = []
print("\n=== KEEP CATEGORY COUNTS ===")

for name, predicate in categories.items():
    matches = [p for p in keep if predicate(p)]
    category_rows.append((name, len(matches)))
    print(f"{len(matches):4d}  {name}")

    if name in (
        "staging",
        "opentitan-earlgrey",
        "husky-device-path",
        "project-owned-docs-candidate",
    ):
        for path in matches:
            print(f"       {path}")

for name, predicate in categories.items():
    matches = [p for p in keep if predicate(p)]
    safe_name = name.replace("/", "_")
    (out / f"keep-{safe_name}.txt").write_text(
        "\n".join(matches) + ("\n" if matches else ""),
        encoding="utf-8",
    )

(out / "keep-all-paths.txt").write_text(
    "\n".join(sorted(keep)) + ("\n" if keep else ""),
    encoding="utf-8",
)

(out / "restore-all-paths.txt").write_text(
    "\n".join(sorted(restore)) + ("\n" if restore else ""),
    encoding="utf-8",
)

with (out / "directory-groups.csv").open(
    "w", newline="", encoding="utf-8"
) as f:
    writer = csv.writer(f)
    writer.writerow(["depth", "directory", "document_count"])
    for depth in (2, 3, 4, 5, 6):
        counts = Counter(
            "/".join(Path(p).parts[:depth]) for p in keep
        )
        for directory, count in sorted(counts.items()):
            writer.writerow([depth, directory, count])

print("\n=== TOTALS ===")
print(f"KEEP: {len(keep)}")
print(f"RESTORE: {len(restore)}")
print(f"TOTAL: {len(rows)}")
print("\nReports written to:")
print(out)
PY

echo
echo "============================================================"
echo "PATH AUDIT COMPLETE"
echo "============================================================"
echo "Log: $LOG"
echo "Reports: $OUT"
echo "No documentation was changed."
