# Earlgrey Reference and Verification Plan

## Objective

Use the imported OpenTitan Earlgrey project as a reference for reusable
hardware design and verification techniques without claiming equivalence
with Tensor G3, Zuma or Titan M2.

## Candidate approaches

1. Treat Earlgrey as a substitute platform.
   - Rejected: it is a different SoC and security architecture.

2. Use selected RTL and verification patterns as independent references.
   - Selected: allows reuse of engineering techniques while preserving
     platform boundaries.

## Selected approach

Study interfaces, finite-state machines, handshakes, backpressure, reset,
error handling, register models and formal verification patterns. Any
adaptation must be reimplemented and tested in the laboratory's own model.

## Completed work

- [x] [Imported and preserved the Earlgrey source tree.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: Imported source tree: [EDN source README](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/README.md); source repository commit: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`.
- [x] [Identified the EDN subsystem source files.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: Source specification and inventory: [EDN README](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/README.md); [capability file inventory](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/file-inventory.csv).
- [x] [Inspected the EDN state-machine and register implementation areas.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: EDN RTL implementation files: [hw/ip/edn/rtl/edn.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv); [hw/ip/edn/rtl/edn_ack_sm.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv); [hw/ip/edn/rtl/edn_core.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv); [hw/ip/edn/rtl/edn_field_en.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_field_en.sv); [hw/ip/edn/rtl/edn_main_sm.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv); [hw/ip/edn/rtl/edn_pkg.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv); [hw/ip/edn/rtl/edn_reg_pkg.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv); [hw/ip/edn/rtl/edn_reg_top.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv). These links are restricted to `hw/ip/edn/rtl/`; verification/testbench files are not classified as RTL.
- [x] [Identified two top-level EDN instances.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: Source-analysis reference: [Earlgrey capability report](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md); [EDN source inventory](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/file-inventory.csv). This is source-level identification, not a runtime test.
- [x] [Recorded endpoint and consumer relationships.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: Source-analysis reference: [Earlgrey capability report](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md); [EDN source inventory](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/file-inventory.csv). The report is an analysis artifact, not evidence of runtime endpoint traffic.
- [x] [Established that EDN is not Weaver or Titan M2.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: Boundary/provenance comparison: [Earlgrey capability report](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md); [Weaver/Titan M2 provenance report](../../manifests/weaver-titan-m2-provenance-v1/REPORT.md).

Reference commit recorded in the investigation:
`3f5659549c768156f96446e503aad5201ab13d49`

## Important files and why they are included

| Path or source area | Purpose |
|---|---|
| `resources/opentitan-google-husky/imports/opentitan-earlgrey` | Vendored OpenTitan source mirror; pinned provenance is recorded separately |
| `edn.sv` | EDN top-level structure |
| `edn_core.sv` | Core EDN behavior |
| `edn_main_sm.sv` | Main state-machine behavior |
| `edn_ack_sm.sv` | Acknowledgement state machine |
| `edn_field_en.sv` | Endpoint/field enable behavior |
| `edn_reg_top.sv` | Register interface |
| `edn_pkg.sv` | EDN definitions and types |

## Remaining work

- [ ] Extract reusable handshake patterns.
- [ ] Extract reset and backpressure test patterns.
- [ ] Identify reusable assertions and formal properties.
- [ ] Build laboratory-owned test components.
- [ ] Validate adapted components independently.
- [ ] Document every divergence from Earlgrey behavior.

## Acceptance criteria

Every reused pattern must have a traceable source reference and an
independent laboratory test. No Earlgrey-specific entropy semantics may be
presented as Titan M2 behavior.


## Hardware-first Earlgrey architecture reference

The hardware investigation is being consolidated in the
[Earlgrey hardware architecture reference](../hardware/EARLGREY-HARDWARE-ARCHITECTURE-REFERENCE.md).
That document is the source-traced companion to this plan. It separates
pinned-source facts, source analysis, verification collateral, run evidence,
implementation evidence and silicon evidence.

The current source baseline is OpenTitan Earlgrey revision
`6f750628a46e35e52c9bbe0d275e4073fbde7d10` (`earlgrey_1.0.0`).
Do not merge later Earl Grey 2 or current-upstream behavior into this
baseline without an explicit revision comparison.

### Hardware investigation areas

- [x] Establish source provenance and distinguish the submodule pin from
  the vendored source mirror.
- [x] Identify the top-level configuration/generated hierarchy and
  distinguish configuration declarations from generated RTL wiring.
- [x] Identify the two TileLink fabrics and their separate configuration
  sources.
- [x] Record the configured clock frequencies and clock-group policies.
- [x] Establish the reset-manager hierarchy and documented reset behavior.
- [x] Establish the power-manager sequencing model and documented
  low-power/wakeup/abort paths.
- [x] Identify security-related inter-module connection families.
- [x] Record the two EDN instances and source-level endpoint/consumer
  relationships with runtime claims explicitly excluded.
- [x] Inventory representative existing DV/assertion/formal collateral
  without treating file presence as a passing run.
- [x] Define mainline/upstream compatibility categories and revision
  boundaries.
- [x] Correct generated-IP/formal-path audit interpretation and record the
  UART narrative/configuration discrepancy.

The checked items above mean the source areas were inspected and the
findings were documented. They do not mean that the hardware has been
retested, that every signal has been exhaustively traced, or that a
revision-matched simulation/formal run has been reproduced.

### Still open

- [ ] Complete ROM, SRAM, retention-memory and flash-controller tracing.
- [ ] Trace memory scrambling, integrity and key dependencies.
- [ ] Trace OTP partitions, interfaces and lifecycle dependencies.
- [ ] Trace AST/analog boundaries, clocks, resets and power-good signals.
- [ ] Trace pinmux, pad ring, package signals and IO electrical constraints.
- [ ] Compare ASIC and FPGA wrappers.
- [ ] Complete interrupt, alert, clock and reset maps.
- [ ] Complete per-IP RTL/register/DV/formal inventory.
- [ ] Collect revision-matched run evidence where it already exists.
- [ ] Compare the pinned Earlgrey revision against newer upstream revisions
  without mixing their claims.

### Husky applicability boundary

Husky/Tensor G3/Zuma, Titan M2, Weaver, AoC, Trusty, kernel and device-tree
material remains in a separate target-applicability section. It must not
be used to describe generic Earlgrey hardware. The
[Husky physical evidence catalog](../hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md)
is target-side evidence only. Any proposed reuse requires target-side
interface evidence and an explicit comparison of protocol, register,
clock, reset and security differences.


## Earlgrey EDN evidence and provenance

- Vendored source mirror: `resources/opentitan-google-husky/imports/opentitan-earlgrey`; source provenance is the pinned OpenTitan submodule revision.
- Source Git commit: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`.
- EDN specification: [README.md](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/README.md).
- Capability analysis: [REPORT.md](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md).
- Source inventory: [file-inventory.csv](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/file-inventory.csv).
- EDN SystemVerilog implementation files found: 42.
- Representative RTL files (RTL directory only): [hw/ip/edn/rtl/edn.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv); [hw/ip/edn/rtl/edn_ack_sm.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv); [hw/ip/edn/rtl/edn_core.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv); [hw/ip/edn/rtl/edn_field_en.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_field_en.sv); [hw/ip/edn/rtl/edn_main_sm.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv); [hw/ip/edn/rtl/edn_pkg.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv); [hw/ip/edn/rtl/edn_reg_pkg.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv); [hw/ip/edn/rtl/edn_reg_top.sv](../../resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv).
- Weaver/Titan M2 comparison: [provenance report](../../manifests/weaver-titan-m2-provenance-v1/REPORT.md).
- Evidence classification: source-tree provenance and source-analysis documentation. These references do not prove runtime endpoint behavior, Titan M2 hardware equivalence, physical Weaver operation, Husky hardware initialization, or a successful physical boot.



<!-- HUSKY-PHYSICAL-EVIDENCE-20261130 -->
## Husky evidence-driven reuse targets

[The physical evidence catalog](../hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md) defines target-side interfaces and evidence boundaries. Earlgrey can provide reusable patterns for TL-UL decode/handshake/backpressure, register packages, reset/clock sequencing, alert handling, IRQ aggregation, DMA-window checks, assertions, scoreboards and formal verification.

For each reused block, record the Earlgrey source commit and exact RTL/testbench paths, generic behavior reused, Zuma target interface, protocol/register/reset/security differences and independent adaptation evidence. Do not reuse Earlgrey addresses or call Earlgrey Titan M2, Weaver, AoC or a Google security processor. EDN/CSRNG is an architectural reference, not proof of Husky entropy-source equivalence.

---

## Earlgrey-to-Zuma/Husky reference compatibility and evidence boundary

### Purpose

Use OpenTitan Earlgrey as a source of reusable hardware-protocol and
verification methods for the virtual Zuma/Husky platform. Earlgrey is a
reference architecture, not a hardware description of Tensor G3 and not a
source of drop-in Zuma register maps or security semantics.

The pinned Earlgrey source in this repository is:

- Submodule: `resources/opentitan-earlgrey`
- Reference branch: `earlgrey_1.0.0`
- Pinned commit: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`

The imported source copy and canonical pinned source were previously checked
for byte-for-byte correspondence. That establishes source provenance, not
functional equivalence with Zuma.

### Platform-level distinction

Earlgrey is a security-focused microcontroller architecture. Its relevant
security architecture includes an entropy source, CSRNG, EDN, OTP, lifecycle
controller, key manager, cryptographic blocks, OTBN, Ibex and TileLink
interconnect.

Husky is a Tensor G3 / Zuma application SoC. Its system includes application
processors, GPU, memory and storage interfaces, display, radios and
device-specific firmware and security boundaries. The security components
discussed in this project include AoC, GSA/Titan M2, Trusty and Weaver.

These architectures have different integration boundaries, trust assumptions,
reset and power domains, firmware ownership and interfaces. A matching
protocol pattern does not establish matching hardware behaviour.

### Earlgrey EDN findings

The Earlgrey EDN implementation is a useful reference for a consumer-facing
entropy distribution protocol. Its design includes:

- Request/acknowledge endpoints.
- Boot-time and automatic request modes.
- CSRNG command and data flow.
- Consumer-side backpressure and FIFO flow control.
- Initialization and reset sequencing.
- Disable and error-state handling.
- Interrupt and alert behaviour.
- Assertions, coverage, scoreboards, sequences and directed verification.

The Earlgrey architecture uses two EDN instances connected to a CSRNG and an
entropy source. EDN0 serves multiple consumers; EDN1 provides a distinct
higher-quality random-number path for OTBN. These are Earlgrey-specific
connections and semantics.

The extraction log committed alongside this plan records the source files,
RTL, DV material and historical implementation evidence examined. It is
source-inspection evidence only. The extraction environment did not have the
listed RTL simulation and formal tools available, so this extraction must not
be described as a simulation or formal pass.

### Compatibility matrix

| Earlgrey material | Zuma/Husky reuse decision | Required work |
|---|---|---|
| Request/acknowledge sequencing | Reusable protocol pattern | Define the actual Zuma endpoint and transaction contract |
| Backpressure and FIFO flow control | Reusable design pattern | Establish queue depth, overflow, timeout and reset behaviour from target evidence |
| FSM structure and error recovery | Candidate reusable pattern | Map target states and failure semantics independently |
| Reset and disable sequencing | Candidate only | Derive Zuma reset, clock and power-domain requirements |
| Assertions and protocol scoreboards | Reusable verification methods | Write properties against the target interface, not Earlgrey assumptions |
| DV sequences and coverage strategy | Reusable verification methods | Adapt stimulus, expected responses and coverage goals |
| TileLink integration | Not a direct transplant | Identify the actual Zuma interconnect and bridge/interface requirements |
| EDN register map and CSRNG commands | Do not transplant | No equivalence with a Husky security interface has been established |
| Earlgrey entropy-source semantics | Do not transplant | No evidence establishes that this is the Husky entropy architecture |
| OTP and lifecycle behaviour | Do not transplant | Model only from independently established Husky evidence |
| Earlgrey top-level wiring and alerts | Do not transplant | Reconstruct target-specific connectivity and alert behaviour |

### Titan M2, GSA and Weaver boundary

Earlgrey EDN must not be equated with Titan M2, GSA, Weaver, AoC or a
Husky entropy source.

The recovery-source investigation documents a candidate software call path
for Weaver:

`Decrypt_User_Synth_Pass`
-> `.weaver` metadata and key derivation
-> vold `IWeaver.read`
-> recovery Weaver HAL
-> protobuf command encoding
-> `/dev/gsc0`
-> `GSC_IOC_GSA_NOS_CALL`
-> GSA applet.

That path is useful as a software provenance lead, not an authoritative
specification of proprietary Titan M2 firmware or stock Pixel behaviour.
The recovery implementation is not proof of the applet's complete protocol.

The kernel-source investigation did not identify a direct implementation of
the exact `GSC_IOC_GSA_NOS_CALL` interface in the inspected source trees.
Generic occurrences of "GSC" are ambiguous and include unrelated graphics
and security-controller implementations. The kernel ioctl, device
registration, buffer handling and applet protocol therefore remain unresolved
until supported by authoritative source or direct device evidence.

Do not model the recovery protobuf details as confirmed silicon behaviour.
Keep confirmed source facts, inferred behaviour and unknowns separately
labelled.

### Required implementation workflow

1. Identify the target Zuma/Husky block and its actual software or hardware
   interface from target-specific evidence.
2. Record the evidence source, revision, path and exact interface details.
3. Compare protocol concepts with Earlgrey without importing Earlgrey-specific
   addresses, register definitions, reset values or security assumptions.
4. Define a target-specific interface contract, including reset, clock,
   ordering, backpressure, errors, timeouts and security boundaries.
5. Build the virtual model against that contract.
6. Add assertions, scoreboards, directed tests and coverage for the target
   contract.
7. Record each validation level independently: source inspected, model
   implemented, build verified, simulation verified, formally verified,
   device observed and physical boot verified.

### Evidence classification

The following distinctions are mandatory:

- **Source inspected:** implementation or documentation was examined.
- **Architecture reference:** another platform provides a design pattern.
- **Proposed:** a target model or interface is planned but not implemented.
- **Implemented:** target-specific model or code exists.
- **Build verified:** the relevant build completed successfully.
- **Simulation verified:** target-specific simulation passed.
- **Formally verified:** stated properties passed a documented formal run.
- **Device observed:** behaviour was observed on physical hardware.
- **Physical boot verified:** the relevant image actually booted on the device.

Do not promote an architecture reference or source extraction into a
simulation, formal, device-observation or physical-boot claim.

### Outstanding work

- Establish authoritative Zuma/Husky interface evidence for any proposed
  entropy, GSA, Weaver, AoC or security-subsystem model.
- Resolve the exact kernel implementation and UAPI for
  `GSC_IOC_GSA_NOS_CALL`, or explicitly retain it as unknown.
- Establish target-specific reset, clock, power, interrupt and error behaviour.
- Add target-interface contracts before adapting Earlgrey RTL or DV material.
- Run simulation and formal verification only when the required tools,
  dependencies, configurations and reproducible commands are available.
- Preserve physical Husky evidence separately from virtual-platform results.
