#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
cd "$ROOT"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$ROOT/cli/log/husky-dtb-execution-path-v8-$STAMP"
mkdir -p "$OUT"

LOG="$ROOT/cli/log/husky-dtb-execution-path-v8-$STAMP.log"
REPORT="$OUT/REPORT.md"
CSV="$OUT/source-matches.csv"
REPO_STATUS="$OUT/repository-status.txt"

exec > >(tee -a "$LOG") 2>&1

echo "HUSKY DTB/DTBO EXECUTION-PATH AUDIT V8"
echo "Started: $(date -Is)"
echo "Project: $ROOT"
echo "Output:  $OUT"
echo
echo "READ-ONLY AUDIT"
echo "No imported source changes, documentation edits, commits, pushes,"
echo "builds, flashes, or reboots."
echo

python3 - "$ROOT" "$OUT" "$REPORT" "$CSV" "$REPO_STATUS" <<'PY'
import csv
import re
import subprocess
import sys
from pathlib import Path
from datetime import datetime, timezone

root = Path(sys.argv[1])
out = Path(sys.argv[2])
report_path = Path(sys.argv[3])
csv_path = Path(sys.argv[4])
status_path = Path(sys.argv[5])

imports = root / "resources/opentitan-google-husky/imports"

repos = {
    "omarchy": imports / "omarchy",
    "omamobile": imports / "omamobile",
    "linux-omamobile": imports / "linux-omamobile",
    "opentitan-earlgrey": imports / "opentitan-earlgrey",
}

targets = [
    imports / "omamobile/device/husky/device.conf",
    imports / "omamobile/bin/omamobile",
    imports / "omamobile/tools/stage-boot-files",
    imports / "omamobile/tools/kernel-pr-check",
    imports / "omamobile/tools/release",
    imports / "omamobile/device/husky/BRINGUP-M1.md",
    imports / "omamobile/device/husky/NOTES.md",
    imports / "linux-omamobile/arch/arm64/boot/dts/exynos/google/Makefile",
]

patterns = {
    "device_selection": re.compile(
        r"\bDEVICE\b|device\.conf|CODENAME|SOC=|COMPATIBLE"
    ),
    "kernel_dtb": re.compile(
        r"\bDTB\b|zuma-husky|Image\.gz|dtbs|DTC_FLAGS|make .*dtb",
        re.I
    ),
    "overlay_source": re.compile(
        r"husky-m1-overlay|DTBO|BOARD_ID|BOARD_REV|0x40206|0x10000",
        re.I
    ),
    "overlay_tools": re.compile(
        r"\bdtc\b|fdtoverlay|mkdtimg|dtbo\.img|overlay",
        re.I
    ),
    "compatibility": re.compile(
        r"soc_compatible|soc_id|compatible|ABL|base.?dtb",
        re.I
    ),
    "boot_packaging": re.compile(
        r"vendor_boot|vendor_kernel_boot|init_boot|boot\.img|BOOT_IMAGES|stage-boot",
        re.I
    ),
    "avb": re.compile(
        r"avbtool|add_hash_footer|add_hashtree_footer|AVB_FOOTERS|vbmeta|footer",
        re.I
    ),
    "release_validation": re.compile(
        r"release|bundle|compare|sha256|dtbo",
        re.I
    ),
}

# Add targeted source files from the build implementation and Husky DTS area.
scan_roots = [
    imports / "omamobile/bin",
    imports / "omamobile/tools",
    imports / "omamobile/device/husky",
    imports / "linux-omamobile/arch/arm64/boot/dts/exynos/google",
]

files = set(p for p in targets if p.is_file())

for base in scan_roots:
    if not base.is_dir():
        continue
    for p in base.rglob("*"):
        if not p.is_file() or p.is_symlink():
            continue
        if p.suffix.lower() in {
            ".sh", ".py", ".conf", ".mk", ".dts", ".dtsi",
            ".md", ".yaml", ".yml", ".toml"
        } or p.name in {"Makefile", "omamobile"}:
            files.add(p)

matches = []
missing_targets = []

for p in sorted(files):
    try:
        content = p.read_text(errors="replace").splitlines()
    except OSError:
        continue

    rel = str(p.relative_to(root))
    for number, line in enumerate(content, 1):
        for category, regex in patterns.items():
            if regex.search(line):
                matches.append({
                    "category": category,
                    "file": rel,
                    "line": number,
                    "text": line.strip(),
                })

for p in targets:
    if not p.is_file():
        missing_targets.append(str(p.relative_to(root)))

with csv_path.open("w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(
        f, fieldnames=["category", "file", "line", "text"]
    )
    writer.writeheader()
    writer.writerows(matches)

