#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
IMPORTS="$PROJECT/resources/opentitan-google-husky/imports"
INPUT="$PROJECT/resources/opentitan-google-husky/manifests/device-tree-audit-20261130-021704/include-references.json"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$PROJECT/resources/opentitan-google-husky/manifests/include-resolution-v2-$STAMP"
LOG_DIR="$PROJECT/cli/log"
LOG="$LOG_DIR/include-resolution-v2-$STAMP.log"

mkdir -p "$LOG_DIR" "$OUT"
exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "DEVICE-TREE INCLUDE RESOLVER V2"
echo "Started: $(date --iso-8601=seconds)"
echo "Mode: READ-ONLY"
echo "============================================================"

[[ -s "$INPUT" ]] || {
    echo "ERROR: Original include report not found: $INPUT"
    exit 1
}

for repo in omarchy omamobile linux-omamobile; do
    [[ -d "$IMPORTS/$repo" ]] || {
        echo "ERROR: Missing imported repository: $IMPORTS/$repo"
        exit 1
    }
done

python3 - "$IMPORTS" "$INPUT" "$OUT" <<'PY'
import csv
import json
import os
import sys
from pathlib import Path
from collections import Counter, defaultdict

imports = Path(sys.argv[1]).resolve()
input_file = Path(sys.argv[2])
out = Path(sys.argv[3])

repos = {
    name: (imports / name).resolve()
    for name in ("omarchy", "omamobile", "linux-omamobile")
}

records = json.loads(input_file.read_text(encoding="utf-8"))

if not isinstance(records, list):
    raise SystemExit("ERROR: Expected the original JSON to contain a list.")

# Index files by repository and relative path, and by basename.
relative_indexes = {}
basename_indexes = {}

for name, root in repos.items():
    relative = set()
    basename = defaultdict(list)

    for current, dirs, files in os.walk(root, followlinks=False):
        dirs[:] = [d for d in dirs if d != ".git"]

        for filename in files:
            path = Path(current) / filename
            try:
                rel = path.relative_to(root).as_posix()
            except ValueError:
                continue

            relative.add(rel)
            basename[filename].append(rel)

    relative_indexes[name] = relative
    basename_indexes[name] = basename

print("Imported repository file indexes built.")
for name in repos:
    print(f"{name}: {len(relative_indexes[name])} files")

def safe_file(root, candidate):
    try:
        resolved = candidate.resolve(strict=True)
        return (
            resolved.is_file()
            and resolved.is_relative_to(root)
        )
    except (OSError, RuntimeError, ValueError):
        return False

def resolve_record(record):
    repo = record.get("repository", "")
    source = record.get("source_file", "")
    reference = record.get("reference", "")
    original_resolved = record.get("resolved", False)
    original_paths = record.get("resolved_paths", [])

    result = {
        "repository": repo,
        "source_file": source,
        "reference_type": record.get("reference_type", ""),
        "reference": reference,
        "original_resolved": original_resolved,
        "original_resolved_paths": ";".join(original_paths)
            if isinstance(original_paths, list) else str(original_paths),
        "classification": "",
        "matched_repository": "",
        "matched_path": "",
        "resolution_method": "",
    }

    if original_resolved:
        result["classification"] = "ORIGINAL_AUDIT_RESOLVED"
        result["matched_repository"] = repo
        result["matched_path"] = result["original_resolved_paths"]
        result["resolution_method"] = "Original audit"
        return result

    if repo not in repos:
        result["classification"] = "UNKNOWN_SOURCE_REPOSITORY"
        return result

    root = repos[repo]

    if not isinstance(reference, str) or not reference.strip():
        result["classification"] = "EMPTY_OR_INVALID_REFERENCE"
        return result

    ref = reference.strip().replace("\\", "/")

    # Absolute references are not allowed to escape the imported tree.
    ref_path = Path(ref)
    if ref_path.is_absolute():
        result["classification"] = "ABSOLUTE_REFERENCE_REQUIRES_REVIEW"
        return result

    source_path = Path(source)
    if source_path.is_absolute() or ".." in source_path.parts:
        result["classification"] = "INVALID_SOURCE_PATH"
        return result

    source_dir = root / source_path.parent

    # Search paths used by common Linux device-tree build arrangements.
    candidates = [
        ("source-relative", source_dir / ref),
        ("repository-relative", root / ref),
    ]

    if ref.startswith("dt-bindings/"):
        candidates.extend([
            ("kernel-include", root / "include" / ref),
            ("dtc-include-prefixes", root / "scripts/dtc/include-prefixes" / ref),
        ])

    if ref.startswith("include/"):
        candidates.append(("repository-include", root / ref))

    candidates.append(
        ("dtc-include-prefixes", root / "scripts/dtc/include-prefixes" / ref)
    )

    checked = set()

    for method, candidate in candidates:
        try:
            resolved_candidate = candidate.resolve(strict=False)
            key = str(resolved_candidate)
        except (OSError, RuntimeError):
            continue

        if key in checked:
            continue
        checked.add(key)

        if safe_file(root, candidate):
            rel = candidate.resolve(strict=True).relative_to(root).as_posix()
            result["classification"] = "RESOLVED_EXACT_SAME_REPOSITORY"
            result["matched_repository"] = repo
            result["matched_path"] = rel
            result["resolution_method"] = method
            return result

    # Check whether the same relative reference exists in another
    # imported repository. This is evidence of presence, not resolution.
    cross_matches = []

    for other_repo, other_root in repos.items():
        if other_repo == repo:
            continue

        for method, candidate in (
            ("source-relative", other_root / source_path.parent / ref),
            ("repository-relative", other_root / ref),
            ("kernel-include", other_root / "include" / ref),
            ("dtc-include-prefixes",
             other_root / "scripts/dtc/include-prefixes" / ref),
        ):
            if safe_file(other_root, candidate):
                rel = candidate.resolve(strict=True).relative_to(other_root).as_posix()
                cross_matches.append((other_repo, rel, method))

    if cross_matches:
        result["classification"] = "FOUND_ONLY_IN_OTHER_IMPORTED_REPOSITORY"
        result["matched_repository"] = ";".join(
            sorted({x[0] for x in cross_matches})
        )
        result["matched_path"] = ";".join(
            f"{r}:{p}" for r, p, _ in cross_matches
        )
        result["resolution_method"] = "Cross-repository candidate only"
        return result

    # Basename matches are deliberately kept separate from real resolution.
    basename = Path(ref).name
    matches = []

    for other_repo, index in basename_indexes.items():
        for rel in index.get(basename, []):
            matches.append((other_repo, rel))

    if matches:
        result["classification"] = "BASENAME_MATCH_ONLY"
        result["matched_repository"] = ";".join(
            sorted({r for r, _ in matches})
        )
        result["matched_path"] = ";".join(
            f"{r}:{p}" for r, p in matches[:50]
        )
        result["resolution_method"] = "Basename comparison only"
        return result

    result["classification"] = "NOT_FOUND_IN_IMPORTED_SOURCES"
    result["resolution_method"] = "No candidate found"
    return result

