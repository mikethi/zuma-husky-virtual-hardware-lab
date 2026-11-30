# Zuma / Husky Virtual Hardware Laboratory

## A hardware-faithful virtual implementation of the Google Pixel 8 Pro

**Project identity:** ZHVL  
**Target device:** Google Pixel 8 Pro (Husky)  
**SoC:** Google Tensor G3 (GS301 / Zuma)  
**Primary software:** Omamobile, Linux kernel, Android-compatible environments  
**Project status:** Architecture and feasibility definition

---

## 1. Vision and objective

Build a complete, interconnected, hardware-faithful virtual implementation of
the Google Pixel 8 Pro.

The virtual platform must ultimately reproduce the hardware properties,
interfaces, state transitions, dependencies and operational behaviour of the
physical device, including its ability to execute the operating system,
firmware, drivers and applications.

This is not merely a kernel-testing emulator or a collection of peripheral
stubs.

The intended result is a virtual device whose hardware subsystems interact as
parts of one coherent machine.

Physical equivalence is an engineering target to be established through
specifications, executable hardware implementations, firmware analysis,
reverse engineering and comparison against physical-device measurements.
It must not be assumed from a matching device tree alone.

## 2. Core architectural principles

1. Represent the complete physical hardware topology.
2. Use actual hardware RTL wherever available and applicable.
3. Use independently executable hardware simulators for appropriate
   subsystems.
4. Preserve real driver-facing interfaces and operational state machines.
5. Model timing, power, resets, interrupts, DMA and interconnect behaviour.
6. Coordinate all components through a common virtual hardware fabric.
7. Support independent component testing and integrated full-device testing.
8. Record the fidelity and evidence level of every component.
9. Never present an approximation as verified physical equivalence.
10. Preserve existing Omamobile repositories and build workflows unless
    changes are explicitly authorized.

## 3. Proposed platform architecture

### A. Platform management

Bezel is the proposed foundation, subject to identifying and inspecting the
exact project.

Responsibilities:

- Virtual platform configuration.
- Component lifecycle management.
- Simulator orchestration.
- Snapshots and reproducible environments.
- Test execution.
- Logs, telemetry and evidence collection.
- Hardware topology configuration.

### B. Main application processor

QEMU will initially provide the AArch64 full-system execution environment.

The eventual Zuma machine must model:

- CPU architecture and execution behaviour.
- Memory hierarchy and coherency.
- Memory controller and RAM.
- Interrupt controllers.
- Timers.
- DMA and IOMMUs.
- Interconnects.
- Clock and reset infrastructure.
- Device-specific boot interfaces.

A custom Zuma machine and device models will be required wherever existing
QEMU machines do not reproduce the target hardware.

### C. Independent hardware simulation domains

#### Titan M2 / security

- OpenTitan RTL and Verilator where applicable.
- Titan-compatible interfaces.
- OTP and lifecycle modelling.
- Key management and cryptographic operations.
- Secure boot dependencies.
- Alerts, interrupts, resets and power states.

OpenTitan must not be assumed to be an exact Titan M2 implementation.
Differences must be identified and bridged through verified compatibility
logic or additional models.

#### UFS and storage

- UFS host controller.
- PHY and link behaviour.
- Storage media and persistence.
- DMA and interrupts.
- Power modes.
- Suspend and resume.
- Error handling and recovery.

#### GPU

- Mali-G715 hardware-facing interfaces.
- Driver execution.
- Memory and IOMMU interactions.
- GPU scheduling and execution.
- Interrupts and power management.

#### Connectivity

- BCM4389.
- Wi-Fi and Bluetooth.
- Firmware interfaces.
- DMA and interrupt behaviour.
- Radio state and power management.

#### Peripheral and power infrastructure

- Pinctrl and GPIO.
- Clock trees.
- Regulators and PMIC.
- Reset controllers.
- Thermal management.
- Watchdog.
- Sensors and peripheral buses.

#### Multimedia and physical-device subsystems

- Display and OLED panel.
- Camera sensors and image processing.
- Audio and DSP.
- USB-C and charging.
- Battery behaviour.
- NFC, GNSS and cellular connectivity.
- Fingerprint and other physical interfaces.
- Haptics and device controls.

## 4. Interconnection architecture

The components must operate as a unified system.

A common hardware fabric will define:

- MMIO address ranges.
- Register access semantics.
- Interrupt routing.
- DMA and memory access permissions.
- Clock dependencies.
- Reset sequencing.
- Power domains.
- Shared-memory interfaces.
- Timing and synchronization.
- Fault propagation.
- State save and restoration.

Components may execute in separate processes, separate simulators or
separate QEMU instances when justified by their architecture.

A separate QEMU is not required for every peripheral. Independent hardware
execution and independent QEMU virtual machines are different concepts.

The initial target is one main QEMU machine connected to independently
managed hardware simulators.

Additional QEMU instances will be introduced when a subsystem genuinely
requires its own processor, firmware environment or independently executing
machine.

## 5. Hardware fidelity classification

Every component must have an explicit implementation and evidence
classification.

