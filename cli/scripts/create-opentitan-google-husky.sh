#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
RESOURCES="$PROJECT/resources"
LOG_DIR="$PROJECT/cli/log"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$LOG_DIR/opentitan-google-husky-create-$STAMP.log"

TARGET="$RESOURCES/opentitan-google-husky"
STAGE="$RESOURCES/.opentitan-google-husky.stage-$STAMP"

mkdir -p "$LOG_DIR" "$RESOURCES"

log() {
    printf '[%s] %s\n' "$(date '+%F %T %z')" "$*"
}

fail() {
    log "ERROR: $*"
    exit 1
}

main() {
    log "OPENTITAN GOOGLE HUSKY INTEGRATION PROJECT"
    log "Project: $PROJECT"
    log "Target:  $TARGET"
    log "Stage:   $STAGE"
    log "Log:     $LOG"
    log "Mode: copy-only; original repositories remain untouched."

    [[ -d "$PROJECT" ]] || fail "Project directory does not exist."
    [[ -d "$RESOURCES" ]] || fail "Resources directory does not exist."
    [[ ! -e "$TARGET" ]] || fail "Target already exists; refusing to overwrite: $TARGET"
    [[ ! -e "$STAGE" ]] || fail "Staging path already exists: $STAGE"

    command -v git >/dev/null 2>&1 || fail "git is required."
    command -v python3 >/dev/null 2>&1 || fail "python3 is required."

    declare -a NAMES=(
        "omarchy"
        "omamobile"
        "linux-omamobile"
        "opentitan-earlgrey"
    )

    declare -a URLS=(
        "https://github.com/mikethi/omarchy.git"
        "https://github.com/mikethi/omamobile.git"
        "https://github.com/mikethi/linux-omamobile.git"
        "https://github.com/lowRISC/opentitan.git"
    )

    declare -a BRANCHES=(
        "quattro"
        "main"
        "omamobile"
        "earlgrey_1.0.0"
    )

    log "Checking source repositories and recording their current state."

    for i in "${!NAMES[@]}"; do
        name="${NAMES[$i]}"
        source="$RESOURCES/$name"

        [[ -d "$source" ]] || fail "Missing source repository: $source"
        git -C "$source" rev-parse --is-inside-work-tree >/dev/null 2>&1 \
            || fail "Not a Git working tree: $source"

        actual_url="$(git -C "$source" remote get-url origin)"
        actual_branch="$(git -C "$source" branch --show-current)"
        actual_head="$(git -C "$source" rev-parse HEAD)"

        [[ "$actual_url" == "${URLS[$i]}" ]] \
            || fail "Unexpected origin for $name: $actual_url"

        [[ "$actual_branch" == "${BRANCHES[$i]}" ]] \
            || fail "Unexpected branch for $name: $actual_branch"

        log "SOURCE: $name"
        log "  origin: $actual_url"
        log "  branch: $actual_branch"
        log "  HEAD:   $actual_head"

        if [[ -n "$(git -C "$source" status --porcelain)" ]]; then
            log "  working tree: MODIFIED OR HAS UNTRACKED FILES; these will be copied."
        else
            log "  working tree: clean."
        fi

        submodules="$(git -C "$source" submodule status 2>/dev/null || true)"
        if [[ -n "$submodules" ]]; then
            log "  submodule status:"
            while IFS= read -r line; do
                log "    $line"
            done <<< "$submodules"
        else
            log "  submodules: no entries reported."
        fi
    done

    mkdir -p "$STAGE/imports" \
             "$STAGE/hw/top_google_husky" \
             "$STAGE/hw/ip" \
             "$STAGE/hw/google_husky" \
             "$STAGE/sw/device" \
             "$STAGE/dv" \
             "$STAGE/formal" \
             "$STAGE/tests" \
             "$STAGE/configs" \
             "$STAGE/scripts" \
             "$STAGE/docs" \
             "$STAGE/manifests"

    log "Copying all four source working trees."
    log "Git metadata directories are excluded; source files and working-tree changes are retained."

    python3 - "$RESOURCES" "$STAGE" <<'PY'
import hashlib
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

resources = Path(sys.argv[1])
stage = Path(sys.argv[2])

sources = [
    ("omarchy", "https://github.com/mikethi/omarchy.git", "quattro"),
    ("omamobile", "https://github.com/mikethi/omamobile.git", "main"),
    ("linux-omamobile", "https://github.com/mikethi/linux-omamobile.git", "omamobile"),
    ("opentitan-earlgrey", "https://github.com/lowRISC/opentitan.git", "earlgrey_1.0.0"),
]

def git(path, *args):
    return subprocess.check_output(
        ["git", "-C", str(path), *args],
        text=True,
        stderr=subprocess.DEVNULL
    ).strip()

def ignore_git_metadata(directory, names):
    return [name for name in names if name == ".git"]

provenance = []
file_manifest = []

for name, expected_url, expected_branch in sources:
    source = resources / name
    destination = stage / "imports" / name

    origin = git(source, "remote", "get-url", "origin")
    branch = git(source, "branch", "--show-current")
    commit = git(source, "rev-parse", "HEAD")
    describe = subprocess.run(
        ["git", "-C", str(source), "describe", "--always", "--tags", "--dirty"],
        text=True, capture_output=True
    ).stdout.strip()
    status = git(source, "status", "--porcelain")
    submodules = subprocess.run(
        ["git", "-C", str(source), "submodule", "status"],
        text=True, capture_output=True
    ).stdout.strip()

    if origin != expected_url or branch != expected_branch:
        raise RuntimeError(f"Source identity changed during copy preparation: {name}")

    shutil.copytree(
        source,
        destination,
        symlinks=True,
        ignore=ignore_git_metadata
    )

    provenance.append({
        "name": name,
        "origin": origin,
        "branch": branch,
        "commit": commit,
        "describe": describe,
        "working_tree_status_porcelain": status.splitlines(),
        "submodule_status": submodules.splitlines(),
        "copied_to": f"imports/{name}",
        "git_metadata_copied": False,
    })

    for root, dirs, files in os.walk(destination, followlinks=False):
        dirs.sort()
        files.sort()

        for entry in dirs + files:
            path = Path(root) / entry
            relative = path.relative_to(stage).as_posix()

            if path.is_symlink():
                file_manifest.append({
                    "path": relative,
                    "type": "symlink",
                    "target": os.readlink(path),
                })
                continue

            if not path.is_file():
                continue

            digest = hashlib.sha256()
            with path.open("rb") as stream:
                for chunk in iter(lambda: stream.read(1024 * 1024), b""):
                    digest.update(chunk)

            file_manifest.append({
                "path": relative,
                "type": "file",
                "size_bytes": path.stat().st_size,
                "sha256": digest.hexdigest(),
            })

    print(f"Copied and inventoried: {name}", flush=True)

(stage / "manifests" / "source-provenance.json").write_text(
    json.dumps(provenance, indent=2) + "\n"
)

(stage / "manifests" / "sha256-files.json").write_text(
    json.dumps(file_manifest, indent=2) + "\n"
)

with (stage / "manifests" / "sha256-files.txt").open("w") as out:
    for item in file_manifest:
        if item["type"] == "file":
            out.write(f'{item["sha256"]}  {item["path"]}\n')
        else:
            out.write(f'SYMLINK -> {item["target"]}  {item["path"]}\n')

print(f"Manifest entries: {len(file_manifest)}", flush=True)
PY

    log "Writing integration project documentation."

    cat > "$STAGE/README.md" <<'README'
# OpenTitan Google Husky Integration Workspace

This directory is an independent integration workspace for research and
development around the Google Pixel 8 Pro (Husky), Tensor G3 (Zuma / GS301),
and the surrounding boot, security, firmware, kernel, and hardware stack.

## Source preservation

The original repositories remain independently available under the parent
project's `resources/` directory. Their current working-tree contents were
copied into `imports/`; their `.git` metadata was not copied.

See `manifests/source-provenance.json` for repository URLs, branches, commit
IDs, working-tree status, and submodule status.

See `manifests/sha256-files.json` and `manifests/sha256-files.txt` for the
copied-file inventory and hashes.

## Imported references

- `imports/omarchy/` — Omarchy project sources.
- `imports/omamobile/` — Omamobile device and integration sources.
- `imports/linux-omamobile/` — Linux kernel and device-tree sources.
- `imports/opentitan-earlgrey/` — historical lowRISC OpenTitan Earlgrey reference.

## Important hardware distinction

The imported Earlgrey tree is an open-source OpenTitan reference implementation.
It is not the proprietary Google Titan M2 design, and it does not establish
Titan M2 RTL, microarchitecture, firmware equivalence, or silicon behavior.

Any Google-Husky-specific hardware model must be backed by identifiable
sources, documented assumptions, and explicit validation evidence.

## Workspace layout

- `hw/` — future hardware descriptions and integration boundaries.
- `sw/device/` — future device-side software models and interfaces.
- `dv/` — design verification.
- `formal/` — formal properties and verification work.
- `tests/` — integration and regression tests.
- `configs/` — independent configuration variants.
- `scripts/` — project-local automation.
- `docs/` — architecture and implementation plans.
- `manifests/` — provenance and integrity inventories.

## Evidence levels

Keep these categories separate in all documentation and test reports:

1. Source-level evidence.
2. Software model and functional simulation.
3. RTL simulation and verification.
4. Emulation or virtual-platform execution.
5. Hardware-in-the-loop testing.
6. Physical-device and silicon evidence.

A successful software simulation is not proof of physical hardware equivalence
or successful device boot. An unlocked bootloader or successful image flash is
not, by itself, proof of a successful boot.

## Initial state

This workspace is an imported-source and planning baseline. No hardware
implementation, build, flash, commit, push, or device operation is performed
by the creation script.
README

    cat > "$STAGE/docs/IMPLEMENTATION-PLAN.md" <<'PLAN'
# Google Husky Hardware Integration — Implementation Plan

## 1. Establish source truth

- Preserve all imported source snapshots and provenance.
- Inventory DTS, DTSI, DTSO, YAML, JSON, Kconfig, driver, firmware, and build
  integration files across all imports.
- Compare file contents and hashes; do not infer equivalence from filenames.
- Identify submodules and any source dependencies not present in the imports.
- Keep upstream/reference material distinct from Google-specific evidence.

## 2. Define the hardware boundary

Create explicit component boundaries for:

- Tensor G3 / Zuma application processor.
- Titan M2 security processor and its externally observable interfaces.
- Boot ROM, bootloader, AVB, verified boot, and dm-verity.
- UFS storage and power-management behavior.
- Mali-G715 graphics.
- Display, camera, audio, and AoC.
- Sensors and sensor hubs.
- GNSS, modem, and Wi-Fi.
- Power, clocks, reset, thermal management, and watchdog behavior.

For every component, record the source of each claimed property and classify
it as documented, inferred, modeled, simulated, or physically verified.

## 3. Separate implementation tracks

Maintain separate configurations and evidence for:

- Source-derived software models.
- Device-tree and kernel integration.
- RTL blocks with available source.
- OpenTitan reference infrastructure.
- Google-Husky-specific models whose implementation is independently justified.
- Virtual platform and QEMU integration.
- Hardware-in-the-loop and physical-device testing.

Do not merge incompatible build variants merely to produce one nominal build.

## 4. Security and boot validation

Develop a traceable model of the boot chain, including:

- Boot stages and trust boundaries.
- Image headers and partition relationships.
- AVB metadata and signature verification.
- dm-verity configuration and runtime behavior.
- Watchdog and reset paths.
- Security processor interfaces and provisioning boundaries.

A model must not be reported as physical Titan M2 behavior without supporting
implementation evidence.

## 5. Verification strategy

For each modeled component, define:

- Inputs, outputs, state, timing, and reset behavior.
- Error and fault behavior.
- Relevant device-tree bindings and driver interfaces.
- Unit and integration tests.
- Observable traces and expected results.
- Evidence level and known gaps.

## 6. Milestones

1. Complete imported-source inventory and provenance validation.
2. Compare DTS/DTSI/DTSO and hardware integration references.
3. Produce the component and interface map.
4. Define simulation and emulation boundaries.
5. Select reusable OpenTitan verification infrastructure without conflating
   Earlgrey with Titan M2.
6. Implement source-backed models incrementally.
7. Validate software, RTL, virtual-platform, and physical-device behavior
   independently.
8. Maintain a gap register separating unknown, inferred, modeled, and proven
   properties.

## 7. Current status

The integration workspace has been created from copied source trees.
Hardware implementation and validation have not yet been performed.
PLAN

    cat > "$STAGE/docs/EVIDENCE-REGISTER.md" <<'EVIDENCE'
# Evidence Register

| Area | Current evidence | Required next evidence |
|---|---|---|
| Zuma / Tensor G3 | Imported source references | Component and interface traceability |
| Titan M2 | No proprietary RTL equivalence established | Public interface evidence and explicitly bounded model |
| Earlgrey | Historical OpenTitan source import | Reusable infrastructure assessment |
| Device tree | Kernel and Omarchy source imports | Cross-repository DTS/DTSI/DTSO comparison |
| Kernel drivers | Linux source import | Binding-to-driver-to-hardware traceability |
| Boot chain | Planning baseline only | Image, AVB, dm-verity, watchdog and boot-stage evidence |
| Virtual platform | Not implemented | Defined component models and testable interfaces |
| Physical device | Not tested by this script | Reproducible device-side evidence |
EVIDENCE

    log "Verifying required project files and imported repositories."

    for name in "${NAMES[@]}"; do
        [[ -d "$STAGE/imports/$name" ]] || fail "Import missing: $name"
    done

    [[ -s "$STAGE/README.md" ]] || fail "README creation failed."
    [[ -s "$STAGE/docs/IMPLEMENTATION-PLAN.md" ]] || fail "Plan creation failed."
    [[ -s "$STAGE/manifests/source-provenance.json" ]] || fail "Provenance manifest missing."
    [[ -s "$STAGE/manifests/sha256-files.json" ]] || fail "File manifest missing."

    log "Publishing completed staging directory without overwriting anything."
    mv -- "$STAGE" "$TARGET"

    log "SUCCESS: integration workspace created."
    log "Target: $TARGET"
    log "README: $TARGET/README.md"
    log "Plan:   $TARGET/docs/IMPLEMENTATION-PLAN.md"
    log "Source provenance: $TARGET/manifests/source-provenance.json"
    log "File hashes: $TARGET/manifests/sha256-files.txt"
    log "No original repository was modified."
    log "No build, flash, commit, push, or reboot was performed."
}

main "$@" 2>&1 | tee -a "$LOG"