# Capture repository identity and working-tree state without changing it.
status_lines = []
for name, path in repos.items():
    status_lines.append(f"[{name}]")
    if not path.is_dir():
        status_lines.append("MISSING")
        continue

    def git(*args):
        return subprocess.run(
            ["git", "-C", str(path), *args],
            text=True, capture_output=True
        )

    head = git("rev-parse", "HEAD")
    branch = git("branch", "--show-current")
    dirty = git("status", "--short", "--untracked-files=normal")

    status_lines.append(
        "HEAD: " + (head.stdout.strip() if head.returncode == 0 else "NOT A GIT REPOSITORY")
    )
    status_lines.append("BRANCH: " + branch.stdout.strip())
    status_lines.append(
        "WORKTREE: " + (
            "CLEAN" if dirty.returncode == 0 and not dirty.stdout.strip()
            else "HAS CHANGES / STATUS UNAVAILABLE"
        )
    )
    if dirty.stdout.strip():
        status_lines.extend("  " + x for x in dirty.stdout.splitlines()[:80])
    status_lines.append("")

status_path.write_text("\n".join(status_lines) + "\n")

counts = {}
for m in matches:
    counts[m["category"]] = counts.get(m["category"], 0) + 1

lines = [
    "# Husky DTB/DTBO Execution-Path Audit V8",
    "",
    f"- Generated: {datetime.now().astimezone().isoformat()}",
    f"- Project: `{root}`",
    "- Mode: read-only source inspection",
    "- No build, commit, push, flash, or reboot performed",
    "",
    "## Scope",
    "",
    "The audit inspected the Husky device configuration, Omamobile build "
    "implementation and helper tools, Husky bring-up notes, and the "
    "Linux Zuma/Husky device-tree build area.",
    "",
    "This is source-level tracing. A matching source line does not by itself "
    "prove that a particular build executed that branch or generated an artifact.",
    "",
    "## Source inventory",
    "",
    f"- Files inspected: {len(files)}",
    f"- Matching source lines: {len(matches)}",
    f"- Expected target files missing: {len(missing_targets)}",
    "",
    "## Match counts by topic",
    "",
]

for category in patterns:
    lines.append(f"- `{category}`: {counts.get(category, 0)}")

lines += [
    "",
    "## Expected target files",
    "",
]

for p in targets:
    lines.append(
        f"- {'FOUND' if p.is_file() else 'MISSING'}: `{p.relative_to(root)}`"
    )

lines += [
    "",
    "## Missing target files",
    "",
]

if missing_targets:
    lines.extend(f"- `{p}`" for p in missing_targets)
else:
    lines.append("None.")

lines += [
    "",
    "## Key configuration evidence",
    "",
]

key_files = [
    imports / "omamobile/device/husky/device.conf",
    imports / "linux-omamobile/arch/arm64/boot/dts/exynos/google/Makefile",
]

for p in key_files:
    lines.append(f"### `{p.relative_to(root)}`")
    if not p.is_file():
        lines.append("File missing.")
        continue
    text = p.read_text(errors="replace").splitlines()
    found = 0
    for n, line in enumerate(text, 1):
        if re.search(
            r"CODENAME|SOC=|COMPATIBLE|DTB=|DTBO|BOARD_ID|BOARD_REV|"
            r"zuma-husky|DTC_FLAGS",
            line,
            re.I
        ):
            lines.append(f"- Line {n}: `{line.strip()}`")
            found += 1
    if not found:
        lines.append("No matching configuration lines found.")

lines += [
    "",
    "## Execution-path matches",
    "",
    "Full matching source lines and line numbers are in `source-matches.csv`.",
    "",
]

for category in patterns:
    selected = [m for m in matches if m["category"] == category]
    lines.append(f"### {category} ({len(selected)} matches)")
    for m in selected[:60]:
        lines.append(
            f"- `{m['file']}:{m['line']}` — `{m['text'][:260]}`"
        )
    if len(selected) > 60:
        lines.append(f"- ... {len(selected) - 60} additional matches in CSV.")
    lines.append("")

lines += [
    "## Evidence limitations",
    "",
    "- Source matches establish that code or rules exist, not that they were executed.",
    "- No kernel or device-tree compilation was performed.",
    "- No DTB/DTBO binary was generated or inspected.",
    "- No boot image or AVB footer was generated or verified.",
    "- No device boot or physical hardware behavior was tested.",
    "- Historical bring-up notes are not proof of current implementation.",
    "",
    "## Repository state",
    "",
    "See `repository-status.txt` for HEAD, branch, and working-tree status.",
    "",
    "## Next evidence required",
    "",
    "1. Trace the selected Husky build command and its effective environment.",
    "2. Establish the exact DTB target passed to Make.",
    "3. Trace overlay compilation, application, and DTBO packaging commands.",
    "4. Identify the exact boot-image staging and release inputs.",
    "5. Verify AVB footer commands and their effective image arguments.",
    "6. If artifacts already exist, hash and inspect them separately without rebuilding.",
    "",
]

report_path.write_text("\n".join(lines) + "\n")

print("AUDIT SUMMARY")
print(f"Files inspected: {len(files)}")
print(f"Matching lines:  {len(matches)}")
print(f"Missing targets: {len(missing_targets)}")
print()
print("TOPIC COUNTS")
for category in patterns:
    print(f"{category}: {counts.get(category, 0)}")
print()
print(f"REPORT: {report_path}")
print(f"CSV:    {csv_path}")
print(f"REPOS:  {status_path}")
PY

echo
echo "V8 AUDIT COMPLETE"
echo "Finished: $(date -Is)"
echo "Report: $REPORT"
echo "Log:    $LOG"
