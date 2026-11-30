#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
IMPORTS="$PROJECT/resources/opentitan-google-husky/imports"
LINUX="$IMPORTS/linux-omamobile"
OMAMOBILE="$IMPORTS/omamobile"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$PROJECT/resources/opentitan-google-husky/manifests/husky-dtb-dependencies-v6-$STAMP"
LOG="$PROJECT/cli/log/husky-dtb-dependencies-v6-$STAMP.log"

mkdir -p "$OUT" "$PROJECT/cli/log"
exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "HUSKY DTB DEPENDENCY TRACE V6"
echo "Started: $(date --iso-8601=seconds)"
echo "Mode: READ-ONLY SOURCE AUDIT"
echo "============================================================"
echo

for path in "$LINUX" "$OMAMOBILE"; do
    if [[ ! -d "$path" ]]; then
        echo "ERROR: Required imported repository not found:"
        echo "  $path"
        echo "Check the imports directory before rerunning."
        exit 1
    fi
done

export PROJECT IMPORTS LINUX OMAMOBILE OUT

python3 <<'PY'
import csv
import json
import os
import re
from pathlib import Path
from collections import Counter, deque

linux = Path(os.environ["LINUX"]).resolve()
omamobile = Path(os.environ["OMAMOBILE"]).resolve()
out = Path(os.environ["OUT"]).resolve()

BASE_REL = Path("arch/arm64/boot/dts/exynos/google/zuma-husky.dts")
OVERLAY_REL = Path("device/husky/husky-m1-overlay.dts")

base = linux / BASE_REL
overlay = omamobile / OVERLAY_REL

device_conf = omamobile / "device/husky/device.conf"
kernel_config = omamobile / "device/husky/kernel.config"
kernel_base_config = omamobile / "kernel/configs/omamobile.config"

def report_error(message):
    print("ERROR:", message)

if not base.is_file():
    report_error(f"Base DTS not found: {base}")
    raise SystemExit(2)

if not overlay.is_file():
    report_error(f"Husky overlay not found: {overlay}")
    raise SystemExit(2)

# DTS preprocessing commonly searches the current DTS directory,
# the architecture DTS directory, and the kernel include directory.
include_roots = [
    base.parent,
    linux / "arch/arm64/boot/dts",
    linux / "arch/arm64/boot/dts/exynos",
    linux / "include",
    linux / "arch/arm64/include",
]

# Keep only existing directories and preserve order.
include_roots = list(dict.fromkeys(p.resolve() for p in include_roots if p.is_dir()))

# Recognize both C preprocessor includes and DTS /include/ directives.
include_re = re.compile(
    r'^\s*#\s*include\s*[<"]([^">]+)[">]'
    r'|^\s*/include/\s*"([^"]+)"',
    re.MULTILINE
)

def parse_includes(path):
    try:
        content = path.read_text(errors="replace")
    except OSError:
        return []
    found = []
    for match in include_re.finditer(content):
        ref = match.group(1) or match.group(2)
        if ref:
            found.append(ref.strip())
    return found

def resolve_reference(source, reference):
    candidates = []
    ref_path = Path(reference)

    # Quoted and DTS includes can be source-relative.
    candidates.append(source.parent / ref_path)

    # Kernel DTS include roots.
    for root in include_roots:
        candidates.append(root / ref_path)

    # Kernel top-level include path, including dt-bindings.
    candidates.append(linux / "include" / ref_path)

    # Remove duplicates without changing search priority.
    unique = []
    seen = set()
    for candidate in candidates:
        try:
            candidate = candidate.resolve()
        except OSError:
            continue
        if candidate not in seen:
            seen.add(candidate)
            unique.append(candidate)

    existing = [p for p in unique if p.is_file()]
    if existing:
        return existing[0], existing, unique
    return None, [], unique

def repo_relative(path):
    try:
        return str(path.relative_to(linux))
    except ValueError:
        try:
            return str(path.relative_to(omamobile))
        except ValueError:
            return str(path)

