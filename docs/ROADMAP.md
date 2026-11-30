# Project Roadmap

## Phase 0 — Foundation and feasibility

- [ ] Identify the exact Bezel repository.
- [ ] Inspect Bezel architecture and extension interfaces.
- [ ] Inspect Omamobile build and integration scripts.
- [ ] Inventory Husky and Zuma DTS files.
- [ ] Inventory kernel drivers and firmware dependencies.
- [ ] Inventory available OpenTitan RTL and simulation targets.
- [ ] Inventory QEMU extension points.
- [ ] Produce hardware dependency graph.
- [ ] Produce fidelity and evidence matrix.
- [ ] Decide initial process boundaries.

**Exit criteria:** architecture is grounded in inspected source, tools and
hardware evidence. No speculative implementation dependencies remain hidden.

## Phase 1 — Zuma execution environment

- [ ] Define memory map.
- [ ] Define CPU and interrupt architecture.
- [ ] Define timers and DMA requirements.
- [ ] Define boot interface.
- [ ] Establish custom QEMU machine feasibility.
- [ ] Load target kernel and DTB.
- [ ] Achieve repeatable controlled execution.

## Phase 2 — Titan M2

- [ ] Inventory Titan-related kernel interfaces.
- [ ] Inventory firmware interfaces.
- [ ] Identify public Titan M2 hardware properties.
- [ ] Inspect OpenTitan RTL and Verilator targets.
- [ ] Build compatibility gap analysis.
- [ ] Define interface and translation layer.
- [ ] Validate lifecycle and security behaviour.
- [ ] Document unsupported properties.

## Phase 3 — UFS and pinctrl

- [ ] Inventory Zuma UFS controller and PHY.
- [ ] Inventory UFS driver state transitions.
- [ ] Inventory pinctrl definitions and dependencies.
- [ ] Model UFS link state.
- [ ] Model pin state selection.
- [ ] Model clock and reset dependencies.
- [ ] Exercise suspend and resume.
- [ ] Exercise link-down resume.
- [ ] Inject errors and timing variations.
- [ ] Validate PR #316 driver paths.

## Phase 4 — Remaining SoC hardware

- [ ] GPU / Mali-G715.
- [ ] BCM4389 connectivity.
- [ ] Display.
- [ ] Camera / ISP.
- [ ] Audio.
- [ ] PMIC and regulators.
- [ ] Thermal.
- [ ] Watchdog.
- [ ] Sensors.
- [ ] USB and charging.
- [ ] Cellular and GNSS.
- [ ] NFC and other device interfaces.

## Phase 5 — Integrated operation

- [ ] Boot chain.
- [ ] Kernel.
- [ ] Modules.
- [ ] Storage and filesystem.
- [ ] Security.
- [ ] Graphics.
- [ ] Connectivity.
- [ ] Multimedia.
- [ ] Power management.
- [ ] Suspend and resume.
- [ ] Fault recovery.
- [ ] Application-level operation.

## Phase 6 — Fidelity and physical comparison

- [ ] Compare register behaviour.
- [ ] Compare state transitions.
- [ ] Compare timing and interrupts.
- [ ] Compare power-state behaviour.
- [ ] Compare storage and I/O behaviour.
- [ ] Compare boot and security behaviour.
- [ ] Record deviations.
- [ ] Publish reproducible validation results.

## Rules

- Do not skip feasibility work.
- Do not silently replace missing hardware with stubs.
- Do not claim physical equivalence without evidence.
- Do not modify existing Omamobile repositories without authorization.
- Do not flash or reboot the physical device without explicit approval.


<!-- HUSKY-PHYSICAL-EVIDENCE-20261130 -->
## Existing physical evidence baseline

Before adding new device models, use [the Husky physical evidence catalog](hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md). It consolidates existing Omamobile results and known non-results; it does not mark virtual models implemented or validated.

Prioritize source-backed interconnect and observed paths: UFS host/UniPro/PHY/media; DECON/DSIM/panel and Panthor/Mali-G715; SPI touch, GPIO keys, I²C battery gauge, haptics and torch; BCM4398 Wi-Fi and Bluetooth; USB; AoC mailbox/ACPM IPC/GSA/Trusty/SMMU/audio; and the incomplete modem PCIe/control path. Keep GNSS, USF sensors, camera and fingerprint unknown where physical operation is not recorded.
