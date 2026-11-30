#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
TARGET="$PROJECT/resources/opentitan-google-husky"
IMPORTS="$TARGET/imports"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$TARGET/manifests/device-tree-audit-$STAMP"
LOG="$PROJECT/cli/log/device-tree-audit-$STAMP.log"

mkdir -p "$PROJECT/cli/log"

log() {
    printf '[%s] %s\n' "$(date '+%F %T %z')" "$*"
}

main() {
    log "IMPORTED DEVICE-TREE CROSS-REPOSITORY AUDIT"
    log "Input:  $IMPORTS"
    log "Output: $OUT"
    log "Mode:   READ-ONLY SOURCE AUDIT"
    log "No original repositories will be accessed."
    log "No imported source files will be modified."

    [[ -d "$IMPORTS/omarchy" ]] || {
        log "ERROR: Missing imported Omarchy."
        return 1
    }
    [[ -d "$IMPORTS/omamobile" ]] || {
        log "ERROR: Missing imported Omamobile."
        return 1
    }
    [[ -d "$IMPORTS/linux-omamobile" ]] || {
        log "ERROR: Missing imported Linux Omamobile."
        return 1
    }

    [[ ! -e "$OUT" ]] || {
        log "ERROR: Output already exists: $OUT"
        return 1
    }

    mkdir -p "$OUT"

    python3 - "$IMPORTS" "$OUT" <<'PY'
import csv
import hashlib
import json
import os
import re
import sys
from collections import defaultdict
from pathlib import Path

imports = Path(sys.argv[1]).resolve()
out = Path(sys.argv[2]).resolve()

repositories = [
    "omarchy",
    "omamobile",
    "linux-omamobile",
]

extensions = {".dts", ".dtsi", ".dtso"}

include_re = re.compile(
    r'^\s*#\s*include\s*[<"]([^">]+)[">]',
    re.MULTILINE
)

compatible_re = re.compile(
    r'compatible\s*=\s*((?:"(?:\\.|[^"\\])*"\s*,?\s*)+);',
    re.MULTILINE
)

def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()

def extract_strings(match_text):
    return re.findall(r'"((?:\\.|[^"\\])*)"', match_text)

records = []
by_repo = {}
by_relative_path = defaultdict(list)
by_basename = defaultdict(list)
by_hash = defaultdict(list)
reference_records = []

for repo in repositories:
    root = imports / repo
    if not root.is_dir():
        raise SystemExit(f"Missing import directory: {root}")

    repo_records = []
    for current, dirs, files in os.walk(root, followlinks=False):
        dirs[:] = sorted(d for d in dirs if d != ".git")

        for filename in sorted(files):
            path = Path(current) / filename

            if path.suffix.lower() not in extensions:
                continue

            if path.is_symlink() or not path.is_file():
                continue

            relative = path.relative_to(root).as_posix()
            digest = sha256(path)
            size = path.stat().st_size

            try:
                content = path.read_text(
                    encoding="utf-8",
                    errors="replace"
                )
            except OSError as error:
                content = ""
                read_error = str(error)
            else:
                read_error = None

            includes = include_re.findall(content)
            compatible_values = []

            for match in compatible_re.findall(content):
                compatible_values.extend(extract_strings(match))

            record = {
                "repository": repo,
                "path": relative,
                "basename": path.name,
                "extension": path.suffix.lower(),
                "size_bytes": size,
                "sha256": digest,
                "includes": includes,
                "compatible": sorted(set(compatible_values)),
                "read_error": read_error,
            }

            records.append(record)
            repo_records.append(record)
            by_relative_path[relative].append(record)
            by_basename[path.name].append(record)
            by_hash[digest].append(record)

            for include in includes:
                reference_records.append({
                    "repository": repo,
                    "source_file": relative,
                    "reference_type": "include",
                    "reference": include,
                })

    by_repo[repo] = repo_records

# Compare files sharing an exact relative path.
path_comparisons = []
for relative, group in sorted(by_relative_path.items()):
    repos_present = sorted({r["repository"] for r in group})
    hashes = sorted({r["sha256"] for r in group})

    path_comparisons.append({
        "path": relative,
        "repositories": repos_present,
        "repository_count": len(repos_present),
        "identical_content": len(hashes) == 1,
        "hashes": hashes,
        "files": [
            {
                "repository": r["repository"],
                "sha256": r["sha256"],
                "size_bytes": r["size_bytes"],
            }
            for r in group
        ],
    })

# Compare same basenames even when directory paths differ.
basename_comparisons = []
for basename, group in sorted(by_basename.items()):
    repos_present = sorted({r["repository"] for r in group})
    hashes = sorted({r["sha256"] for r in group})

    if len(repos_present) > 1:
        basename_comparisons.append({
            "basename": basename,
            "repositories": repos_present,
            "identical_content": len(hashes) == 1,
            "hashes": hashes,
            "files": [
                {
                    "repository": r["repository"],
                    "path": r["path"],
                    "sha256": r["sha256"],
                }
                for r in group
            ],
        })

# Exact byte-identical files appearing in multiple repositories.
duplicate_groups = []
for digest, group in sorted(by_hash.items()):
    repos_present = sorted({r["repository"] for r in group})
    if len(repos_present) > 1:
        duplicate_groups.append({
            "sha256": digest,
            "repositories": repos_present,
            "files": [
                {
                    "repository": r["repository"],
                    "path": r["path"],
                }
                for r in group
            ],
        })

# Resolve includes conservatively against the importing repository.
# Unresolved includes are reported, not assumed to be broken.
include_resolution = []
for item in reference_records:
    repo_root = imports / item["repository"]
    source = repo_root / item["source_file"]
    reference = item["reference"]

    candidates = [
        source.parent / reference,
        repo_root / reference,
    ]

    resolved = []
    for candidate in candidates:
        try:
            candidate = candidate.resolve()
            candidate.relative_to(repo_root.resolve())
        except (ValueError, OSError):
            continue

        if candidate.is_file():
            resolved.append(candidate.relative_to(repo_root).as_posix())

    include_resolution.append({
        **item,
        "resolved": bool(resolved),
        "resolved_paths": sorted(set(resolved)),
    })

inventory = {
    "input_root": str(imports),
    "repositories": repositories,
    "file_count": len(records),
    "counts_by_repository": {
        repo: len(by_repo[repo]) for repo in repositories
    },
    "extension_counts": {
        ext: sum(1 for r in records if r["extension"] == ext)
        for ext in sorted(extensions)
    },
    "files": records,
}

(out / "device-tree-inventory.json").write_text(
    json.dumps(inventory, indent=2) + "\n"
)

(out / "exact-path-comparison.json").write_text(
    json.dumps(path_comparisons, indent=2) + "\n"
)

(out / "basename-comparison.json").write_text(
    json.dumps(basename_comparisons, indent=2) + "\n"
)

(out / "identical-content-groups.json").write_text(
    json.dumps(duplicate_groups, indent=2) + "\n"
)

(out / "include-references.json").write_text(
    json.dumps(include_resolution, indent=2) + "\n"
)

with (out / "device-tree-inventory.csv").open("w", newline="") as stream:
    writer = csv.DictWriter(
        stream,
        fieldnames=[
            "repository", "path", "basename", "extension",
            "size_bytes", "sha256", "includes", "compatible", 'read_error'],
    )
    writer.writeheader()
    for record in records:
        writer.writerow({
            **record,
            "includes": "; ".join(record["includes"]),
            "compatible": "; ".join(record["compatible"]),
        })

counts = {repo: len(by_repo[repo]) for repo in repositories}
all_paths = sorted(by_relative_path)

identical_paths = [
    item for item in path_comparisons
    if item["repository_count"] > 1 and item["identical_content"]
]

divergent_paths = [
    item for item in path_comparisons
    if item["repository_count"] > 1 and not item["identical_content"]
]

single_repo_paths = [
    item for item in path_comparisons
    if item["repository_count"] == 1
]

unresolved = [
    item for item in include_resolution
    if not item["resolved"]
]

with (out / "REPORT.md").open("w") as report:
    report.write("# Imported Device-Tree Audit\n\n")
    report.write("## Scope\n\n")
    report.write(f"- Imported source root: `{imports}`\n")
    report.write("- Sources: Omarchy, Omamobile, Linux Omamobile\n")
    report.write("- File types: `.dts`, `.dtsi`, `.dtso`\n")
    report.write("- Original repositories accessed: **No**\n")
    report.write("- Imported files modified: **No**\n\n")

    report.write("## Inventory\n\n")
    report.write("| Imported repository | Device-tree files |\n")
    report.write("|---|---:|\n")
    for repo in repositories:
        report.write(f"| `{repo}` | {counts[repo]} |\n")

    report.write(f"\n**Total files:** {len(records)}\n\n")
    report.write("### File extensions\n\n")
    for ext in sorted(extensions):
        count = sum(1 for r in records if r["extension"] == ext)
        report.write(f"- `{ext}`: {count}\n")

    report.write("\n## Cross-repository comparisons\n\n")
    report.write(f"- Exact paths shared by multiple repositories: {len(identical_paths) + len(divergent_paths)}\n")
    report.write(f"- Shared exact paths with identical content: {len(identical_paths)}\n")
    report.write(f"- Shared exact paths with different content: {len(divergent_paths)}\n")
    report.write(f"- Paths found in only one repository: {len(single_repo_paths)}\n")
    report.write(f"- Same-basename comparisons across repositories: {len(basename_comparisons)}\n")
    report.write(f"- Byte-identical content groups across repositories: {len(duplicate_groups)}\n")

    report.write("\n## Divergent exact paths\n\n")
    if divergent_paths:
        for item in divergent_paths:
            report.write(f"### `{item['path']}`\n\n")
            for file in item["files"]:
                report.write(
                    f"- `{file['repository']}` — "
                    f"`{file['sha256']}` ({file['size_bytes']} bytes)\n"
                )
            report.write("\n")
    else:
        report.write("No shared exact paths with divergent content were found.\n")

    report.write("\n## Repository-specific paths\n\n")
    for item in single_repo_paths:
        report.write(
            f"- `{item['path']}` — `{item['repositories'][0]}`\n"
        )

    report.write("\n## Include references\n\n")
    report.write(f"- Include directives found: {len(include_resolution)}\n")
    report.write(f"- Unresolved by the conservative local-path check: {len(unresolved)}\n\n")
    report.write(
        "An unresolved include is not automatically an error: kernel and "
        "platform builds may add include search paths or generated files.\n\n"
    )
    for item in unresolved:
        report.write(
            f"- `{item['repository']}/{item['source_file']}` "
            f"includes `{item['reference']}`\n"
        )

    report.write("\n## Interpretation limits\n\n")
    report.write(
        "A matching hash proves byte identity, not equivalent hardware behavior. "
        "A file absent from another repository is not necessarily missing from "
        "that project's design. Build rules, overlays, generated device trees, "
        "bindings, and include search paths must be considered before declaring "
        "a functional gap.\n"
    )

print("Device-tree inventory complete.")
print(f"Total files: {len(records)}")
for repo in repositories:
    print(f"{repo}: {counts[repo]}")
print(f"Shared identical exact paths: {len(identical_paths)}")
print(f"Shared divergent exact paths: {len(divergent_paths)}")
print(f"Repository-specific paths: {len(single_repo_paths)}")
print(f"Unresolved include references: {len(unresolved)}")
print(f"Report: {out / 'REPORT.md'}")
PY

    log "Audit completed."
    log "Report: $OUT/REPORT.md"
    log "Inventory: $OUT/device-tree-inventory.csv"
    log "Comparisons: $OUT/exact-path-comparison.json"
    log "Include analysis: $OUT/include-references.json"
    log "No imported source files were changed."
    log "No original repository was accessed."
}

main "$@" 2>&1 | tee -a "$LOG"