def trace_tree(label, root):
    queue = deque([root.resolve()])
    visited = set()
    edges = []
    unresolved = []
    multiple = []

    while queue:
        source = queue.popleft()
        if source in visited:
            continue
        visited.add(source)

        for reference in parse_includes(source):
            target, matches, candidates = resolve_reference(source, reference)

            row = {
                "tree": label,
                "source": repo_relative(source),
                "reference": reference,
                "target": repo_relative(target) if target else "",
                "status": "RESOLVED" if target else "UNRESOLVED",
                "matching_existing_candidates": len(matches),
                "all_candidate_paths": ";".join(str(p) for p in candidates),
            }
            edges.append(row)

            if target is None:
                unresolved.append(row)
            else:
                if len(matches) > 1:
                    multiple.append(row)
                if target not in visited:
                    queue.append(target)

    return {
        "tree": label,
        "root": repo_relative(root),
        "visited": visited,
        "edges": edges,
        "unresolved": unresolved,
        "multiple": multiple,
    }

print("=== ROOT INPUTS ===")
print(f"BASE_DTS: {repo_relative(base)}")
print(f"OVERLAY:  {repo_relative(overlay)}")
print()

base_result = trace_tree("BASE_DTB", base)
overlay_result = trace_tree("HUSKY_M1_OVERLAY", overlay)

all_results = [base_result, overlay_result]

# Locate the DTS Makefile line that selects the exact base DTB.
makefile_candidates = [
    linux / "arch/arm64/boot/dts/exynos/Makefile",
    linux / "arch/arm64/boot/dts/Makefile",
]
makefile_evidence = []

for makefile in makefile_candidates:
    if not makefile.is_file():
        continue
    for number, line in enumerate(makefile.read_text(errors="replace").splitlines(), 1):
        if "zuma-husky" in line:
            makefile_evidence.append({
                "file": repo_relative(makefile),
                "line": number,
                "text": line.strip(),
            })

def config_evidence(path, patterns):
    rows = []
    if not path.is_file():
        return rows
    for number, line in enumerate(path.read_text(errors="replace").splitlines(), 1):
        if any(re.search(pattern, line, re.IGNORECASE) for pattern in patterns):
            rows.append({
                "file": str(path.relative_to(omamobile)),
                "line": number,
                "text": line.rstrip(),
            })
    return rows

device_patterns = [
    r"^\s*(CODENAME|SOC|DTB|DTBO_SOURCE|DTBO_BOARD_ID|DTBO_BOARD_REV|PACKAGE)=",
    r"husky|zuma|dtb|dtbo",
]
kernel_patterns = [
    r"CONFIG_.*(ZUMA|EXYNOS|PHY|USB|PCIE)",
    r"husky|zuma|dtb|dts",
]

config_rows = []
config_rows += config_evidence(device_conf, device_patterns)
config_rows += config_evidence(kernel_config, kernel_patterns)
config_rows += config_evidence(kernel_base_config, kernel_patterns)

# Combined edge output.
edge_path = out / "husky-dtb-include-edges.csv"
columns = [
    "tree", "source", "reference", "target", "status",
    "matching_existing_candidates", "all_candidate_paths",
]
with edge_path.open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=columns)
    writer.writeheader()
    for result in all_results:
        writer.writerows(result["edges"])

# One row per source file reached by the traversal.
source_path = out / "husky-dtb-source-closure.csv"
with source_path.open("w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["tree", "source_file", "exists"])
    for result in all_results:
        for path in sorted(result["visited"]):
            writer.writerow([result["tree"], repo_relative(path), path.is_file()])

# Explicit evidence files.
with (out / "build-selection-evidence.csv").open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=["file", "line", "text"])
    writer.writeheader()
    writer.writerows(makefile_evidence)

