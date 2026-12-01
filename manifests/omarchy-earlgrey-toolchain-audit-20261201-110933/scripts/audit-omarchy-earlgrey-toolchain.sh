#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

REPO="$HOME/zuma-husky-virtual-hardware-lab"
OMARCHY="$REPO/resources/omarchy"
EARLGREY="$REPO/resources/opentitan-earlgrey"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$HOME/logs/omarchy-earlgrey-toolchain-audit-$STAMP.log"

mkdir -p "$HOME/logs"
exec > >(tee -a "$LOG") 2>&1

section() { printf '\n===== %s =====\n' "$1"; }
show_file() {
    local f="$1" max="${2:-100}"
    if [[ -f "$f" ]]; then
        echo "--- $f ---"
        sed -n "1,${max}p" "$f"
    fi
}

section "OMARCHY / EARLGREY TOOLCHAIN DISCOVERY"
date --iso-8601=seconds
echo "Repository: $REPO"
echo "Log: $LOG"
echo "MODE: READ-ONLY"
echo "No package installation, source edits, builds, simulations, commits, pushes or device operations."

[[ -d "$REPO/.git" || -f "$REPO/.git" ]] || {
    echo "ERROR: repository not found: $REPO"
    exit 1
}
[[ -d "$OMARCHY" ]] || {
    echo "ERROR: Omarchy submodule missing: $OMARCHY"
    exit 1
}
[[ -d "$EARLGREY" ]] || {
    echo "ERROR: Earlgrey submodule missing: $EARLGREY"
    exit 1
}

section "1. HOST ENVIRONMENT"
cat /etc/os-release 2>/dev/null || true
uname -a
printf '\nUser: '; id
printf '\nMemory:\n'; free -h 2>&1 || true
printf '\nFilesystem:\n'; df -h "$HOME" "$REPO" 2>&1 || true
printf '\nCPU:\n'; getconf _NPROCESSORS_ONLN 2>/dev/null || true

section "2. REPOSITORY AND SUBMODULE PINS"
git -C "$REPO" status --short --branch
git -C "$REPO" rev-parse HEAD
git -C "$REPO" remote -v
git -C "$REPO" submodule status
echo
echo "--- Omarchy ---"
git -C "$OMARCHY" rev-parse HEAD
git -C "$OMARCHY" branch --show-current
git -C "$OMARCHY" status --short
echo
echo "--- Canonical Earlgrey ---"
git -C "$EARLGREY" rev-parse HEAD
git -C "$EARLGREY" branch --show-current
git -C "$EARLGREY" status --short

section "3. OMARCHY TOOLCHAIN / PACKAGE DEFINITIONS"
echo "Omarchy top-level:"
find "$OMARCHY" -maxdepth 2 -type f \
    ! -path '*/.git/*' -printf '%P\n' 2>/dev/null |
    sort | head -n 180

echo
echo "Potential package, runtime and container manifests:"
find "$OMARCHY" -type f \
    \( -iname 'Dockerfile*' -o -iname 'Containerfile*' \
       -o -iname '*compose*.yml' -o -iname '*compose*.yaml' \
       -o -iname 'mise.toml' -o -iname '.tool-versions' \
       -o -iname 'packages' -o -iname '*packages*.txt' \
       -o -iname '*packages*.list' -o -iname '*install*.sh' \
       -o -iname '*development*' -o -iname '*docker*' \) \
    ! -path '*/.git/*' -print 2>/dev/null |
    sort | head -n 240

echo
echo "Relevant Omarchy references:"
grep -RInE \
    'docker|podman|mise|bazel|bazelisk|verilator|fusesoc|iverilog|systemverilog|gcc|clang|python' \
    "$OMARCHY/bin" "$OMARCHY/install" "$OMARCHY/default" \
    "$OMARCHY/config" "$OMARCHY/manual" \
    --exclude-dir=.git --exclude='*.lock' --exclude='*.svg' \
    2>/dev/null | head -n 240 || true

section "4. EARLGREY SIMULATION ENTRY POINTS"
for f in \
    "$EARLGREY/README.md" \
    "$EARLGREY/GettingStarted.md" \
    "$EARLGREY/apt-requirements.txt" \
    "$EARLGREY/python-requirements.txt" \
    "$EARLGREY/.bazelversion" \
    "$EARLGREY/.bazelrc" \
    "$EARLGREY/bazelisk.sh" \
    "$EARLGREY/util/dvsim/README.md" \
    "$EARLGREY/hw/top_earlgrey/dv/chip_sim_cfg.hjson"; do
    show_file "$f" 100
