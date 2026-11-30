#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

LAB="$HOME/zuma-husky-virtual-hardware-lab"
BASE="$LAB/resources/opentitan-google-husky"
V3="$BASE/manifests/include-resolution-v3-20261130-024832"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$BASE/manifests/husky-dependency-v4-$STAMP"
LOG="$LAB/cli/log/husky-dependency-v4-$STAMP.log"

mkdir -p "$LAB/cli/log" "$OUT"
exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "HUSKY DEPENDENCY ISOLATION V4"
echo "Started: $(date --iso-8601=seconds)"
echo "Mode: READ-ONLY"
echo "============================================================"

INPUT="$V3/include-resolution-v3.csv"
SUMMARY="$V3/summary.json"

if [[ ! -f "$INPUT" || ! -f "$SUMMARY" ]]; then
    echo "ERROR: V3 input artifacts missing."
    exit 1
fi

python3 - "$INPUT" "$SUMMARY" "$OUT" <<'PY'
import csv
import json
import os
import re
import sys
from collections import Counter

input_csv, summary_json, out = sys.argv[1:4]

with open(summary_json, encoding="utf-8") as f:
    previous = json.load(f)

roots = previous["import_roots"]

patterns = {
    "husky": re.compile(r"husky", re.I),
    "zuma": re.compile(r"zuma", re.I),
    "gs301": re.compile(r"gs301", re.I),
    "tensor": re.compile(r"tensor", re.I),
    "pixel8": re.compile(r"pixel.?8", re.I),
    "google": re.compile(r"google", re.I),
    "arm64": re.compile(r"arm64", re.I),
}

def reasons(value):
    return [
        name for name, pattern in patterns.items()
        if pattern.search(value)
    ]

candidates = []
candidate_counts = Counter()
method_counts = Counter()

with open(input_csv, newline="", encoding="utf-8") as f:
    reader = csv.DictReader(f)

    for row in reader:
        source = row["source_file"]
        reference = row["reference"]
        target = row["matched_path"]
        repo = row["repository"]

        source_reasons = reasons(source)
        reference_reasons = reasons(reference)
        target_reasons = reasons(target)

        all_reasons = sorted(set(
            source_reasons +
            reference_reasons +
            target_reasons
        ))

        if not all_reasons:
            continue

        candidate_counts[repo] += 1
        method_counts[row["resolution_method"]] += 1

        if "husky" in all_reasons or "zuma" in all_reasons:
            category = "DIRECT_HUSKY_ZUMA"
        elif (
            "google" in all_reasons or
            "tensor" in all_reasons or
            "gs301" in all_reasons
        ):
            category = "GOOGLE_TENSOR"
        else:
            category = "PIXEL_ARM64"

        candidates.append({
            **row,
            "source_relevance": ";".join(source_reasons),
            "reference_relevance": ";".join(reference_reasons),
            "target_relevance": ";".join(target_reasons),
            "relevance_reasons": ";".join(all_reasons),
            "candidate_category": category
        })

candidate_csv = os.path.join(
    out, "husky-dependency-candidates.csv"
)

# Preserve every original V3 field, including
# husky_candidate and verification.
fields = [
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
    "verification",
    "source_relevance",
    "reference_relevance",
    "target_relevance",
    "relevance_reasons",
    "candidate_category"
]

with open(candidate_csv, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=fields)
    writer.writeheader()
    writer.writerows(candidates)

# Independently inventory relevant DTS/DTSI/overlay files.
inventory = []
inventory_counts = Counter()

device_tree_pattern = re.compile(r"\.(dts|dtsi|dtso)$", re.I)

for repo, root in roots.items():
    for current, dirs, files in os.walk(root, followlinks=False):
        dirs[:] = sorted(
            d for d in dirs
            if d not in {".git", "out", "build"}
        )

        for filename in files:
            if not device_tree_pattern.search(filename):
                continue

            absolute = os.path.join(current, filename)
            relative = os.path.relpath(absolute, root)
            matches = reasons(relative)

            if not matches:
                continue

            if "husky" in matches or "zuma" in matches:
                category = "DIRECT_HUSKY_ZUMA"
            elif (
                "google" in matches or
                "tensor" in matches or
                "gs301" in matches
            ):
                category = "GOOGLE_TENSOR"
            else:
                category = "PIXEL_ARM64"

            inventory.append({
                "repository": repo,
                "file": relative,
                "category": category,
                "relevance_reasons": ";".join(matches),
                "file_exists": os.path.isfile(absolute)
            })

            inventory_counts[repo] += 1

