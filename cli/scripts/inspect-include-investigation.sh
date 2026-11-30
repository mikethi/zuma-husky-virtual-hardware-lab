#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
AUDIT="$PROJECT/resources/opentitan-google-husky/manifests/device-tree-audit-20261130-021704"
RESULT="$PROJECT/resources/opentitan-google-husky/manifests/include-investigation-20261130-023209"

echo "=== ORIGINAL INCLUDE REPORT STRUCTURE ==="
python3 - "$AUDIT/include-references.json" <<'PY'
import json
import sys

data = json.load(open(sys.argv[1], encoding="utf-8"))

print("Top-level type:", type(data).__name__)

if isinstance(data, dict):
    print("Top-level keys:", list(data.keys()))
    for key, value in data.items():
        print(f"\nKEY: {key}")
        print("TYPE:", type(value).__name__)
        if isinstance(value, list):
            print("ITEM COUNT:", len(value))
            for item in value[:3]:
                print(json.dumps(item, indent=2)[:3000])
        elif isinstance(value, dict):
            print(json.dumps(value, indent=2)[:3000])
        else:
            print(repr(value)[:1000])
elif isinstance(data, list):
    print("ITEM COUNT:", len(data))
    for item in data[:5]:
        print(json.dumps(item, indent=2)[:3000])
PY

echo
echo "=== GENERATED INVESTIGATION REPORT ==="
cat "$RESULT/REPORT.md"

echo
echo "=== GENERATED CSV SAMPLE ==="
python3 - "$RESULT/include-investigation.csv" <<'PY'
import csv
import sys

with open(sys.argv[1], newline="", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    print("Columns:", reader.fieldnames)
    for index, row in enumerate(reader):
        if index == 15:
            break
        print(row)
PY

echo
echo "=== ORIGINAL AUDIT INCLUDE COUNT ==="
python3 - "$AUDIT/include-references.json" <<'PY'
import json
import sys

data = json.load(open(sys.argv[1], encoding="utf-8"))

def count(node):
    if isinstance(node, dict):
        return sum(count(v) for v in node.values())
    if isinstance(node, list):
        return sum(count(v) for v in node)
    return 0

print("JSON list/dictionary structure inspected.")
print("Top-level entries:", len(data) if isinstance(data, (dict, list)) else "scalar")
PY

echo
echo "READ-ONLY INSPECTION COMPLETE"
