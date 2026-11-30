#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

LAB="$HOME/zuma-husky-virtual-hardware-lab"
BASE="$LAB/resources/opentitan-google-husky"
V4="$BASE/manifests/husky-dependency-v4-20261130-025059"

STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$LAB/cli/log/husky-candidates-v5-$STAMP.log"

mkdir -p "$LAB/cli/log"
exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "HUSKY CANDIDATE INSPECTION V5"
echo "Started: $(date --iso-8601=seconds)"
echo "Mode: READ-ONLY"
echo "============================================================"

CANDIDATES="$V4/husky-dependency-candidates.csv"
INVENTORY="$V4/google-device-tree-inventory.csv"
SUMMARY="$V4/summary.json"

for f in "$CANDIDATES" "$INVENTORY" "$SUMMARY"; do
    if [[ ! -f "$f" ]]; then
        echo "ERROR: Missing V4 artifact: $f"
        exit 1
    fi
done

python3 - "$CANDIDATES" "$INVENTORY" "$SUMMARY" <<'PY'
import csv
import json
import os
import re
import sys

candidate_csv, inventory_csv, summary_json = sys.argv[1:4]

with open(summary_json, encoding="utf-8") as f:
    summary = json.load(f)

roots = summary["import_roots"]

with open(inventory_csv, newline="", encoding="utf-8") as f:
    inventory = list(csv.DictReader(f))

with open(candidate_csv, newline="", encoding="utf-8") as f:
    candidates = list(csv.DictReader(f))

def show_inventory(category):
    selected = [
        x for x in inventory
        if x["category"] == category
    ]

    print(f"\n=== {category}: {len(selected)} FILES ===")

    for item in selected:
        print(
            f"[{item['repository']}] "
            f"{item['file']}"
        )

def show_edges(category):
    selected = [
        x for x in candidates
        if x["candidate_category"] == category
    ]

    print(f"\n=== {category}: {len(selected)} EDGES ===")

    for item in selected:
        print(f"\nRepository: {item['repository']}")
        print(f"Source:     {item['source_file']}")
        print(f"Reference:  {item['reference']}")
        print(f"Target:     {item['matched_repository']}:{item['matched_path']}")
        print(f"Method:     {item['resolution_method']}")
        print(f"Verified:   {item['verification']}")

show_inventory("DIRECT_HUSKY_ZUMA")
show_edges("DIRECT_HUSKY_ZUMA")

show_inventory("GOOGLE_TENSOR")

# Find actual Husky configuration files in imported Omamobile.
root = roots.get("omamobile")

print("\n=== IMPORTED OMAMOBILE HUSKY CONFIGURATION ===")

if not root or not os.path.isdir(root):
    print("Omamobile import root unavailable.")
else:
    config_files = []

    for current, dirs, files in os.walk(root):
        dirs[:] = [
            d for d in dirs
            if d not in {".git", "out", "build"}
        ]

        relative_dir = os.path.relpath(current, root)

        if "husky" not in relative_dir.lower():
            continue

        for filename in files:
            if (
                filename.endswith((".conf", ".config", ".mk"))
                or filename in {"Makefile", "Kconfig"}
            ):
                config_files.append(
                    os.path.join(current, filename)
                )

    if not config_files:
        print("No Husky configuration files found.")
    else:
        for path in sorted(config_files):
            print(f"\n--- {os.path.relpath(path, root)} ---")

            try:
                with open(path, encoding="utf-8", errors="replace") as f:
                    lines = f.readlines()
            except OSError as exc:
                print(f"READ ERROR: {exc}")
                continue

            matches = [
                (i, line.rstrip())
                for i, line in enumerate(lines, 1)
                if re.search(
                    r"husky|zuma|dtb|dtbo|device.tree|dts|"
                    r"kernel|defconfig|arch",
                    line,
                    re.I
                )
            ]

            if not matches:
                print("No relevant configuration lines.")
            else:
                for number, line in matches[:100]:
                    print(f"{number}: {line}")

print("\n=== V5 INSPECTION COUNTS ===")
print(f"Direct inventory files: {sum(x['category'] == 'DIRECT_HUSKY_ZUMA' for x in inventory)}")
print(f"Direct candidate edges: {sum(x['candidate_category'] == 'DIRECT_HUSKY_ZUMA' for x in candidates)}")
print(f"Google/Tensor inventory: {sum(x['category'] == 'GOOGLE_TENSOR' for x in inventory)}")
print(f"Google/Tensor edges: {sum(x['candidate_category'] == 'GOOGLE_TENSOR' for x in candidates)}")

PY

echo
echo "============================================================"
echo "V5 INSPECTION COMPLETE"
echo "Log: $LOG"
echo "No imported source files modified."
echo "============================================================"
