#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
IMPORTS="$PROJECT/resources/opentitan-google-husky/imports"
LINUX="$IMPORTS/linux-omamobile"
OMAMOBILE="$IMPORTS/omamobile"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$PROJECT/resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-$STAMP"
LOG="$PROJECT/cli/log/husky-dtb-build-rules-v7-$STAMP.log"

mkdir -p "$OUT" "$PROJECT/cli/log"
exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "HUSKY DTB BUILD RULE INSPECTION V7"
echo "Started: $(date --iso-8601=seconds)"
echo "Mode: READ-ONLY"
echo "============================================================"
echo

for path in "$LINUX/arch/arm64/boot/dts" "$OMAMOBILE/device/husky"; do
    if [[ ! -d "$path" ]]; then
        echo "ERROR: Required path missing: $path"
        exit 1
    fi
done

export LINUX OMAMOBILE OUT

python3 <<'PY'
import os
import re
import csv
import json
from pathlib import Path

linux = Path(os.environ["LINUX"]).resolve()
omamobile = Path(os.environ["OMAMOBILE"]).resolve()
out = Path(os.environ["OUT"]).resolve()

kernel_dts = linux / "arch/arm64/boot/dts"

# Exact and related terms. Keep the exact target distinguishable
# from generic DTB/DTBO build infrastructure.
patterns = {
    "EXACT_HUSKY_DTB": re.compile(r"zuma-husky(?:\.dtb|\.dts)?", re.I),
    "HUSKY_OVERLAY": re.compile(r"husky-m1-overlay|DTBO_SOURCE", re.I),
    "DTB_BUILD": re.compile(r"\b(dtbs|dtb-y|dtb-\$|DTC_FLAGS|DTC_INCLUDE|dtc)\b", re.I),
    "DTBO_BUILD": re.compile(r"\b(dtbo|fdtoverlay|fdtoverlay|mkdtimg|BOARD_ID|BOARD_REV)\b", re.I),
    "DEVICE_CONFIG": re.compile(r"\b(DTB|DTBO_SOURCE|DTBO_BOARD_ID|DTBO_BOARD_REV|CODENAME|SOC)\s*=", re.I),
}

def relative(path, root):
    try:
        return str(path.relative_to(root))
    except ValueError:
        return str(path)

def text_files_under(root):
    if not root.exists():
        return
    for path in root.rglob("*"):
        if not path.is_file():
            continue
        if path.is_symlink():
            continue
        # Avoid binary files and large generated outputs.
        if path.stat().st_size > 4_000_000:
            continue
        yield path

def scan_file(path, root, selected_patterns):
    try:
        lines = path.read_text(errors="replace").splitlines()
    except OSError:
        return []
    found = []
    for number, line in enumerate(lines, 1):
        tags = [name for name, regex in selected_patterns.items() if regex.search(line)]
        if tags:
            found.append({
                "file": relative(path, root),
                "line": number,
                "tags": ",".join(tags),
                "text": line.rstrip(),
                "context_before": "\n".join(lines[max(0, number-4):number-1]),
                "context_after": "\n".join(lines[number:min(len(lines), number+3)]),
            })
    return found

# 1. Search all DTS Makefiles/Kbuild files, not just guessed locations.
makefile_paths = []
for path in text_files_under(kernel_dts):
    if path.name in ("Makefile", "Kbuild") or path.suffix == ".mk":
        makefile_paths.append(path)

makefile_hits = []
for path in makefile_paths:
    makefile_hits.extend(
        scan_file(path, linux, {
            "EXACT_HUSKY_DTB": patterns["EXACT_HUSKY_DTB"],
            "DTB_BUILD": patterns["DTB_BUILD"],
            "DTBO_BUILD": patterns["DTBO_BUILD"],
        })
    )

# 2. Search only the relevant Omamobile build/configuration areas.
omamobile_roots = [
    omamobile / "device/husky",
    omamobile / "bin",
    omamobile / "tools",
    omamobile / "packages/omamobile-device-husky",
    omamobile / "kernel",
]

omamobile_hits = []
for root in omamobile_roots:
    if not root.exists():
        continue
    for path in text_files_under(root):
        omamobile_hits.extend(
            scan_file(path, omamobile, {
                "HUSKY_OVERLAY": patterns["HUSKY_OVERLAY"],
                "DEVICE_CONFIG": patterns["DEVICE_CONFIG"],
                "DTB_BUILD": patterns["DTB_BUILD"],
                "DTBO_BUILD": patterns["DTBO_BUILD"],
                "EXACT_HUSKY_DTB": patterns["EXACT_HUSKY_DTB"],
            })
        )

# 3. Inventory candidate Makefiles and build helpers in DTS hierarchy.
dts_makefiles = sorted({
    relative(p, linux)
    for p in makefile_paths
})

# 4. Identify overlay file properties and its references.
overlay = omamobile / "device/husky/husky-m1-overlay.dts"
overlay_info = {
    "path": relative(overlay, omamobile),
    "exists": overlay.is_file(),
    "size_bytes": overlay.stat().st_size if overlay.is_file() else None,
    "sha256": None,
}
if overlay.is_file():
    import hashlib
    overlay_info["sha256"] = hashlib.sha256(overlay.read_bytes()).hexdigest()

