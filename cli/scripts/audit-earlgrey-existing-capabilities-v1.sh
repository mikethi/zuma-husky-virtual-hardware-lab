#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
EARL="$PROJECT/resources/opentitan-google-husky/imports/opentitan-earlgrey"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$PROJECT/resources/opentitan-google-husky/manifests/earlgrey-capability-v1-$STAMP"
LOG="$PROJECT/cli/log/earlgrey-capability-v1-$STAMP.log"

mkdir -p "$PROJECT/cli/log" \
         "$PROJECT/cli/scripts" \
         "$PROJECT/resources/opentitan-google-husky/manifests" \
         "$OUT"

exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "EARLGREY EXISTING CAPABILITIES — V1"
echo "============================================================"
echo "Started:  $(date --iso-8601=seconds)"
echo "Project:  $PROJECT"
echo "Source:   $EARL"
echo "Output:   $OUT"
echo

if [[ ! -d "$EARL" ]]; then
    echo "ERROR: Imported Earlgrey directory does not exist."
    exit 1
fi

echo "PHASE 1 — SOURCE AND GIT IDENTITY"

realpath "$EARL" | tee "$OUT/source-path.txt"

if git -C "$EARL" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git -C "$EARL" rev-parse --show-toplevel | tee "$OUT/git-root.txt"
    git -C "$EARL" rev-parse HEAD | tee "$OUT/git-head.txt"
    git -C "$EARL" branch --show-current | tee "$OUT/git-branch.txt"
    git -C "$EARL" remote -v | tee "$OUT/git-remotes.txt"
    git -C "$EARL" status --short --branch \
        | tee "$OUT/git-status.txt"
    git -C "$EARL" log -1 --format=fuller \
        > "$OUT/git-last-commit.txt"
    git -C "$EARL" submodule status \
        > "$OUT/git-submodules.txt" 2>&1 || true
else
    echo "WARNING: No Git worktree metadata found." | tee "$OUT/git-status.txt"
fi

echo
echo "PHASE 2 — FILE AND DIRECTORY INVENTORY"

python3 - "$EARL" "$OUT" <<'PY'
import os
import sys
import csv
from collections import Counter

root = os.path.realpath(sys.argv[1])
out = sys.argv[2]

counts = Counter()
extensions = Counter()
categories = Counter()
topdirs = Counter()
files = []

skip = {".git"}

def classify(path):
    p = path.lower()

    rules = [
        ("generated_rtl", ("autogen", "ip_autogen")),
        ("rtl", ("rtl/", ".sv", ".v", ".svh", ".vh")),
        ("formal", ("/fpv/", "formal", "assert", "property")),
        ("design_verification", ("/dv/", "testplan", "uvm")),
        ("firmware", ("/sw/", "rom", "rom_ext", "boot")),
        ("hardware_configuration", (".hjson", ".ipcfg", ".core")),
        ("hardware_documentation", ("/doc/", ".md")),
        ("build_and_tooling", ("/util/", "/tools/", "bazel", "fusesoc")),
        ("constraints_and_physical", ("constraint", ".sdc", ".xdc", ".lef")),
    ]

    for name, needles in rules:
        if any(x in p for x in needles):
            return name
    return "other"

for base, dirs, names in os.walk(root):
    dirs[:] = sorted(d for d in dirs if d not in skip)

    for name in names:
        path = os.path.join(base, name)
        rel = os.path.relpath(path, root)

        try:
            size = os.path.getsize(path)
        except OSError:
            size = -1

        ext = os.path.splitext(name)[1].lower() or "[no-extension]"
        category = classify(rel)

        counts[category] += 1
        extensions[ext] += 1

        first = rel.split(os.sep)[0]
        topdirs[first] += 1

        files.append((rel, size, ext, category))