done

echo
echo "Simulation and toolchain files:"
find "$EARLGREY" -maxdepth 5 -type f \
    \( -iname '*verilator*' -o -iname '*fusesoc*' \
       -iname '*bazel*' -o -iname '*sim*cfg*.hjson' \
       -iname '*testplan*' -o -iname '*requirements*.txt' \
       -iname 'Dockerfile*' -o -iname 'Containerfile*' \
       -iname '*toolchain*' \) \
    ! -path '*/.git/*' -print 2>/dev/null |
    sort | head -n 240

echo
echo "Relevant Earlgrey build/test references:"
grep -RInE \
    'bazelisk|bazel test|fusesoc|verilator|dvsim|chip_sim_cfg|uart_smoketest_sim_verilator|python-requirements|apt-requirements' \
    "$EARLGREY" \
    --exclude-dir=.git --exclude-dir=build --exclude-dir=bazel-* \
    --exclude='*.json' --exclude='*.xml' \
    2>/dev/null | head -n 260 || true

section "5. EXISTING PROJECT CONTAINER / TOOLCHAIN CONFIGURATION"
find "$REPO" -path '*/.git' -prune -o \
    -path '*/build' -prune -o \
    -path '*/bazel-*' -prune -o \
    -type f \( -iname 'Dockerfile*' -o -iname 'Containerfile*' \
       -o -iname '*compose*.yml' -o -iname '*compose*.yaml' \
       -o -iname 'mise.toml' -o -iname '.tool-versions' \
       -o -iname '*toolchain*.lock' -o -iname '*container*.sh' \
       -o -iname '*simulation*.sh' \) -print 2>/dev/null |
    sort | head -n 240

section "6. CONTAINER RUNTIME AVAILABILITY"
for cmd in docker podman buildah; do
    if command -v "$cmd" >/dev/null 2>&1; then
        echo "FOUND $cmd: $(command -v "$cmd")"
        "$cmd" --version 2>&1 | head -n 3 || true
    else
        echo "MISSING $cmd"
    fi
done

echo
echo "--- Docker daemon access (read-only info) ---"
if command -v docker >/dev/null 2>&1; then
    timeout 12 docker info \
        --format 'Server={{.ServerVersion}} OS={{.OperatingSystem}} Arch={{.Architecture}} Root={{.DockerRootDir}}' \
        2>&1 || true
fi

echo
echo "--- Podman host information ---"
if command -v podman >/dev/null 2>&1; then
    timeout 12 podman info --format \
        'Version={{.Version.Version}} Rootless={{.Host.Security.Rootless}} Runtime={{.Host.OCIRuntime.Name}}' \
        2>&1 || true
fi

section "7. CURRENT LOCAL TOOL AVAILABILITY"
for cmd in bazel bazelisk verilator fusesoc iverilog vvp yosys \
           python3 pip3 gcc g++ make cmake ninja git curl wget \
           dtc; do
    if command -v "$cmd" >/dev/null 2>&1; then
        printf 'FOUND   %-12s %s\n' "$cmd" "$(command -v "$cmd")"
    else
        printf 'MISSING %s\n' "$cmd"
    fi
done

section "8. EXISTING OMARCHY-RELATED PROJECT NOTES"
grep -RInE \
    'Omarchy|omarchy|Verilator|FuseSoC|Bazel|container|Docker|Podman|Earlgrey' \
    "$REPO/docs" "$REPO/cli" "$REPO/README.md" \
    --exclude-dir=.git 2>/dev/null |
    head -n 240 || true

section "9. PINNED SOURCE IDENTIFIERS"
printf 'Omarchy HEAD:  '
git -C "$OMARCHY" rev-parse HEAD
printf 'Earlgrey HEAD: '
git -C "$EARLGREY" rev-parse HEAD
printf 'Earlgrey describe: '
git -C "$EARLGREY" describe --always --tags 2>/dev/null || true

section "10. RESULT"
echo "This audit did not install or modify anything."
echo "Review the Omarchy package definitions and Earlgrey build entry points"
echo "before selecting a container base image and pinning tool versions."
echo "Log: $LOG"
