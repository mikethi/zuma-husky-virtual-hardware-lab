#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
AUDIT="$PROJECT/resources/opentitan-google-husky/manifests/device-tree-audit-20261130-021704"
IMPORTS="$PROJECT/resources/opentitan-google-husky/imports"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$PROJECT/resources/opentitan-google-husky/manifests/include-investigation-$STAMP"
LOG_DIR="$PROJECT/cli/log"
LOG="$LOG_DIR/include-investigation-$STAMP.log"

mkdir -p "$LOG_DIR" "$OUT"
exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "DEVICE-TREE INCLUDE INVESTIGATION"
echo "Started: $(date --iso-8601=seconds)"
echo "Mode: READ-ONLY SOURCE INVESTIGATION"
echo "============================================================"

for source in omarchy omamobile linux-omamobile; do
    [[ -d "$IMPORTS/$source" ]] || {
        echo "ERROR: Missing imported source: $IMPORTS/$source"
        exit 1
    }
done

INCLUDES="$AUDIT/include-references.json"
[[ -s "$INCLUDES" ]] || {
    echo "ERROR: Missing include-reference report: $INCLUDES"
    exit 1
}

[[ -s "$AUDIT/device-tree-inventory.csv" ]] || {
    echo "ERROR: Missing device-tree inventory CSV."
    exit 1
}

echo "Input report: $INCLUDES"
echo "Imported roots: $IMPORTS"
echo "Output: $OUT"

python3 - "$IMPORTS" "$INCLUDES" "$OUT" <<'PY'
import csv
import json
import os
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

imports = Path(sys.argv[1]).resolve()
input_json = Path(sys.argv[2])
out = Path(sys.argv[3])
data = json.loads(input_json.read_text(encoding="utf-8"))

roots = {
    name: imports / name
    for name in ("omarchy", "omamobile", "linux-omamobile")
}

# Build a read-only index of imported files.
basename_index = defaultdict(list)
relative_index = defaultdict(list)
all_files = []

for repo, root in roots.items():
    for current, dirs, files in os.walk(root):
        dirs[:] = [d for d in dirs if d != ".git"]
        for filename in files:
            path = Path(current) / filename
            try:
                rel = path.relative_to(root).as_posix()
            except ValueError:
                continue
            basename_index[filename].append((repo, rel))
            relative_index[rel].append((repo, rel))
            all_files.append((repo, rel))

print(f"Indexed imported files: {len(all_files)}")

# Collect include-like values from the existing JSON without assuming
# a single fixed JSON schema.
records = []
seen = set()

include_key = re.compile(
    r"(include|reference|dependency|header|target)",
    re.IGNORECASE
)
source_key = re.compile(
    r"(source|origin|from|file|path|dtb|dts)",
    re.IGNORECASE
)

def walk(node, context=None):
    context = context or {}

    if isinstance(node, dict):
        next_context = dict(context)

        for key, value in node.items():
            if source_key.search(str(key)) and isinstance(value, str):
                next_context[str(key)] = value

        for key, value in node.items():
            if isinstance(value, str) and include_key.search(str(key)):
                add_candidate(value, next_context, str(key))
            else:
                walk(value, next_context)

    elif isinstance(node, list):
        for item in node:
            walk(item, context)

def add_candidate(value, context, key):
    value = value.strip()
    if not value:
        return

    normalized = value.replace("\\", "/")
    normalized = re.sub(r"^\./", "", normalized)

    source_values = [
        str(v) for k, v in context.items()
        if source_key.search(k)
    ]
    source = source_values[0] if source_values else ""

    identity = (source, normalized, key)
    if identity in seen:
        return
    seen.add(identity)

    records.append({
        "source": source,
        "include": normalized,
        "field": key,
    })

walk(data)

# Fallback for reports that store include references as strings in arrays
# or use unusual field names. Only use this when no keyed entries were found.
if not records:
    def collect_strings(node, parent_key=""):
        if isinstance(node, dict):
            for key, value in node.items():
                collect_strings(value, str(key))
        elif isinstance(node, list):
            for value in node:
                collect_strings(value, parent_key)
        elif isinstance(node, str):
            value = node.strip()
            if (
                "/" in value
                and (
                    parent_key.lower().find("include") >= 0
                    or value.endswith((".h", ".dtsi", ".dts", ".dtso"))
                )
            ):
                add_candidate(value, {}, parent_key)

    collect_strings(data)

