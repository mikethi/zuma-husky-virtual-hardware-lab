

<!-- BEGIN ZHVL_CONSOLIDATED_ROADMAP_2026_11_30 -->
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
<!-- END ZHVL_CONSOLIDATED_ROADMAP_2026_11_30 -->
