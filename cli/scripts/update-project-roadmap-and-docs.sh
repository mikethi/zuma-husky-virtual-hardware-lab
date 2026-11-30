#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG_DIR="$PROJECT/cli/log"
LOG="$LOG_DIR/project-roadmap-update-$STAMP.log"
BACKUP="$LOG_DIR/project-roadmap-backup-$STAMP"
REPORT="$LOG_DIR/project-roadmap-report-$STAMP.txt"

[[ -d "$PROJECT/.git" ]] || {
    echo "ERROR: Not a Git repository: $PROJECT"
    exit 1
}

mkdir -p "$PROJECT/cli/scripts" "$LOG_DIR" "$BACKUP"
touch "$LOG"
exec > >(tee -a "$LOG") 2>&1

echo "ZUMA / HUSKY PROJECT DOCUMENTATION UPDATE"
echo "Started: $(date -Is)"
echo "Project: $PROJECT"
echo "Backup:  $BACKUP"
echo

export PROJECT STAMP BACKUP REPORT

python3 - <<'PY'
import os
import shutil
from pathlib import Path

root = Path(os.environ["PROJECT"])
backup_root = Path(os.environ["BACKUP"])
report_path = Path(os.environ["REPORT"])
stamp = os.environ["STAMP"]

changed = []
created = []
unchanged = []
errors = []

def backup_file(path):
    rel = path.relative_to(root)
    dest = backup_root / rel
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(path, dest)

def write_file(rel, content, overwrite=False):
    path = root / rel
    path.parent.mkdir(parents=True, exist_ok=True)
    content = content.rstrip() + "\n"

    if path.exists():
        old = path.read_text(encoding="utf-8", errors="replace")
        if old == content:
            unchanged.append(rel)
            return

        if not overwrite:
            unchanged.append(rel + " (existing file preserved)")
            return

        backup_file(path)
        path.write_text(content, encoding="utf-8")
        changed.append(rel)
    else:
        path.write_text(content, encoding="utf-8")
        created.append(rel)

def managed_section(rel, marker, section, insert_before=None):
    path = root / rel
    path.parent.mkdir(parents=True, exist_ok=True)

    begin = f"<!-- BEGIN {marker} -->"
    end = f"<!-- END {marker} -->"
    block = begin + "\n" + section.strip() + "\n" + end

    if path.exists():
        old = path.read_text(encoding="utf-8", errors="replace")
    else:
        old = ""

    if begin in old and end in old:
        start = old.index(begin)
        finish = old.index(end, start) + len(end)
        new = old[:start] + block + old[finish:]
    else:
        if insert_before and insert_before in old:
            pos = old.index(insert_before)
            new = old[:pos].rstrip() + "\n\n" + block + "\n\n" + old[pos:]
        else:
            new = old.rstrip() + "\n\n" + block + "\n"

    new = new.rstrip() + "\n"

    if new == old:
        unchanged.append(rel)
        return

    if path.exists():
        backup_file(path)
        changed.append(rel)
    else:
        created.append(rel)

    path.write_text(new, encoding="utf-8")

readme_section = r"""
## Current engineering baseline

**Baseline updated:** 2026-11-30

The project has progressed beyond initial architecture definition. The following
source investigations and build activities have established an initial engineering
baseline. These results are evidence of specific activities, not proof of a
complete virtual Zuma machine or physical hardware equivalence.

### Imported source foundation

The local laboratory retains four separate imported source projects:

- Omarchy.
- Omamobile.
- Linux-Omamobile.
- OpenTitan Earlgrey.

Imported source trees are retained independently. Project-specific compatibility
logic, models, tests, manifests and integration work belong in the laboratory
integration layer unless a source change is explicitly authorized.

### Device-tree and dependency investigations

- Include-resolution V2 examined 16,014 include records.
- 8,163 records were originally resolved by the initial audit.
- 7,851 additional records were resolved by exact same-repository path matching.
- V3 verified that all inventoried source files and matched targets physically
  exist in the examined trees.
- V4 identified 8,984 lexical candidate dependency edges. These are candidates,
  not a validated runtime dependency closure.
- V7 inspected 48 kernel DTS Makefiles and identified the Husky DTB declaration,
  the Omamobile Husky device configuration and relevant DTBO build/package paths.

V7 report:
`resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md`

These audits establish source-level and build-rule evidence. They do not by
themselves establish successful compilation, correct runtime DTB selection,
bootloader acceptance or physical boot.

### Kernel build evidence

A previous Husky kernel/modules build produced a checked modules archive:

`modules-7.3.0-rc6-omamobile-push1-gc143303b9e9c.tar.zst`

Recorded SHA-256:

`6efc40bc6924d4e43b985da5e643460dd3e19d8b96644ad56740465602442816`

The archive passed its recorded Zstandard integrity check and contained 1,828
module files. This is build and packaging evidence, not proof that the kernel
boots on the physical device.

### Outstanding verification

- Complete configuration-aware dependency closure.
- Verify actual DTB and DTBO compilation and packaging.
- Establish reproducible source and toolchain provenance.
- Inspect the exact Bezel project before adopting it.
- Evaluate QEMU extension points for a Zuma machine.
- Establish boot-chain and AVB artifact correctness.
- Assess OpenTitan compatibility with Titan M2 without assuming equivalence.
- Implement and validate the UFS/pinctrl proof of concept.
- Establish physical-device reference measurements.

### Evidence policy

Every milestone must distinguish source inspection, build execution, artifact
verification, virtual execution and physical-device confirmation. A successful
virtual test or unlocked-device flash is not proof of physical hardware
equivalence or successful boot.
"""