**Level 1 — Executable hardware implementation**

Actual RTL or an implementation demonstrated to reproduce the target
hardware's relevant behaviour.

**Level 2 — Behaviourally faithful model**

A detailed implementation reproducing documented and experimentally
validated hardware interfaces, state transitions and operational
characteristics.

**Level 3 — Partial model**

An implementation supporting a limited subset of the target hardware
behaviour.

**Level 4 — Interface stub**

A placeholder used for development or isolation testing. It cannot
establish complete driver or hardware compatibility.

Each component must have a record of:

- Hardware identity and revision.
- Available specifications.
- Device-tree representation.
- Register and memory maps.
- Driver and firmware dependencies.
- State machines.
- Timing and power characteristics.
- Implementation method.
- Test coverage.
- Physical comparison results.
- Known deviations and confidence.

## 6. Development milestones

### Milestone 1 — Foundation and feasibility

- Identify the exact Bezel project.
- Inspect its architecture and capabilities.
- Inspect existing Omamobile build and integration scripts.
- Inventory Husky and Zuma device trees.
- Inventory kernel drivers and firmware dependencies.
- Identify available OpenTitan implementations.
- Identify relevant QEMU extension points.
- Produce a complete hardware inventory.
- Establish a component dependency graph.

No source modifications, builds, flashing or device operations are authorized
by this milestone.

### Milestone 2 — Virtual Zuma machine

- Establish the AArch64 machine.
- Implement the required memory map.
- Model interrupt and timer infrastructure.
- Establish boot interfaces.
- Integrate the target device tree.
- Achieve repeatable controlled kernel execution.

### Milestone 3 — Titan integration

- Establish the actual Titan M2 hardware-facing interface.
- Evaluate OpenTitan RTL compatibility.
- Implement necessary translation and compatibility logic.
- Model lifecycle, provisioning and security states.
- Validate security operations and failure behaviour.

### Milestone 4 — UFS and pinctrl

- Model UFS host and PHY behaviour.
- Implement pinctrl state transitions.
- Integrate clocks, resets and power dependencies.
- Test link startup and shutdown.
- Test suspend and resume.
- Test link-down resume.
- Inject timing and hardware failures.

PR #316, which adds a sleep pinctrl state to the Zuma UFS node, is the first
designated driver-level validation target.

### Milestone 5 — Complete peripheral environment

- GPU and graphics.
- Wi-Fi and Bluetooth.
- Display and camera.
- Audio.
- Thermal and watchdog.
- Sensors.
- Power delivery.
- Remaining SoC peripherals.

### Milestone 6 — Integrated device operation

- Full boot chain.
- Operating-system operation.
- Module loading.
- Storage and filesystem operation.
- Graphics and multimedia.
- Connectivity.
- Power-state transitions.
- Security operations.
- Device interaction.
- Fault recovery.
- Reproducible integrated tests.

## 7. Validation and evidence

Every test must record:

- Test configuration.
- Hardware model versions.
- Kernel and firmware versions.
- Device-tree hash.
- Binary and artifact hashes.
- Test inputs.
- Expected behaviour.
- Actual behaviour.
- Logs and traces.
- Fidelity level of participating components.
- Deviations from physical hardware.

Validation must distinguish source-level verification, model-level
verification, integrated virtual-device operation and physical-device
confirmation.

A virtual test passing is not automatically proof of physical-device
equivalence.

## 8. Initial proof of concept

The first integrated proof of concept should be the Zuma UFS and pinctrl
subsystem.

It will load the actual target kernel and device tree into the virtual
environment and exercise the real driver paths.

Tests will cover:

- Device probe.
- UFS link initialization.
- Default pin state.
- Sleep pin state.
- Suspend.
- Resume.
- Link-down resume.
- Clock and reset sequencing.
- Storage operations.
- Error injection.
- Recovery.

The Titan simulator will be developed as a parallel workstream, with its
compatibility requirements established before claiming Titan M2 equivalence.

## 9. Project constraints

- Existing Omamobile build scripts and repository workflows are authoritative
  until reviewed.
- No unnecessary changes to existing repositories.
- No physical-device flashing or rebooting without explicit approval.
- No unverified claims of hardware equivalence.
- No hidden substitution of simplified stubs for real hardware models.
- No assumption that a device tree implements the hardware it describes.
- Every unsupported behaviour must be documented.

## 10. Initial deliverables

1. Bezel identification and technical assessment.
2. Complete Zuma/Husky hardware inventory.
3. Hardware dependency and interconnect map.
4. QEMU and simulator architecture.
5. Titan M2 / OpenTitan compatibility assessment.
6. Component fidelity and implementation matrix.
7. Virtual machine development plan.
8. UFS/pinctrl proof-of-concept specification.
9. Integrated validation and evidence framework.
10. Long-term full-device implementation roadmap.

---

## Project success condition

A reproducible, interconnected virtual implementation of the Pixel 8 Pro
capable of executing its operating system and applications while reproducing
the operation of its hardware subsystems to demonstrable, explicitly
measured levels of fidelity.