with (out / "device-configuration-evidence.csv").open("w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=["file", "line", "text"])
    writer.writeheader()
    writer.writerows(config_rows)

summary = {
    "mode": "READ-ONLY SOURCE-LEVEL INCLUDE TRACE",
    "base_dts": repo_relative(base),
    "overlay_dts": repo_relative(overlay),
    "include_roots": [str(p) for p in include_roots],
    "trees": {},
    "build_selection_evidence_count": len(makefile_evidence),
    "configuration_evidence_count": len(config_rows),
    "limitations": [
        "This is a lexical include traversal, not a device-tree compilation.",
        "Conditional preprocessor branches are not evaluated.",
        "Generated headers, generated DTS fragments, compiler -I flags, and build-time symlinks may change effective resolution.",
        "The overlay is traced independently and is not merged into the base DTB closure.",
        "A resolved path proves file existence, not semantic correctness or hardware operation.",
    ],
}

for result in all_results:
    summary["trees"][result["tree"]] = {
        "root": result["root"],
        "source_files_reached": len(result["visited"]),
        "include_edges": len(result["edges"]),
        "resolved_edges": sum(e["status"] == "RESOLVED" for e in result["edges"]),
        "unresolved_edges": len(result["unresolved"]),
        "ambiguous_edges": len(result["multiple"]),
    }

(out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")

lines = [
    "# Husky DTB Dependency Trace V6",
    "",
    "**Mode:** read-only source-level include traversal.",
    "",
    "## Selected inputs",
    "",
    f"- Base DTB source: `{repo_relative(base)}`",
    f"- Overlay source: `{repo_relative(overlay)}`",
    "",
    "The base DTB and overlay are traced independently. The overlay is not treated",
    "as an include of the base DTB.",
    "",
    "## Results",
    "",
]

for result in all_results:
    name = result["tree"]
    lines += [
        f"### {name}",
        "",
        f"- Root: `{result['root']}`",
        f"- Source files reached: {len(result['visited'])}",
        f"- Include edges: {len(result['edges'])}",
        f"- Resolved edges: {sum(e['status'] == 'RESOLVED' for e in result['edges'])}",
        f"- Unresolved edges: {len(result['unresolved'])}",
        f"- Ambiguous edges: {len(result['multiple'])}",
        "",
    ]

    if result["unresolved"]:
        lines += ["Unresolved references:", ""]
        for edge in result["unresolved"]:
            lines.append(
                f"- `{edge['source']}` -> `{edge['reference']}`"
            )
        lines.append("")

    if result["multiple"]:
        lines += ["References with multiple existing candidate paths:", ""]
        for edge in result["multiple"]:
            lines.append(
                f"- `{edge['source']}` -> `{edge['reference']}` "
                f"({edge['matching_existing_candidates']} matches; "
                f"selected `{edge['target']}`)"
            )
        lines.append("")

lines += [
    "## Build-selection evidence",
    "",
]
if makefile_evidence:
    for item in makefile_evidence:
        lines.append(
            f"- `{item['file']}:{item['line']}`: `{item['text']}`"
        )
else:
    lines.append(
        "No matching `zuma-husky` entry was found in the inspected DTS Makefiles."
    )

lines += [
    "",
    "## Interpretation and limitations",
    "",
]
lines += [f"- {item}" for item in summary["limitations"]]
lines += [
    "",
    "## Output files",
    "",
    "- `husky-dtb-include-edges.csv`",
    "- `husky-dtb-source-closure.csv`",
    "- `build-selection-evidence.csv`",
    "- `device-configuration-evidence.csv`",
    "- `summary.json`",
    "- `REPORT.md`",
    "",
]

(out / "REPORT.md").write_text("\n".join(lines))

print("=== BASE DTB TRACE ===")
print(f"Root: {base_result['root']}")
print(f"Files reached: {len(base_result['visited'])}")
print(f"Include edges: {len(base_result['edges'])}")
print(f"Resolved: {sum(e['status'] == 'RESOLVED' for e in base_result['edges'])}")
print(f"Unresolved: {len(base_result['unresolved'])}")
print(f"Ambiguous: {len(base_result['multiple'])}")
print()

print("=== HUSKY M1 OVERLAY TRACE ===")
print(f"Root: {overlay_result['root']}")
print(f"Files reached: {len(overlay_result['visited'])}")
print(f"Include edges: {len(overlay_result['edges'])}")
print(f"Resolved: {sum(e['status'] == 'RESOLVED' for e in overlay_result['edges'])}")
print(f"Unresolved: {len(overlay_result['unresolved'])}")
print(f"Ambiguous: {len(overlay_result['multiple'])}")
print()

print("=== DTS MAKEFILE SELECTION EVIDENCE ===")
if makefile_evidence:
    for item in makefile_evidence:
        print(f"{item['file']}:{item['line']}: {item['text']}")
else:
    print("No matching entry found in inspected Makefiles.")
print()

print("=== GENERATED REPORTS ===")
for path in sorted(out.iterdir()):
    print(f"{path.name}: {path.stat().st_size} bytes")

print()
print("Output directory:", out)
PY

echo
echo "=== OUTPUT HASHES ==="
sha256sum "$OUT"/*

echo
echo "============================================================"
echo "V6 TRACE COMPLETE"
echo "Log: $LOG"
echo "Reports: $OUT"
echo "No imported source files modified."
echo "============================================================"
