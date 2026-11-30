#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

LAB="$HOME/zuma-husky-virtual-hardware-lab"
BASE="$LAB/resources/opentitan-google-husky"
V2="$BASE/manifests/include-resolution-v2-20261130-023831"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$BASE/manifests/include-resolution-v3-$STAMP"
LOG="$LAB/cli/log/include-resolution-v3-$STAMP.log"

mkdir -p "$LAB/cli/log" "$BASE/manifests" "$OUT"

exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "DEVICE-TREE INCLUDE VERIFICATION V3"
echo "Started: $(date --iso-8601=seconds)"
echo "Mode: READ-ONLY"
echo "============================================================"

for f in \
    "$V2/summary.json" \
    "$V2/include-resolution-v2.csv"
do
    if [[ ! -f "$f" ]]; then
        echo "ERROR: Missing V2 artifact: $f"
        exit 1
    fi
done

python3 - "$V2" "$OUT" <<'PY'
import csv
import json
import os
import re
import sys
from collections import Counter

v2, out = sys.argv[1:3]

with open(os.path.join(v2, "summary.json"), encoding="utf-8") as f:
    old = json.load(f)

roots = old["import_roots"]

required = {"omarchy", "omamobile", "linux-omamobile"}
if not required.issubset(roots):
    raise SystemExit("ERROR: Required repository roots missing")

for name, root in roots.items():
    if not os.path.isdir(root):
        raise SystemExit(f"ERROR: Imported repository missing: {root}")

source_csv = os.path.join(v2, "include-resolution-v2.csv")