inventory.sort(key=lambda x: (
    x["repository"], x["category"], x["file"]
))

inventory_csv = os.path.join(
    out, "google-device-tree-inventory.csv"
)

with open(inventory_csv, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(
        f,
        fieldnames=[
            "repository",
            "file",
            "category",
            "relevance_reasons",
            "file_exists"
        ]
    )
    writer.writeheader()
    writer.writerows(inventory)

category_counts = Counter(
    item["candidate_category"] for item in candidates
)

inventory_category_counts = Counter(
    item["category"] for item in inventory
)

summary = {
    "input": input_csv,
    "total_candidate_edges": len(candidates),
    "candidate_counts_by_repository": dict(candidate_counts),
    "candidate_counts_by_category": dict(category_counts),
    "candidate_counts_by_resolution_method": dict(method_counts),
    "device_tree_inventory_count": len(inventory),
    "inventory_counts_by_repository": dict(inventory_counts),
    "inventory_counts_by_category": dict(inventory_category_counts),
    "import_roots": roots,
    "limitations": [
        "Lexical matches are candidates, not confirmed dependencies.",
        "Google and Tensor matches may include unrelated devices.",
        "DTS/DTSI inventory does not establish build selection.",
        "Conditional includes require preprocessing analysis.",
        "No device-tree compilation was performed.",
        "Imported source files were not modified."
    ]
}

with open(os.path.join(out, "summary.json"), "w",
          encoding="utf-8") as f:
    json.dump(summary, f, indent=2)
    f.write("\n")

report = [
    "# Husky dependency isolation V4",
    "",
    f"- Candidate dependency edges: **{len(candidates)}**",
    f"- Device-tree inventory files: **{len(inventory)}**",
    "",
    "## Candidate categories",
    ""
]

for name, count in sorted(category_counts.items()):
    report.append(f"- `{name}`: {count}")

report += ["", "## Candidate repositories", ""]

for name, count in sorted(candidate_counts.items()):
    report.append(f"- `{name}`: {count}")

report += ["", "## Device-tree inventory categories", ""]

for name, count in sorted(inventory_category_counts.items()):
    report.append(f"- `{name}`: {count}")

report += [
    "",
    "## Interpretation",
    "",
    "These records are a relevance-filtered investigation set.",
    "They are not yet a verified Husky build dependency graph.",
    "",
    "The next stage must establish actual DTS/DTSI include chains,",
    "Google device-tree selection, build configuration and compiler",
    "include paths before claiming dependency completeness.",
    "",
    "No imported source files were modified.",
    ""
]

with open(os.path.join(out, "REPORT.md"), "w",
          encoding="utf-8") as f:
    f.write("\n".join(report))

print("=== V4 SUMMARY ===")

for key in (
    "total_candidate_edges",
    "candidate_counts_by_repository",
    "candidate_counts_by_category",
    "candidate_counts_by_resolution_method",
    "device_tree_inventory_count",
    "inventory_counts_by_repository",
    "inventory_counts_by_category"
):
    print(f"{key}: {summary[key]}")

print()
print("=== OUTPUT FILES ===")

for name in (
    "husky-dependency-candidates.csv",
    "google-device-tree-inventory.csv",
    "summary.json",
    "REPORT.md"
):
    print(os.path.join(out, name))

PY

echo
echo "=== CHECKSUMS ==="
sha256sum "$OUT"/*.csv "$OUT"/*.json "$OUT"/*.md

echo
echo "============================================================"
echo "V4 COMPLETE"
echo "Output: $OUT"
echo "Log: $LOG"
echo "No imported source files modified."
echo "============================================================"