roadmap_section = r"""
# Consolidated implementation roadmap

**Roadmap revision:** 2026-11-30

This roadmap organizes implementation into eight evidence-driven phases while
preserving the original project charter and its full-device objective.

## Phase 0 — Source foundation and reproducibility

- Preserve the four imported source projects independently.
- Record upstream URLs, branches, commits and import dates.
- Track local patches separately from imported source.
- Record kernel configuration, compiler, toolchain and build environment.
- Hash source device trees, generated DTBs, DTBOs, boot images and modules.
- Maintain manifests linking source revisions to generated artifacts.

**Exit criteria:** a source and build provenance record can reproduce and
identify each experiment.

## Phase 1 — Hardware inventory and dependency closure

- Inventory Husky and Zuma device-tree sources.
- Map devices to drivers, firmware and configuration.
- Identify clocks, resets, regulators, interrupts, DMA and IOMMU dependencies.
- Identify interconnect and memory-map requirements.
- Convert lexical include and candidate scans into configuration-aware evidence.
- Record unresolved dependencies and confidence.

**Exit criteria:** each in-scope hardware component has traceable source,
configuration and runtime dependency evidence.

## Phase 2 — Build and artifact reproduction

- Reproduce the target kernel and module builds.
- Verify DTB compilation and selected output.
- Verify DTBO compilation and packaging.
- Verify boot image contents and image headers.
- Record toolchain, configuration, logs and artifact hashes.
- Verify packaging and release outputs independently.

**Exit criteria:** build outputs are reproducible and their provenance and
integrity are recorded.

## Phase 3 — Virtual platform foundation

- Identify and evaluate the exact Bezel project.
- Evaluate QEMU machine and device extension points.
- Establish AArch64 execution, memory and boot interfaces.
- Implement the minimum required interrupt, timer and console infrastructure.
- Define the common hardware fabric and simulator interfaces.
- Define clock, reset, memory, DMA and interrupt coordination.

**Exit criteria:** a controlled virtual machine executes a target-compatible
kernel path with repeatable evidence.

## Phase 4 — Boot chain and security

- Map boot ROM and bootloader assumptions.
- Establish kernel and device-tree handoff requirements.
- Reproduce boot, init_boot, vendor_boot and DTBO construction.
- Verify AVB descriptors, signatures and footer requirements.
- Document verified-boot and dm-verity dependencies.
- Establish Titan M2 hardware-facing requirements.
- Evaluate OpenTitan compatibility and required translation or additional models.

**Exit criteria:** boot-chain assumptions and security interfaces are documented
and tested to explicitly stated fidelity levels.

## Phase 5 — Hardware subsystem models

Prioritize the first UFS/pinctrl proof of concept, followed by:

- UFS controller, link, storage and recovery.
- Pinctrl, GPIO, clocks and resets.
- GPU and graphics interfaces.
- Wi-Fi and Bluetooth.
- Sensors and peripheral buses.
- Display, camera, audio and multimedia.
- Thermal, watchdog, charging and power management.
- Remaining physical-device interfaces.

**Exit criteria:** each subsystem has an implementation, fidelity classification,
interface contract and repeatable tests.

## Phase 6 — Integrated operating system

- Integrate the target kernel and device tree.
- Exercise driver probe and firmware loading.
- Integrate storage and filesystem operation.
- Exercise userspace and system services.
- Validate peripheral operation and power transitions.
- Test faults, recovery and repeatability.

**Exit criteria:** an integrated virtual system executes a defined set of
operating-system and subsystem tests.

## Phase 7 — Physical correlation and fidelity validation

- Collect physical-device reference observations.
- Compare register behaviour, state transitions and timing where measurable.
- Compare suspend, resume, storage and peripheral behaviour.
- Record hardware and firmware revisions.
- Document deviations and unsupported behaviour.
- Increase model fidelity based on measured gaps.

**Exit criteria:** every claimed fidelity level is supported by reproducible
evidence and documented limitations.

## Cross-cutting fidelity dimensions

Each component retains the project's four implementation levels:

1. Executable hardware implementation.
2. Behaviourally faithful model.
3. Partial model.
4. Interface stub.

Additionally assess functional, timing, electrical/PHY, power, security and
integration fidelity independently. Do not infer physical equivalence from
a single dimension.

## Workstream dependencies

The UFS/pinctrl proof of concept depends on the source and build evidence from
Phases 0–2 and the required memory, interrupt, clock and reset infrastructure
from Phase 3. Titan compatibility is a parallel security workstream; OpenTitan
Earlgrey must not be represented as an exact Titan M2 implementation without
evidence.

## Change control

The imported repositories remain separate and are not silently rewritten.
Integration code, compatibility layers, models, manifests and tests belong in
the laboratory project. Physical-device flashing, rebooting and other device
operations require explicit authorization.
"""