with open(os.path.join(out, "file-inventory.csv"), "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["path", "bytes", "extension", "category"])
    w.writerows(sorted(files))

def write_counts(filename, counter, first="category", second="files"):
    with open(os.path.join(out, filename), "w") as f:
        f.write(f"{first},{second}\n")
        for key, value in sorted(counter.items()):
            f.write(f"{key},{value}\n")

write_counts("category-counts.csv", counts)
write_counts("extension-counts.csv", extensions, "extension", "files")
write_counts("top-directory-counts.csv", topdirs, "directory", "files")

with open(os.path.join(out, "inventory-summary.txt"), "w") as f:
    f.write(f"Total files: {len(files)}\n")
    f.write(f"Total bytes: {sum(max(x[1], 0) for x in files)}\n")
    f.write(f"Total categories: {len(counts)}\n")
    f.write(f"Total extensions: {len(extensions)}\n\n")
    f.write("CATEGORY COUNTS\n")
    for k, v in sorted(counts.items()):
        f.write(f"{k}: {v}\n")
    f.write("\nTOP LEVEL DIRECTORIES\n")
    for k, v in sorted(topdirs.items()):
        f.write(f"{k}: {v}\n")

print("Total files:", len(files))
print("Total bytes:", sum(max(x[1], 0) for x in files))
print("Categories:")
for k, v in sorted(counts.items()):
    print(f"  {k}: {v}")
PY

echo
echo "PHASE 3 — HARDWARE IP INVENTORY"

{
    echo "=== hw/ip ==="
    if [[ -d "$EARL/hw/ip" ]]; then
        find "$EARL/hw/ip" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort
    fi

    echo
    echo "=== hw/ip_autogen ==="
    if [[ -d "$EARL/hw/ip_autogen" ]]; then
        find "$EARL/hw/ip_autogen" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort
    fi
} | tee "$OUT/ip-directory-inventory.txt"

echo
echo "PHASE 4 — TOP LEVEL, CPU, BUS, POWER AND SECURITY"

PATTERN='top_earlgrey|ibex|tlul|crossbar|xbar|pwrmgr|clkmgr|rstmgr|pinmux|life_cycle|lc_ctrl|otp_ctrl|alert_handler|keymgr|kmac|hmac|aes|edn|entropy|csrng|rom_ctrl|sram_ctrl|flash_ctrl|rram|scramble|secure.boot|watchdog|reset|power.domain'

if command -v rg >/dev/null 2>&1; then
    rg -n -i "$PATTERN" \
        "$EARL/hw" "$EARL/sw" "$EARL/doc" \
        --glob '*.hjson' --glob '*.md' --glob '*.sv' \
        --glob '*.v' --glob '*.yaml' --glob '*.yml' \
        > "$OUT/architecture-matches.txt" 2>/dev/null || true
else
    grep -RniE "$PATTERN" \
        "$EARL/hw" "$EARL/sw" "$EARL/doc" \
        --include='*.hjson' --include='*.md' \
        --include='*.sv' --include='*.v' \
        --include='*.yaml' --include='*.yml' \
        > "$OUT/architecture-matches.txt" 2>/dev/null || true
fi

echo "Architecture matches: $(wc -l < "$OUT/architecture-matches.txt")"

echo
echo "PHASE 5 — TOP LEVEL CONFIGURATION AND GENERATED DESIGN"

for path in \
    hw/top_earlgrey/data/top_earlgrey.hjson \
    hw/top_earlgrey/data/xbar_main.hjson \
    hw/top_earlgrey/data/xbar_peri.hjson \
    hw/top_earlgrey/rtl \
    hw/top_earlgrey/dv \
    hw/ip/top_earlgrey
do
    if [[ -e "$EARL/$path" ]]; then
        printf 'PRESENT  %s\n' "$path"
    else
        printf 'MISSING  %s\n' "$path"
    fi
done | tee "$OUT/top-level-presence.txt"

echo
echo "PHASE 6 — SOFTWARE AND SECURITY FIRMWARE"

for path in \
    sw/device/boot_rom \
    sw/device/silicon_creator \
    sw/device/silicon_creator/rom \
    sw/device/silicon_creator/rom_ext \
    sw/device/lib \
    sw/device/tests \
    sw/host \
    sw/device/silicon_creator/README.md
do
    if [[ -e "$EARL/$path" ]]; then
        printf 'PRESENT  %s\n' "$path"
    else
        printf 'MISSING  %s\n' "$path"
    fi
done | tee "$OUT/software-presence.txt"

echo
echo "PHASE 7 — SIMULATION, VERIFICATION AND BUILD INFRASTRUCTURE"

for path in \
    hw/top_earlgrey/dv/chip_sim_cfg.hjson \
    hw/top_earlgrey/dv/tb \
    hw/top_earlgrey/dv/env \
    hw/top_earlgrey/dv/tests \
    hw/top_earlgrey/fpv \
    hw/top_earlgrey/lint \
    hw/top_earlgrey/rtl/autogen \
    hw/top_earlgrey/rtl
do
    if [[ -e "$EARL/$path" ]]; then
        printf 'PRESENT  %s\n' "$path"
    else
        printf 'MISSING  %s\n' "$path"
    fi
done | tee "$OUT/verification-presence.txt"

{
    echo "=== Build and simulation entry points ==="
    find "$EARL" -maxdepth 4 -type f \
        \( -name 'BUILD' -o -name 'BUILD.bazel' \
        -o -name 'WORKSPACE' -o -name 'MODULE.bazel' \
        -o -name 'Makefile' -o -name '*.core' \
        -o -name '*sim_cfg*.hjson' \
        -o -name 'dvsim.py' -o -name 'topgen.py' \) \
        -not -path '*/.git/*' -print | sort
} > "$OUT/build-entry-points.txt"

echo
echo "PHASE 8 — COMPONENT SPECIFICATIONS"

find "$EARL/hw" -type f \
    \( -iname '*README*' -o -iname '*specification*' \
    -o -iname '*_dv*.md' -o -iname '*_testplan*.md' \) \
    -not -path '*/.git/*' -print \
    | sort > "$OUT/hardware-specification-files.txt"

echo "Specification and README files: $(wc -l < "$OUT/hardware-specification-files.txt")"

echo
echo "PHASE 9 — RESOURCE AND DEPENDENCY INVENTORY"

{
    echo "=== Root-level entries ==="
    find "$EARL" -mindepth 1 -maxdepth 1 -printf '%f\n' | sort

    echo
    echo "=== Dependency manifests and locks ==="
    find "$EARL" -type f \
        \( -name '*lock*' -o -name 'requirements*.txt' \
        -o -name 'Pipfile*' -o -name 'MODULE.bazel' \
        -o -name 'WORKSPACE*' -o -name 'west.yml' \
        -o -name '.bazelversion' \) \
        -not -path '*/.git/*' -print | sort
} > "$OUT/resources-and-dependencies.txt"

echo
echo "PHASE 10 — REPORT"

{
    echo "# Earlgrey Existing Capabilities Audit V1"
    echo
    echo "- Date: $(date --iso-8601=seconds)"
    echo "- Source: $EARL"
    echo "- Source revision: $(git -C "$EARL" rev-parse HEAD 2>/dev/null || echo unavailable)"
    echo "- Branch: $(git -C "$EARL" branch --show-current 2>/dev/null || echo unavailable)"
    echo
    echo "## Inventory totals"
    cat "$OUT/inventory-summary.txt"
    echo
    echo "## Hardware IP directories"
    cat "$OUT/ip-directory-inventory.txt"
    echo
    echo "## Top-level presence"
    cat "$OUT/top-level-presence.txt"
    echo
    echo "## Software presence"
    cat "$OUT/software-presence.txt"
    echo
    echo "## Verification infrastructure"
    cat "$OUT/verification-presence.txt"
    echo
    echo "## Specification inventory"
    echo "See hardware-specification-files.txt"
    echo
    echo "## Build and simulation entry points"
    cat "$OUT/build-entry-points.txt"
    echo
    echo "## Interpretation limitations"
    echo "- File presence does not prove that a component is functional."
    echo "- Generated RTL presence does not prove successful elaboration."
    echo "- Testbench presence does not prove tests passed."
    echo "- Firmware presence does not prove it was built or executed."
    echo "- This audit does not establish compatibility with Zuma or Husky."
    echo "- No imported source files were modified."
    echo "- No builds, simulations, commits, pushes, flashes or reboots were performed."
} > "$OUT/REPORT.md"

echo
echo "============================================================"
echo "EARLGREY INVENTORY COMPLETE"
echo "============================================================"
echo "Report: $OUT/REPORT.md"
echo "Inventory: $OUT/file-inventory.csv"
echo "IP list: $OUT/ip-directory-inventory.txt"
echo "Architecture matches: $OUT/architecture-matches.txt"
echo "Git status: $OUT/git-status.txt"
echo "Log: $LOG"
echo
echo "SHA256:"
sha256sum "$OUT"/* > "$OUT/SHA256SUMS.txt"
cat "$OUT/SHA256SUMS.txt"

echo
echo "RESULT: INVENTORY COMPLETE — source tree left unchanged."