results = [resolve_record(record) for record in records]
counts = Counter(r["classification"] for r in results)

fields = [
    "repository",
    "source_file",
    "reference_type",
    "reference",
    "original_resolved",
    "original_resolved_paths",
    "classification",
    "matched_repository",
    "matched_path",
    "resolution_method",
]

csv_path = out / "include-resolution-v2.csv"

with csv_path.open("w", newline="", encoding="utf-8") as stream:
    writer = csv.DictWriter(stream, fieldnames=fields)
    writer.writeheader()
    writer.writerows(results)

summary = {
    "input": str(input_file),
    "import_roots": {k: str(v) for k, v in repos.items()},
    "total_reference_records": len(records),
    "originally_resolved": sum(
        1 for r in results if r["original_resolved"]
    ),
    "originally_unresolved": sum(
        1 for r in results if not r["original_resolved"]
    ),
    "classification_counts": dict(sorted(counts.items())),
    "limitations": [
        "Exact path candidates are checked within the source repository.",
        "Only the listed common include paths are tested.",
        "Cross-repository matches do not prove build-time resolution.",
        "Basename matches are not treated as resolved dependencies.",
        "Build-system include flags and generated files may add further paths.",
        "No imported source files were modified."
    ]
}

(out / "summary.json").write_text(
    json.dumps(summary, indent=2) + "\n",
    encoding="utf-8"
)

report = [
    "# Device-tree include resolution V2",
    "",
    f"- Input records: **{len(records)}**",
    f"- Originally resolved: **{summary['originally_resolved']}**",
    f"- Originally unresolved: **{summary['originally_unresolved']}**",
    "",
    "## Classification totals",
    "",
    "| Classification | Count |",
    "|---|---:|",
]

for name, count in sorted(counts.items()):
    report.append(f"| `{name}` | {count} |")

report += [
    "",
    "## Resolution rules",
    "",
    "1. Preserve the original audit's resolved status.",
    "2. Test source-relative paths in the same repository.",
    "3. Test repository-relative and common kernel include paths.",
    "4. Report cross-repository matches separately.",
    "5. Report basename-only matches as unverified.",
    "6. Report references absent from all imported trees separately.",
    "",
    "## Important limitations",
    "",
    "This is a static path investigation, not a device-tree compiler run.",
    "The actual build may use additional -i include paths, generated files,",
    "preprocessor definitions, symlinks, or build-specific rules.",
    "A candidate path is not proof of successful compilation.",
    "",
    "## Output files",
    "",
    "- `include-resolution-v2.csv`",
    "- `summary.json`",
]

(out / "REPORT.md").write_text("\n".join(report) + "\n", encoding="utf-8")

print()
print("=== RESOLUTION V2 SUMMARY ===")
print("Total reference records:", len(records))
print("Originally resolved:", summary["originally_resolved"])
print("Originally unresolved:", summary["originally_unresolved"])

for name, count in sorted(counts.items()):
    print(f"{name}: {count}")

print()
print("CSV:", csv_path)
print("Summary:", out / "summary.json")
print("Report:", out / "REPORT.md")
PY

echo
echo "============================================================"
echo "RESOLUTION V2 COMPLETE"
echo "Output: $OUT"
echo "Log: $LOG"
echo "No imported source files were modified."
echo "============================================================"