managed_section(
    "README.md",
    "ZHVL_CURRENT_ENGINEERING_BASELINE_2026_11_30",
    readme_section,
    insert_before="## About",
)

managed_section(
    "ROADMAP.md",
    "ZHVL_CONSOLIDATED_ROADMAP_2026_11_30",
    roadmap_section,
)

documents = {
"docs/architecture/system-architecture.md": r"""
# System architecture

The virtual Husky/Zuma platform is one coordinated machine, not a collection
of unrelated peripheral demonstrations.

The architecture must define:

- Main processor execution and memory.
- MMIO address ownership and register semantics.
- Shared memory, DMA and IOMMU behaviour.
- Interrupt routing and delivery.
- Clock, reset and power dependencies.
- Simulator lifecycle and synchronization.
- Fault propagation and recovery.
- Snapshot and evidence interfaces.

QEMU is the initial main application-processor execution environment candidate.
Independent simulators may implement subsystems where their execution and
interfaces are justified. A separate QEMU instance is not required for every
peripheral.

The common hardware fabric and its contracts must remain independent of any
one orchestration framework until that framework has been evaluated.
""",
"docs/architecture/fidelity-model.md": r"""
# Hardware fidelity model

Retain the four project implementation levels:

1. Executable hardware implementation.
2. Behaviourally faithful model.
3. Partial model.
4. Interface stub.

Assess each implementation across independent dimensions:

- Functional behaviour.
- Timing and ordering.
- Electrical and PHY behaviour.
- Power and clock behaviour.
- Security and isolation.
- Driver, firmware and operating-system integration.

Record hardware identity, revision, source provenance, interfaces, state
machines, test coverage, physical comparison results and known deviations.

Never claim physical equivalence from a device-tree match, source inspection,
or a successful test of only one fidelity dimension.
""",
"docs/hardware/README.md": r"""
# Hardware inventory and dependency evidence

This directory contains the authoritative hardware inventory and dependency
analysis for Husky and Zuma.

For each component, record its device-tree representation, driver, firmware,
register and memory map, clocks, resets, regulators, interrupts, DMA/IOMMU
dependencies, power states and evidence sources.

Distinguish lexical candidates, source-level relationships, configuration-aware
build dependencies and runtime-validated dependencies. Do not call a lexical
scan a complete dependency closure.
""",
"docs/boot-chain/README.md": r"""
# Boot chain and verified boot

Track the boot ROM assumptions, bootloader/ABL interfaces, kernel handoff,
device-tree selection, boot image construction, AVB metadata, signatures,
footers, verified boot and dm-verity dependencies.

Record the exact image, configuration, toolchain and hashes for each experiment.
A successful kernel build, image package or unlocked flash does not prove
successful physical boot.
""",
"docs/opentitan/README.md": r"""
# OpenTitan and Titan M2 compatibility

The imported OpenTitan Earlgrey source is a reference implementation and
research resource. It must not be represented as an exact Titan M2 implementation.

Document hardware-facing interfaces, lifecycle and provisioning behaviour,
OTP assumptions, cryptographic operations, alerts, interrupts, reset and
power behaviour. Identify differences, missing blocks and required compatibility
logic before making equivalence claims.
""",
"docs/qemu/README.md": r"""
# QEMU Zuma machine workstream

Evaluate existing AArch64 machine support and the extension points needed for
a Zuma-specific machine.

Start with the minimum coherent execution environment: CPU execution,
memory, interrupt controller, timers, console and controlled kernel handoff.
Add devices according to the validated hardware dependency graph.

A generic AArch64 machine is useful for software testing but is not a Zuma
hardware implementation.
""",
"docs/bezel/README.md": r"""
# Bezel platform assessment

Bezel adoption is conditional on identifying and inspecting the exact project.

Evaluate simulator lifecycle, configuration, process management, transport,
memory sharing, time synchronization, snapshots, test orchestration and
evidence collection.

Define the laboratory's simulator contracts independently first. Do not make
Bezel a hard dependency until its capabilities and limitations are established.
""",
"docs/workstreams/ufs-pinctrl.md": r"""
# UFS and pinctrl proof of concept

This is the first designated end-to-end driver-facing subsystem proof of concept.

Investigate the Husky/Zuma UFS device-tree node, driver, pinctrl states, clocks,
resets, regulators, interrupts, DMA and storage dependencies.

PR #316 is a designated source-level validation target for the UFS sleep
pinctrl change.

Validation stages:

1. Source and device-tree correctness.
2. Actual DTB selection and compilation.
3. Driver probe and initialization.
4. Default and sleep pinctrl transitions.
5. Clock and reset sequencing.
6. Link startup, shutdown and recovery.
7. Suspend, resume and link-down resume.
8. Storage operations and error injection.

Record which physical PHY and electrical properties are not modelled. A
successful software model test must not be reported as physical UFS equivalence.
""",
"project/acceptance-criteria/README.md": r"""
# Project acceptance criteria

Every milestone must identify:

- Scope and target hardware revision.
- Source and configuration provenance.
- Preconditions and dependencies.
- Test procedure and expected result.
- Actual result and logs.
- Artifact hashes where applicable.
- Fidelity dimensions and implementation level.
- Known limitations and deviations.
- Reviewer and completion evidence.

Use separate statuses for planned, source-inspected, build-verified,
artifact-verified, virtual-tested and physically validated.
""",
}