def classify(ref):
    value = ref["include"]
    normalized = value.lstrip("/")
    source = ref["source"]

    # Direct relative path resolution from the source file's directory.
    if source:
        for repo, root in roots.items():
            source_path = Path(source)
            if source_path.is_absolute():
                try:
                    source_rel = source_path.relative_to(root)
                    candidate = (root / source_rel.parent / normalized).resolve()
                    if candidate.is_file() and candidate.is_relative_to(root):
                        return "RESOLVED_RELATIVE_PATH", repo, candidate.relative_to(root).as_posix()
                except (ValueError, OSError):
                    pass

    # Exact relative path anywhere in imported roots.
    exact = relative_index.get(normalized, [])
    if exact:
        repos = sorted({repo for repo, _ in exact})
        return "RESOLVED_EXACT_IMPORTED_PATH", ";".join(repos), normalized

    # Search by basename only. This is a candidate, not proof that the
    # include directive resolves to this file.
    basename = Path(normalized).name
    basename_matches = basename_index.get(basename, [])

    if len(basename_matches) == 1:
        repo, rel = basename_matches[0]
        return "POSSIBLE_BASENAME_MATCH", repo, rel

    if len(basename_matches) > 1:
        repos = sorted({repo for repo, _ in basename_matches})
        return "AMBIGUOUS_BASENAME_MATCH", ";".join(repos), ";".join(
            f"{repo}:{rel}" for repo, rel in basename_matches[:20]
        )

    lower = normalized.lower()

    generated_patterns = (
        "generated/", "gen/", "build/", "out/", "include/generated/",
        "autoconf.h", "version.h", "utsrelease.h",
    )
    if any(token in lower for token in generated_patterns):
        return "LIKELY_GENERATED_OR_BUILD_OUTPUT", "", ""

    external_patterns = (
        "include/linux/", "include/uapi/", "include/dt-bindings/",
        "include/asm-", "arch/", "scripts/dtc/",
        "compiler-gcc", "linux/", "asm/",
    )
    if lower.startswith(external_patterns):
        return "LIKELY_EXTERNAL_KERNEL_DEPENDENCY", "", ""

    if lower.startswith(("/usr/include/", "/usr/src/", "system/")):
        return "LIKELY_EXTERNAL_SYSTEM_DEPENDENCY", "", ""

    return "NOT_FOUND_IN_IMPORTED_TREES", "", ""

classified = []
counts = Counter()

for ref in records:
    category, repo, match = classify(ref)
    row = {
        **ref,
        "classification": category,
        "matched_repository": repo,
        "matched_path_or_candidates": match,
    }
    classified.append(row)
    counts[category] += 1

csv_path = out / "include-investigation.csv"
fields = [
    "source", "include", "field", "classification",
    "matched_repository", "matched_path_or_candidates",
]

with csv_path.open("w", newline="", encoding="utf-8") as stream:
    writer = csv.DictWriter(stream, fieldnames=fields, extrasaction="ignore")
    writer.writeheader()
    writer.writerows(classified)

summary = {
    "input_report": str(input_json),
    "import_roots": {k: str(v) for k, v in roots.items()},
    "indexed_imported_files": len(all_files),
    "include_candidates_extracted": len(records),
    "classification_counts": dict(sorted(counts.items())),
    "interpretation": (
        "Basename matches are candidates only. They do not prove that a "
        "compiler or device-tree preprocessor resolves the include."
    ),
}

(out / "summary.json").write_text(
    json.dumps(summary, indent=2) + "\n",
    encoding="utf-8"
)

report = [
    "# Device-tree include investigation",
    "",
    f"- Input: `{input_json}`",
    f"- Imported files indexed: **{len(all_files)}**",
    f"- Include candidates extracted: **{len(records)}**",
    "",
    "## Classification results",
    "",
    "| Classification | Count |",
    "|---|---:|",
]

for category, count in sorted(counts.items()):
    report.append(f"| `{category}` | {count} |")

report += [
    "",
    "## Interpretation and limitations",
    "",
    "- Exact imported-path matches are located in the imported trees.",
    "- Relative-path matches are candidate resolutions from the source directory.",
    "- Basename matches are not proof of actual include resolution.",
    "- Ambiguous matches require manual review.",
    "- External and generated classifications are heuristic classifications.",
    "- Not-found means no matching file was found in the three imported trees.",
    "- This report does not prove that an include is missing from the full kernel build environment.",
    "- No source files were modified.",
    "",
    "## Files",
    "",
    "- `include-investigation.csv` — per-reference results",
    "- `summary.json` — machine-readable totals",
]

(out / "REPORT.md").write_text("\n".join(report) + "\n", encoding="utf-8")

print()
print("=== INCLUDE INVESTIGATION SUMMARY ===")
print(f"Extracted include candidates: {len(records)}")
for category, count in sorted(counts.items()):
    print(f"{category}: {count}")
print()
print(f"CSV: {csv_path}")
print(f"Summary: {out / 'summary.json'}")
print(f"Report: {out / 'REPORT.md'}")
PY

echo
echo "=== Investigation finished ==="
echo "Output directory: $OUT"
echo "Log: $LOG"
echo "No imported source files were modified."