# Write detailed hit CSV.
hit_columns = [
    "file", "line", "tags", "text", "context_before", "context_after"
]
for name, hits in [
    ("kernel-dts-build-rule-hits.csv", makefile_hits),
    ("omamobile-dtb-dtbo-build-hits.csv", omamobile_hits),
]:
    with (out / name).open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=hit_columns)
        writer.writeheader()
        writer.writerows(hits)

(out / "kernel-dts-makefile-inventory.txt").write_text(
    "\n".join(dts_makefiles) + "\n"
)

summary = {
    "mode": "READ-ONLY",
    "kernel_dts_makefile_count": len(dts_makefiles),
    "kernel_dts_build_rule_hit_count": len(makefile_hits),
    "omamobile_build_config_hit_count": len(omamobile_hits),
    "kernel_exact_husky_dtb_hits": sum(
        "EXACT_HUSKY_DTB" in h["tags"] for h in makefile_hits
    ),
    "omamobile_overlay_hits": sum(
        "HUSKY_OVERLAY" in h["tags"] for h in omamobile_hits
    ),
    "overlay_source": overlay_info,
    "search_roots": {
        "kernel": str(kernel_dts),
        "omamobile": [str(p) for p in omamobile_roots],
    },
    "limitations": [
        "Text search identifies candidate build rules, not executed build commands.",
        "Shell variables and sourced helper scripts may determine the final paths.",
        "A Makefile match does not prove that the target was selected in a particular build.",
        "No device-tree compilation or overlay application is performed.",
    ],
}
(out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")

report = [
    "# Husky DTB Build Rule Inspection V7",
    "",
    "**Mode:** read-only.",
    "",
    "## Search results",
    "",
    f"- Kernel DTS Makefiles/Kbuild files: {len(dts_makefiles)}",
    f"- Kernel DTS build-rule matches: {len(makefile_hits)}",
    f"- Omamobile build/configuration matches: {len(omamobile_hits)}",
    f"- Exact Husky DTB matches in kernel DTS build files: {summary['kernel_exact_husky_dtb_hits']}",
    f"- Overlay-related matches in Omamobile: {summary['omamobile_overlay_hits']}",
    "",
    "## Overlay source",
    "",
    f"- Path: `{overlay_info['path']}`",
    f"- Exists: `{overlay_info['exists']}`",
    f"- Size: `{overlay_info['size_bytes']}` bytes",
    f"- SHA-256: `{overlay_info['sha256']}`",
    "",
    "## Kernel DTS build-rule matches",
    "",
]
if makefile_hits:
    for h in makefile_hits:
        report += [
            f"### `{h['file']}:{h['line']}`",
            "",
            f"Tags: `{h['tags']}`",
            "",
            "```make",
            h["context_before"],
            h["text"],
            h["context_after"],
            "```",
            "",
        ]
else:
    report.append("No matching build-rule lines found.")

report += [
    "## Omamobile build/configuration matches",
    "",
]
if omamobile_hits:
    for h in omamobile_hits:
        report += [
            f"### `{h['file']}:{h['line']}`",
            "",
            f"Tags: `{h['tags']}`",
            "",
            "```text",
            h["context_before"],
            h["text"],
            h["context_after"],
            "```",
            "",
        ]
else:
    report.append("No matching Omamobile build/configuration lines found.")

report += [
    "## Limitations",
    "",
]
report += [f"- {x}" for x in summary["limitations"]]
report += [
    "",
    "## Output files",
    "",
    "- `kernel-dts-build-rule-hits.csv`",
    "- `omamobile-dtb-dtbo-build-hits.csv`",
    "- `kernel-dts-makefile-inventory.txt`",
    "- `summary.json`",
    "- `REPORT.md`",
    "",
]
(out / "REPORT.md").write_text("\n".join(report))

print("=== KERNEL DTS BUILD RULE SEARCH ===")
print(f"Makefile/Kbuild files inspected: {len(dts_makefiles)}")
print(f"Matching lines: {len(makefile_hits)}")
print(f"Exact zuma-husky references: {summary['kernel_exact_husky_dtb_hits']}")
print()

for h in makefile_hits:
    print(f"{h['file']}:{h['line']} [{h['tags']}]")
    print(f"  {h['text']}")
print()

print("=== OMAMOBILE BUILD / CONFIG SEARCH ===")
print(f"Matching lines: {len(omamobile_hits)}")
print()

for h in omamobile_hits:
    print(f"{h['file']}:{h['line']} [{h['tags']}]")
    print(f"  {h['text']}")
print()

print("=== OVERLAY SOURCE ===")
print(json.dumps(overlay_info, indent=2))
print()

print("=== SUMMARY ===")
print(json.dumps(summary, indent=2))
print()
print("Output:", out)
PY

echo
echo "=== OUTPUT HASHES ==="
sha256sum "$OUT"/*

echo
echo "============================================================"
echo "V7 INSPECTION COMPLETE"
echo "Log: $LOG"
echo "Reports: $OUT"
echo "No imported source files modified."
echo "============================================================"
