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
  Evidence: Imported source tree: [EDN source README](../../resources/opentitan-earlgrey/hw/ip/edn/README.md); source repository commit: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`.
- [x] [Identified the EDN subsystem source files.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: Source specification and inventory: [EDN README](../../resources/opentitan-earlgrey/hw/ip/edn/README.md); [capability file inventory](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/file-inventory.csv).
- [x] [Inspected the EDN state-machine and register implementation areas.](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md)
  Evidence: EDN RTL implementation files: [hw/ip/edn/rtl/edn.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv); [hw/ip/edn/rtl/edn_ack_sm.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv); [hw/ip/edn/rtl/edn_core.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv); [hw/ip/edn/rtl/edn_field_en.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_field_en.sv); [hw/ip/edn/rtl/edn_main_sm.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv); [hw/ip/edn/rtl/edn_pkg.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv); [hw/ip/edn/rtl/edn_reg_pkg.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv); [hw/ip/edn/rtl/edn_reg_top.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv). These links are restricted to `hw/ip/edn/rtl/`; verification/testbench files are not classified as RTL.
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
| `resources/opentitan-earlgrey` | Independent OpenTitan source reference |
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

## Earlgrey EDN evidence and provenance

- Canonical imported source tree: `/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey`.
- Source Git commit: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`.
- EDN specification: [README.md](../../resources/opentitan-earlgrey/hw/ip/edn/README.md).
- Capability analysis: [REPORT.md](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md).
- Source inventory: [file-inventory.csv](../../resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/file-inventory.csv).
- EDN SystemVerilog implementation files found: 42.
- Representative RTL files (RTL directory only): [hw/ip/edn/rtl/edn.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv); [hw/ip/edn/rtl/edn_ack_sm.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv); [hw/ip/edn/rtl/edn_core.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv); [hw/ip/edn/rtl/edn_field_en.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_field_en.sv); [hw/ip/edn/rtl/edn_main_sm.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv); [hw/ip/edn/rtl/edn_pkg.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv); [hw/ip/edn/rtl/edn_reg_pkg.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv); [hw/ip/edn/rtl/edn_reg_top.sv](../../resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv).
- Weaver/Titan M2 comparison: [provenance report](../../manifests/weaver-titan-m2-provenance-v1/REPORT.md).
- Evidence classification: source-tree provenance and source-analysis documentation. These references do not prove runtime endpoint behavior, Titan M2 hardware equivalence, physical Weaver operation, Husky hardware initialization, or a successful physical boot.



<!-- HUSKY-PHYSICAL-EVIDENCE-20261130 -->
## Husky evidence-driven reuse targets

[The physical evidence catalog](../hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md) defines target-side interfaces and evidence boundaries. Earlgrey can provide reusable patterns for TL-UL decode/handshake/backpressure, register packages, reset/clock sequencing, alert handling, IRQ aggregation, DMA-window checks, assertions, scoreboards and formal verification.

For each reused block, record the Earlgrey source commit and exact RTL/testbench paths, generic behavior reused, Zuma target interface, protocol/register/reset/security differences and independent adaptation evidence. Do not reuse Earlgrey addresses or call Earlgrey Titan M2, Weaver, AoC or a Google security processor. EDN/CSRNG is an architectural reference, not proof of Husky entropy-source equivalence.
