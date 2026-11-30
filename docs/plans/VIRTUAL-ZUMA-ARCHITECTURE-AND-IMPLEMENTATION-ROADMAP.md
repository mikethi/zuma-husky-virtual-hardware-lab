# Virtual Zuma Architecture and Implementation Roadmap

## Objective

Develop a traceable virtual hardware environment for Google Pixel 8 Pro
Husky, Tensor G3 / Zuma / GS301 and its associated firmware and software.

## Candidate approaches

1. Start with a full-system model immediately.
   - Disadvantage: too many unverified interfaces and undocumented hardware
     details would be assumed.

2. Build a layered model from source-backed interfaces and verified behavior.
   - Selected: allows each subsystem to be validated independently before
     integration.

3. Use QEMU as the only model.
   - Not yet selected: first evaluate whether its machine, device and
     accelerator extension points meet the project's requirements.

## Selected approach

Build incrementally:

1. Source and provenance inventory.
2. Platform topology and address-space model.
3. Register and interconnect models.
4. Clock, reset and interrupt models.
5. Device-specific state machines.
6. Firmware and operating-system interfaces.
7. Subsystem simulation.
8. Cross-subsystem integration.
9. Comparison against physical-device measurements.

## Completed work

- [x] Established the Husky/Zuma virtual-hardware objective.
- [x] Established source-provenance requirements.
- [x] Identified the principal imported source foundations.
- [x] Established DTB/DTBO and kernel build investigation baselines.
- [x] Established initial Titan M2/Weaver architecture boundaries.
- [x] Identified Earlgrey as a reference rather than a platform substitute.

## Planned architecture

- [ ] Define SoC topology and address spaces.
- [ ] Define CPU and subsystem boundaries.
- [ ] Define interconnect and register-access models.
- [ ] Define interrupt and DMA behavior.
- [ ] Define clock, reset and power sequencing.
- [ ] Integrate device-tree-derived descriptions.
- [ ] Model bootloader and firmware interfaces.
- [ ] Model Linux driver interactions.
- [ ] Integrate storage, GPU, wireless and security subsystems.
- [ ] Establish subsystem-level regression tests.
- [ ] Compare virtual behavior with physical measurements.

## Candidate infrastructure

- QEMU: investigate machine and device-model extension points.
- Verilator or equivalent RTL simulation: evaluate where actual RTL is
  available and appropriate.
- Formal tools: evaluate properties such as state safety, protocol
  sequencing and reset behavior.
- Software models: use for interfaces where RTL or implementation details
  are unavailable, explicitly marking assumptions.

No infrastructure is selected solely because it is available. Selection
requires a documented fit assessment.

## Acceptance criteria

The laboratory must identify the evidence and abstraction level for each
modeled component. It must not claim cycle accuracy, electrical fidelity,
cryptographic equivalence or complete platform emulation without specific
implementation and validation evidence.