records = []
with open(source_csv, newline="", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    expected = {
        "repository", "source_file", "reference_type",
        "reference", "original_resolved",
        "original_resolved_paths", "classification",
        "matched_repository", "matched_path",
        "resolution_method"
    }
    if not expected.issubset(reader.fieldnames or []):
        raise SystemExit("ERROR: Unexpected V2 CSV schema")
    records = list(reader)

def safe_file(root, relative):
    if not relative:
        return False

    candidate = os.path.realpath(os.path.join(root, relative))
    root_real = os.path.realpath(root)

    try:
        if os.path.commonpath([root_real, candidate]) != root_real:
            return False
    except ValueError:
        return False

    return os.path.isfile(candidate)

def is_husky_candidate(source, reference):
    text = (source + " " + reference).lower()

    patterns = (
        r"husky",
        r"zuma",
        r"gs301",
        r"tensor",
        r"pixel8",
        r"google/"
    )
    return any(re.search(p, text) for p in patterns)

classification_counts = Counter()
repository_counts = Counter()
reference_type_counts = Counter()
method_counts = Counter()

source_exists_count = 0
target_exists_count = 0
both_exists_count = 0
husky_candidates = 0
missing_sources = 0
missing_targets = 0
unsafe_paths = 0

output_csv = os.path.join(out, "include-resolution-v3.csv")

with open(output_csv, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(
        f,
        fieldnames=[
            "repository",
            "source_file",
            "reference_type",
            "reference",
            "classification",
            "matched_repository",
            "matched_path",
            "resolution_method",
            "source_exists",
            "target_exists",
            "husky_candidate",
            "verification"
        ]
    )
    writer.writeheader()

    for row in records:
        repo = row["repository"]
        source = row["source_file"]
        matched_repo = row["matched_repository"]
        matched_path = row["matched_path"]

        classification_counts[row["classification"]] += 1
        repository_counts[repo] += 1
        reference_type_counts[row["reference_type"]] += 1
        method_counts[row["resolution_method"]] += 1

        source_exists = False
        target_exists = False

        if repo in roots:
            source_exists = safe_file(roots[repo], source)

        if matched_repo in roots and matched_path:
            target_exists = safe_file(roots[matched_repo], matched_path)

        source_exists_count += int(source_exists)
        target_exists_count += int(target_exists)
        both_exists_count += int(source_exists and target_exists)

        missing_sources += int(not source_exists)
        missing_targets += int(bool(matched_path) and not target_exists)

        candidate = is_husky_candidate(source, row["reference"])
        husky_candidates += int(candidate)

        verification = (
            "SOURCE_AND_TARGET_EXIST"
            if source_exists and target_exists
            else "SOURCE_EXISTS_TARGET_MISSING"
            if source_exists and matched_path
            else "SOURCE_MISSING_TARGET_EXISTS"
            if target_exists
            else "BOTH_MISSING"
            if matched_path
            else "NO_MATCHED_TARGET"
        )

        writer.writerow({
            "repository": repo,
            "source_file": source,
            "reference_type": row["reference_type"],
            "reference": row["reference"],
            "classification": row["classification"],
            "matched_repository": matched_repo,
            "matched_path": matched_path,
            "resolution_method": row["resolution_method"],
            "source_exists": source_exists,
            "target_exists": target_exists,
            "husky_candidate": candidate,
            "verification": verification
        })

summary = {
    "input": source_csv,
    "total_records": len(records),
    "source_files_physically_present": source_exists_count,
    "matched_targets_physically_present": target_exists_count,
    "source_and_target_both_present": both_exists_count,
    "missing_source_files": missing_sources,
    "missing_matched_targets": missing_targets,
    "husky_candidate_records": husky_candidates,
    "classification_counts": dict(classification_counts),
    "repository_counts": dict(repository_counts),
    "reference_type_counts": dict(reference_type_counts),
    "resolution_method_counts": dict(method_counts),
    "import_roots": roots,
    "limitations": [
        "Physical existence does not prove compiler compatibility.",
        "Husky candidate classification is lexical triage only.",
        "Conditional and generated dependencies require build-system analysis.",
        "No device-tree compilation was performed.",
        "No imported source files were modified."
    ]
}

with open(os.path.join(out, "summary.json"), "w", encoding="utf-8") as f:
    json.dump(summary, f, indent=2)
    f.write("\n")

report = [
    "# Device-tree include verification V3",
    "",
    f"- Total records: **{len(records)}**",
    f"- Source files physically present: **{source_exists_count}**",
    f"- Matched targets physically present: **{target_exists_count}**",
    f"- Both source and target present: **{both_exists_count}**",
    f"- Missing source files: **{missing_sources}**",
    f"- Missing matched targets: **{missing_targets}**",
    f"- Husky candidate records: **{husky_candidates}**",
    "",
    "## Classification totals",
    ""
]

for name, count in sorted(classification_counts.items()):
    report.append(f"- `{name}`: {count}")

report += ["", "## Repository totals", ""]

for name, count in sorted(repository_counts.items()):
    report.append(f"- `{name}`: {count}")

report += [
    "",
    "## Reference type totals",
    ""
]

for name, count in sorted(reference_type_counts.items()):
    report.append(f"- `{name}`: {count}")

report += [
    "",
    "## Verification limitations",
    "",
    "- File existence does not establish valid preprocessing.",
    "- Husky candidates require manual/source-tree confirmation.",
    "- Build include flags and generated dependencies remain unverified.",
    "- This audit does not claim successful DTS compilation.",
    "- Imported source files were not modified.",
    ""
]

with open(os.path.join(out, "REPORT.md"), "w", encoding="utf-8") as f:
    f.write("\n".join(report))

print("=== V3 VERIFICATION SUMMARY ===")
for key in (
    "total_records",
    "source_files_physically_present",
    "matched_targets_physically_present",
    "source_and_target_both_present",
    "missing_source_files",
    "missing_matched_targets",
    "husky_candidate_records"
):
    print(f"{key}: {summary[key]}")

print()
print("=== CLASSIFICATIONS ===")
for key, value in sorted(classification_counts.items()):
    print(f"{key}: {value}")

print()
print("=== OUTPUT FILES ===")
for name in ("include-resolution-v3.csv", "summary.json", "REPORT.md"):
    print(os.path.join(out, name))

PY

echo
echo "=== OUTPUT CHECKSUMS ==="
sha256sum \
    "$OUT/include-resolution-v3.csv" \
    "$OUT/summary.json" \
    "$OUT/REPORT.md"

echo
echo "============================================================"
echo "V3 VERIFICATION COMPLETE"
echo "Output: $OUT"
echo "Log: $LOG"
echo "Imported source files were not modified."
echo "============================================================"
