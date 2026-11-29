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