for rel, content in documents.items():
    write_file(rel, content)

directories = [
    "docs/architecture",
    "docs/hardware",
    "docs/boot-chain",
    "docs/opentitan",
    "docs/qemu",
    "docs/bezel",
    "docs/workstreams",
    "project/decisions",
    "project/acceptance-criteria",
    "manifests/sources",
    "manifests/builds",
    "manifests/dependencies",
    "manifests/validation",
    "models/qemu",
    "models/peripherals",
    "models/interconnect",
    "tests/unit",
    "tests/integration",
    "tests/boot",
    "tests/physical-reference",
]

for rel in directories:
    (root / rel).mkdir(parents=True, exist_ok=True)

lines = [
    "ZHVL DOCUMENTATION UPDATE REPORT",
    f"Timestamp: {stamp}",
    "",
    f"Created files: {len(created)}",
    *[f"  CREATED  {x}" for x in created],
    "",
    f"Changed files: {len(changed)}",
    *[f"  CHANGED  {x}" for x in changed],
    "",
    f"Preserved files: {len(unchanged)}",
    *[f"  PRESERVED  {x}" for x in unchanged],
    "",
    f"Errors: {len(errors)}",
    *[f"  ERROR  {x}" for x in errors],
    "",
    "No imported source files were moved, deleted or modified.",
    "No commit, push, build, flash or reboot was performed.",
]
report_path.write_text("\n".join(lines) + "\n", encoding="utf-8")

print("\n".join(lines))
PY

echo
echo "=== Git status ==="
git -C "$PROJECT" status --short

echo
echo "=== Update complete ==="
echo "Log:    $LOG"
echo "Report: $REPORT"
echo "Backup: $BACKUP"
echo
echo "Review the changes before committing or pushing."
