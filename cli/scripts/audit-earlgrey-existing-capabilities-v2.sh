#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
SOURCE="$PROJECT/resources/opentitan-earlgrey"
IMPORTED="$PROJECT/resources/opentitan-google-husky/imports/opentitan-earlgrey"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$PROJECT/resources/opentitan-google-husky/manifests/earlgrey-capability-v2-$STAMP"
LOG="$PROJECT/cli/log/earlgrey-capability-v2-$STAMP.log"

mkdir -p "$PROJECT/cli/scripts" "$PROJECT/cli/log" \
    "$PROJECT/resources/opentitan-google-husky/manifests" "$OUT"

exec > >(tee -a "$LOG") 2>&1

echo "============================================================"
echo "EARLGREY EXISTING CAPABILITIES — V2"
echo "============================================================"
echo "Started: $(date --iso-8601=seconds)"
echo "Canonical submodule: $SOURCE"
echo "Imported copy:       $IMPORTED"
echo "Output:              $OUT"
echo

if [[ ! -d "$SOURCE" ]]; then
    echo "ERROR: Canonical Earlgrey submodule directory is missing."
    exit 1
fi

if ! git -C "$SOURCE" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "ERROR: Canonical Earlgrey path is not a Git worktree."
    exit 1
fi

GIT_ROOT="$(git -C "$SOURCE" rev-parse --show-toplevel)"
if [[ "$(realpath "$GIT_ROOT")" != "$(realpath "$SOURCE")" ]]; then
    echo "ERROR: Earlgrey path is not the root of its own Git worktree."
    echo "Expected: $(realpath "$SOURCE")"
    echo "Actual:   $(realpath "$GIT_ROOT")"
    exit 1
fi

echo "PHASE 1 — SUBMODULE IDENTITY"

git -C "$PROJECT" submodule status -- resources/opentitan-earlgrey \
    | tee "$OUT/submodule-status.txt"

git config -f "$PROJECT/.gitmodules" --list \
    | tee "$OUT/all-submodule-config.txt"

git -C "$SOURCE" rev-parse HEAD | tee "$OUT/git-head.txt"
git -C "$SOURCE" branch --show-current | tee "$OUT/git-branch.txt"
git -C "$SOURCE" remote -v | tee "$OUT/git-remotes.txt"
git -C "$SOURCE" status --short --branch \
    | tee "$OUT/git-status.txt"
git -C "$SOURCE" log -1 --format=fuller \
    > "$OUT/git-last-commit.txt"

git -C "$SOURCE" describe --tags --always --dirty \
    | tee "$OUT/git-description.txt"

git -C "$SOURCE" submodule status \
    > "$OUT/nested-submodules.txt" 2>&1 || true

echo
echo "PHASE 2 — SOURCE INVENTORY"

python3 - "$SOURCE" "$OUT" <<'PY'
import os
import sys
import csv
from collections import Counter

root = os.path.realpath(sys.argv[1])
out = sys.argv[2]

files = []
categories = Counter()
extensions = Counter()
topdirs = Counter()
total_bytes = 0

skip_dirs = {".git", ".cache"}

def classify(path):
    p = path.lower()

    if "/ip_autogen/" in "/" + p or "/autogen/" in "/" + p:
        return "generated_rtl"
    if any(x in p for x in ("/fpv/", "/formal/", "assertion", "property")):
        return "formal_verification"
    if any(x in p for x in ("/dv/", "testplan", "uvm")):
        return "design_verification"
    if any(x in p for x in ("/sw/", "boot_rom", "rom_ext", "silicon_creator")):
        return "firmware_software"
    if any(x in p for x in ("/hw/ip/", "/hw/top_", ".sv", ".v")):
        return "hardware_rtl"
    if any(x in p for x in (".hjson", ".ipcfg", ".core")):
        return "hardware_configuration"
    if any(x in p for x in ("/doc/", ".md")):
        return "documentation"
    if any(x in p for x in ("/util/", "/tools/", "bazel", "fusesoc")):
        return "build_tooling"
    if any(x in p for x in (".sdc", ".xdc", ".lef", "constraint")):
        return "physical_design"
    return "other"

for base, dirs, names in os.walk(root):
    dirs[:] = sorted(d for d in dirs if d not in skip_dirs)

    for name in names:
        path = os.path.join(base, name)
        rel = os.path.relpath(path, root)

        try:
            size = os.path.getsize(path)
        except OSError:
            size = -1

        ext = os.path.splitext(name)[1].lower() or "[no-extension]"
        category = classify(rel)

        files.append((rel, size, ext, category))
        categories[category] += 1
        extensions[ext] += 1
        topdirs[rel.split(os.sep)[0]] += 1
        total_bytes += max(size, 0)

with open(os.path.join(out, "file-inventory.csv"), "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["path", "bytes", "extension", "category"])
    w.writerows(sorted(files))

def write_counter(filename, counter, key_name):
    with open(os.path.join(out, filename), "w") as f:
        f.write(f"{key_name},files\n")
        for k, v in sorted(counter.items()):
            f.write(f"{k},{v}\n")

write_counter("category-counts.csv", categories, "category")
write_counter("extension-counts.csv", extensions, "extension")
write_counter("top-directory-counts.csv", topdirs, "directory")

with open(os.path.join(out, "inventory-summary.txt"), "w") as f:
    f.write(f"Total files: {len(files)}\n")
    f.write(f"Total bytes: {total_bytes}\n")
    f.write(f"Unique extensions: {len(extensions)}\n\n")
    f.write("CATEGORY COUNTS\n")
    for k, v in sorted(categories.items()):
        f.write(f"{k}: {v}\n")
    f.write("\nTOP-LEVEL DIRECTORIES\n")
    for k, v in sorted(topdirs.items()):
        f.write(f"{k}: {v}\n")

print("Total files:", len(files))
print("Total bytes:", total_bytes)
print("Categories:")
for k, v in sorted(categories.items()):
    print(f"  {k}: {v}")
PY

echo
echo "PHASE 3 — HARDWARE IP INVENTORY"

for directory in hw/ip hw/ip_autogen; do
    echo "=== $directory ==="
    if [[ -d "$SOURCE/$directory" ]]; then
        find "$SOURCE/$directory" -mindepth 1 -maxdepth 1 \
            -type d -printf '%f\n' | sort
    else
        echo "NOT PRESENT"
    fi
done | tee "$OUT/ip-directory-inventory.txt"

echo
echo "PHASE 4 — TOP-LEVEL HARDWARE"

for path in \
    hw/top_earlgrey \
    hw/top_earlgrey/data \
    hw/top_earlgrey/rtl \
    hw/top_earlgrey/rtl/autogen \
    hw/top_earlgrey/dv \
    hw/top_earlgrey/fpv \
    hw/top_earlgrey/data/top_earlgrey.hjson \
    hw/top_earlgrey/data/xbar_main.hjson \
    hw/top_earlgrey/data/xbar_peri.hjson
do
    [[ -e "$SOURCE/$path" ]] && state=PRESENT || state=MISSING
    printf '%-10s %s\n' "$state" "$path"
done | tee "$OUT/top-level-presence.txt"

echo
echo "PHASE 5 — CPU, INTERCONNECT, SECURITY AND PLATFORM BLOCKS"

PATTERN='ibex|tlul|crossbar|xbar|pwrmgr|clkmgr|rstmgr|pinmux|life_cycle|lc_ctrl|otp_ctrl|alert_handler|keymgr|kmac|hmac|aes|edn|entropy|csrng|rom_ctrl|sram_ctrl|flash_ctrl|scramble|watchdog|gpio|uart|spi|i2c|usb|pattgen|timer|rv_timer|sysrst|aon_timer|pwm|sensor_ctrl|entropy_src'

if command -v rg >/dev/null 2>&1; then
    rg -n -i "$PATTERN" "$SOURCE/hw" \
        --glob '*.hjson' --glob '*.md' --glob '*.sv' \
        --glob '*.v' --glob '*.yaml' --glob '*.yml' \
        > "$OUT/platform-component-matches.txt" 2>/dev/null || true
else
    grep -RniE "$PATTERN" "$SOURCE/hw" \
        --include='*.hjson' --include='*.md' \
        --include='*.sv' --include='*.v' \
        --include='*.yaml' --include='*.yml' \
        > "$OUT/platform-component-matches.txt" 2>/dev/null || true
fi

echo "Component matches: $(wc -l < "$OUT/platform-component-matches.txt")"

echo
echo "PHASE 6 — FIRMWARE AND SOFTWARE"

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
    [[ -e "$SOURCE/$path" ]] && state=PRESENT || state=MISSING
    printf '%-10s %s\n' "$state" "$path"
done | tee "$OUT/software-presence.txt"

echo
echo "PHASE 7 — VERIFICATION INFRASTRUCTURE"

for path in \
    hw/top_earlgrey/dv \
    hw/top_earlgrey/dv/tb \
    hw/top_earlgrey/dv/env \
    hw/top_earlgrey/dv/tests \
    hw/top_earlgrey/fpv \
    hw/top_earlgrey/lint \
    hw/ip/prim/dv \
    hw/ip/prim/fpv
do
    [[ -e "$SOURCE/$path" ]] && state=PRESENT || state=MISSING
    printf '%-10s %s\n' "$state" "$path"
done | tee "$OUT/verification-presence.txt"

echo
echo "PHASE 8 — BUILD AND SIMULATION ENTRY POINTS"

find "$SOURCE" -maxdepth 5 -type f \
    \( -name BUILD -o -name BUILD.bazel \
    -o -name WORKSPACE -o -name MODULE.bazel \
    -o -name Makefile -o -name '*.core' \
    -o -name '*sim_cfg*.hjson' \
    -o -name dvsim.py -o -name topgen.py \
    -o -name '.bazelversion' \) \
    -not -path '*/.git/*' -print | sort \
    > "$OUT/build-entry-points.txt"

cat "$OUT/build-entry-points.txt"

echo
echo "PHASE 9 — HARDWARE SPECIFICATIONS AND TEST PLANS"

find "$SOURCE/hw" -type f \
    \( -iname '*README*' -o -iname '*specification*' \
    -o -iname '*_dv*.md' -o -iname '*_testplan*.md' \
    -o -iname '*_reg*.hjson' \) \
    -not -path '*/.git/*' -print | sort \
    > "$OUT/hardware-specification-files.txt"

echo "Specification/test-plan files: $(wc -l < "$OUT/hardware-specification-files.txt")"

echo
echo "PHASE 10 — IMPORTED COPY COMPARISON"

if [[ -d "$IMPORTED" ]]; then
    echo "Imported copy exists: $IMPORTED"
    echo "Canonical revision: $(git -C "$SOURCE" rev-parse HEAD)"
    echo "Imported copy Git HEAD: $(git -C "$IMPORTED" rev-parse HEAD 2>/dev/null || echo unavailable)"

    if git -C "$IMPORTED" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        IMPORTED_ROOT="$(git -C "$IMPORTED" rev-parse --show-toplevel)"
        echo "Imported Git root: $IMPORTED_ROOT"
    fi

    python3 - "$SOURCE" "$IMPORTED" "$OUT" <<'PY'
import os
import sys
import hashlib
import csv

a, b, out = map(os.path.realpath, sys.argv[1:])

def scan(root):
    result = {}
    for base, dirs, names in os.walk(root):
        dirs[:] = sorted(d for d in dirs if d != ".git")
        for name in names:
            p = os.path.join(base, name)
            rel = os.path.relpath(p, root)
            try:
                h = hashlib.sha256()
                with open(p, "rb") as f:
                    for chunk in iter(lambda: f.read(1024 * 1024), b""):
                        h.update(chunk)
                result[rel] = h.hexdigest()
            except OSError:
                result[rel] = "UNREADABLE"
    return result

left = scan(a)
right = scan(b)

only_a = sorted(set(left) - set(right))
only_b = sorted(set(right) - set(left))
different = sorted(k for k in set(left) & set(right) if left[k] != right[k])

with open(os.path.join(out, "import-copy-comparison.csv"), "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["path", "comparison"])
    for p in only_a:
        w.writerow([p, "CANONICAL_ONLY"])
    for p in only_b:
        w.writerow([p, "IMPORTED_ONLY"])
    for p in different:
        w.writerow([p, "CONTENT_DIFFERS"])

with open(os.path.join(out, "import-copy-comparison.txt"), "w") as f:
    f.write(f"Canonical files: {len(left)}\n")
    f.write(f"Imported files: {len(right)}\n")
    f.write(f"Canonical only: {len(only_a)}\n")
    f.write(f"Imported only: {len(only_b)}\n")
    f.write(f"Different content: {len(different)}\n")

print(open(os.path.join(out, "import-copy-comparison.txt")).read())
PY
else
    echo "No imported copy found."
    echo "No comparison performed."
fi | tee "$OUT/import-copy-status.txt"

echo
echo "PHASE 11 — DEPENDENCY AND RESOURCE MANIFESTS"

find "$SOURCE" -type f \
    \( -name '*lock*' -o -name 'requirements*.txt' \
    -o -name 'Pipfile*' -o -name 'MODULE.bazel' \
    -o -name 'WORKSPACE*' -o -name 'west.yml' \
    -o -name '.bazelversion' -o -name '*.bzl' \) \
    -not -path '*/.git/*' -print | sort \
    > "$OUT/dependency-files.txt"

echo "Dependency/build manifest files: $(wc -l < "$OUT/dependency-files.txt")"

echo
echo "PHASE 12 — REPORT"

{
    echo "# Earlgrey Existing Capabilities Audit V2"
    echo
    echo "- Generated: $(date --iso-8601=seconds)"
    echo "- Canonical source: $SOURCE"
    echo "- Git revision: $(git -C "$SOURCE" rev-parse HEAD)"
    echo "- Branch: $(git -C "$SOURCE" branch --show-current)"
    echo "- Description: $(git -C "$SOURCE" describe --tags --always --dirty)"
    echo
    echo "## Inventory totals"
    cat "$OUT/inventory-summary.txt"
    echo
    echo "## Earlgrey IP directories"
    cat "$OUT/ip-directory-inventory.txt"
    echo
    echo "## Top-level hardware"
    cat "$OUT/top-level-presence.txt"
    echo
    echo "## Software"
    cat "$OUT/software-presence.txt"
    echo
    echo "## Verification infrastructure"
    cat "$OUT/verification-presence.txt"
    echo
    echo "## Imported copy comparison"
    cat "$OUT/import-copy-status.txt"
    echo
    echo "## Build and simulation entry points"
    cat "$OUT/build-entry-points.txt"
    echo
    echo "## Interpretation limitations"
    echo "- Inventory and text matches do not prove successful elaboration."
    echo "- Generated RTL presence does not prove that it is current or buildable."
    echo "- Testbench presence does not prove tests passed."
    echo "- Firmware presence does not prove it was built or executed."
    echo "- Earlgrey is not assumed to model Tensor G3 or Zuma."
    echo "- No imported source files were modified."
    echo "- No build, simulation, commit, push, flash or reboot was performed."
} > "$OUT/REPORT.md"

echo
echo "PHASE 13 — CHECKSUMS"

find "$OUT" -maxdepth 1 -type f ! -name SHA256SUMS.txt \
    -print0 | sort -z | xargs -0 -r sha256sum \
    > "$OUT/SHA256SUMS.txt"

echo
echo "============================================================"
echo "EARLGREY V2 INVENTORY COMPLETE"
echo "============================================================"
echo "Report:       $OUT/REPORT.md"
echo "IP inventory: $OUT/ip-directory-inventory.txt"
echo "Components:   $OUT/platform-component-matches.txt"
echo "File list:    $OUT/file-inventory.csv"
echo "Copy compare: $OUT/import-copy-comparison.txt"
echo "Checksums:    $OUT/SHA256SUMS.txt"
echo "Log:          $LOG"
echo
echo "RESULT: READ-ONLY AUDIT COMPLETE."
