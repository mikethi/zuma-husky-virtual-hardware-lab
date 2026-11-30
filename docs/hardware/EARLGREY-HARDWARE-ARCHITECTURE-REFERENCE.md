# Earlgrey Hardware Architecture Reference

## Purpose and evidence policy

This document records hardware architecture established from the imported
OpenTitan Earlgrey source. It is a source-level reference, not a claim that
Earlgrey is equivalent to Tensor G3, Zuma, Titan M2, Weaver, AoC or any
other security processor.

The source revision used for this analysis is:

- Upstream repository: OpenTitan
- Source revision: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`
- Source branch/version recorded by the import: `earlgrey_1.0.0`
- Source mirror in this repository:
  `resources/opentitan-google-husky/imports/opentitan-earlgrey/`
- Submodule/provenance and capability evidence:
  `resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/`

The imported tree is the authority for claims about this snapshot. Current
upstream `master`, Earl Grey 2 documentation, later generated configurations,
and other OpenTitan revisions must be treated as separate revisions. Do not
silently combine their behavior or architecture with this snapshot.

### Evidence vocabulary

Use these classifications consistently:

- **Source fact:** directly declared by configuration, RTL, generated RTL,
  package definitions, constraints or documentation at the pinned revision.
- **Source analysis:** a relationship or behavior derived by tracing multiple
  source artifacts. Cite all artifacts needed to reproduce the conclusion.
- **Verification collateral present:** assertions, formal properties,
  testbenches, sequences, coverage models or regression configuration exist.
  This does not by itself prove a passing run.
- **Run evidence:** a result tied to the exact source revision, tool versions,
  configuration, command and logs.
- **Implementation evidence:** synthesis, physical-design or implementation
  artifacts tied to a specific configuration and revision.
- **Silicon evidence:** measured behavior on identified physical hardware.
- **Not established:** the source inspected so far does not justify the claim.

A source declaration does not prove successful runtime traffic. A testbench
does not prove a passing test. A formal property does not prove a completed
formal run. A synthesis or physical-design file does not prove fabricated
silicon behavior.

## 1. Source provenance and generated hierarchy

The imported source contains the Earlgrey top-level configuration, generated
top-level RTL, generated top-specific IP, reusable IP RTL, verification
collateral and physical-design material.

The top-level configuration is an important architectural source of truth.
It declares module instances, address regions, clock groups, resets and
inter-module connections. Generated RTL expresses the elaborated integration
for that configuration.

Use the following complementary evidence:

- `hw/top_earlgrey/data/top_earlgrey.hjson`
- `hw/top_earlgrey/data/xbar_main.hjson`
- `hw/top_earlgrey/data/xbar_peri.hjson`
- `hw/top_earlgrey/rtl/autogen/top_earlgrey.sv`
- `hw/top_earlgrey/rtl/autogen/top_earlgrey_pkg.sv`
- `hw/top_earlgrey/ip_autogen/`
- `hw/ip/`

The generated top-specific IP is under `hw/top_earlgrey/ip_autogen/`.
Do not use the absence of a generic `hw/ip_autogen/` directory as evidence
that generated IP is absent.

The source inventory and capability report are useful navigation aids, but
the source files themselves remain the primary evidence for architectural
claims.

## 2. Top-level architecture and hierarchy

The pinned top configuration describes a single Ibex processor core and
separate main and peripheral TileLink fabrics. The generated top-level RTL
contains the corresponding elaborated hardware integration.

The top-level design includes, among other blocks:

- Processor and debug infrastructure.
- ROM and SRAM controllers.
- Flash controller interfaces.
- Cryptographic engines and entropy-generation/distribution blocks.
- Power, reset and clock management.
- Pin multiplexing and peripheral interfaces.
- OTP and life-cycle/security infrastructure.
- Alert and interrupt handling.

This is an architectural inventory, not a complete hierarchy or a statement
that every interface has been exercised. The next hierarchy pass should trace
each instance from HJSON declaration to generated RTL instance, package
signals, clock/reset assignment and interconnect endpoint.

Generated top-level RTL and HJSON must be read together. HJSON is the
configuration/integration declaration; generated RTL is the elaborated
wiring. Neither alone is evidence of physical implementation or silicon
operation.

## 3. TileLink fabrics and address routing

The pinned configuration defines two distinct crossbars:

- `xbar_main`
- `xbar_peri`

The main fabric connects processor/debug-side hosts to system targets and
provides the downstream path to the peripheral fabric. The peripheral fabric
collects peripheral and management targets.

The crossbar configuration files are the authoritative source for host and
device declarations, address ranges, connectivity, pipeline choices and
related crossbar parameters:

- `hw/top_earlgrey/data/xbar_main.hjson`
- `hw/top_earlgrey/data/xbar_peri.hjson`

The generated top RTL should be used to corroborate the elaborated
connections.

The source inspection has identified differing host and target pipeline
choices, including latency-oriented settings on processor instruction/data
paths. Preserve the exact per-host/per-device settings when expanding this
section; do not generalize one crossbar's policy to every path.

A complete fabric map remains open. It must include each host, each target,
address range, downstream crossbar path, pipeline/FIFO configuration and
the corresponding generated RTL connection.

## 4. Clock architecture

The pinned top configuration defines these clock frequencies:

| Clock | Configured frequency |
|---|---:|
| Main | 100 MHz |
| I/O | 96 MHz |
| USB | 48 MHz |
| Always-on | 200 kHz |
| I/O divided by 2 | 48 MHz |
| I/O divided by 4 | 24 MHz |

The configuration also defines clock groups with distinct control policies:

- `ast`: external clock-source domain.
- `powerup`: clock, power, reset and pinmux infrastructure.
- `trans`: transactional units whose idle status is relevant to gating.
- `infra`: infrastructure clocks that cannot safely be disabled while
  required for forward progress.
- `secure`: security-related clock group.
- `peri`: peripheral clocks with software control.
- `timers`: timer clocks not directly manipulated by software.

The clock-manager theory of operation describes transactional idle
qualification and infrastructure-clock constraints. The source analysis
records a 10-local-clock qualification period for the relevant transactional
clock behavior. Preserve the exact RTL and documentation references when
expanding this into a cycle-level description.

Relevant source areas:

- `hw/top_earlgrey/data/top_earlgrey.hjson`
- `hw/top_earlgrey/ip_autogen/clkmgr/`
- `hw/top_earlgrey/rtl/autogen/`

Open questions include exact per-clock source selection, mux/divider
implementation, reset sequencing, software register behavior, glitch
avoidance, clock-measurement paths and all clock consumers.

## 5. Reset architecture

The reset-manager source describes a hierarchy rooted in POR, with
life-cycle/system reset behavior and peripheral leaf resets.

The inspected documentation and RTL describe:

- POR as the root reset.
- Life-cycle reset requests from hardware/software and escalation-related
  paths.
- System reset behavior distinct from ordinary leaf reset behavior.
- Leaf-reset consistency checks against parent reset and authorized request
  conditions.
- Shadow-reset handling distinct from ordinary functional reset.
- Reset status and alert-handler integration.

The reset-manager DV material describes a 32-consecutive-cycle POR stability
expectation before reset release. This is a verification expectation present
in the source collateral; it is not a measurement made by this project.

Relevant source areas:

- `hw/top_earlgrey/ip_autogen/rstmgr/`
- `hw/top_earlgrey/data/top_earlgrey.hjson`
- `hw/top_earlgrey/rtl/autogen/`

A complete reset tree remains open. It should enumerate each reset source,
synchronizer/stretcher, reset domain, reset consumer, software request,
hardware request, reset reason/status register and alert path.

## 6. Power sequencing and low-power transitions

The power-manager documentation describes interacting slow-clock and
faster-clock state machines.

The inspected theory of operation covers:

- Power-domain and high-speed-clock sequencing.
- Life-cycle initialization.
- OTP initialization and readiness dependencies.
- Strap sampling.
- ROM integrity-check sequencing.
- Processor release sequencing.
- Software-initiated low-power entry.
- Hardware-initiated wakeup.
- WFI behavior when an interrupt breaks the sleep condition.
- Sleep-abort conditions when OTP, life-cycle or flash activity is
  outstanding.
- Reset requests that follow paths distinct from ordinary low-power entry.
- Sparse-FSM fault handling and terminal recovery conditions.

Relevant source areas:

- `hw/top_earlgrey/ip_autogen/pwrmgr/`
- `hw/top_earlgrey/data/top_earlgrey.hjson`
- `hw/top_earlgrey/rtl/autogen/`

This is a source-derived description of the controller design. It does not
prove that the project has exercised low-power entry, wakeup, reset or
power-domain transitions on physical silicon.

The next pass should trace state encodings, state transitions, request and
acknowledgement signals, clock domains, reset behavior, timeout/error
handling and the exact sequencing dependencies in RTL.

## 7. Security inter-module wiring

The top-level HJSON declares inter-module connections that expose important
security and lifecycle dependencies.

The inspected declarations include relationships among:

- Alert handler and escalation recipients, including processor,
  life-cycle and power-management infrastructure.
- Alert-handler crash information and reset-manager storage.
- OTP key material and selected SRAM, flash and processor-cache interfaces.
- Key-manager outputs and cryptographic consumers such as AES, KMAC and
  OTBN.
- Power-manager control and reset, clock, OTP, life-cycle, flash and pinmux
  infrastructure.
- CSRNG and entropy-source hardware interfaces.
- CSRNG and EDN entropy-distribution interfaces.

These are declared hardware connections. They do not establish that a
security operation was exercised, that entropy quality was measured, or
that the design passed a security assessment.

A complete signal-flow map remains open. It should record source module,
destination module, exact signal/struct member, direction, clock/reset
context, purpose, generated RTL location and any security/lifecycle gating.

## 8. EDN instances, endpoints and consumers

The source analysis identifies two top-level EDN instances, EDN0 and EDN1.
The top-level configuration and generated RTL should both be cited for
instance and interface claims.

The inspected configuration records register bases:

- EDN0: `0x41170000`
- EDN1: `0x41180000`

The generated top declares endpoint request/response structures and
instance wiring. The source inspection also identified an AST EDN request
connection to EDN0 and tied-off EDN1 endpoint request slots. The exact
endpoint numbering and all consumer relationships must be maintained as
source-traced facts, not generalized into a claim that every declared slot
has an active consumer.

Relevant source areas:

- `hw/ip/edn/README.md`
- `hw/ip/edn/rtl/`
- `hw/top_earlgrey/data/top_earlgrey.hjson`
- `hw/top_earlgrey/rtl/autogen/top_earlgrey.sv`
- `hw/top_earlgrey/rtl/autogen/top_earlgrey_pkg.sv`

This section is a source-level architecture reference. It is not proof of
live entropy traffic, entropy quality, or equivalence to Titan M2, Weaver,
AoC or another entropy subsystem.

## 9. Existing verification collateral

The imported tree contains substantial design-verification and formal
collateral. The capability inventory records separate DV, formal and
physical-design categories. Individual IP directories contain their own
verification collateral; the absence of one aggregate top-level directory
does not establish that the collateral is absent.

Examples inspected:

- Power manager: UVM sequences for wakeup, abort, reset and low-power
  interactions; assertions and coverage collateral.
- Clock manager: clock gating, divider, frequency, external-clock and
  status-related verification collateral.
- Reset manager: reset-stretcher, software-reset, reset-info, CPU-info and
  alert-info sequences; reset-consistency assertions.
- EDN: RTL, testbench and verification-related source areas.

The existence of these files is classified as **verification collateral
present**. It must not be reported as a passing simulation or formal result
unless a result is tied to this exact source revision and its run
configuration.

For every claimed completed run, record:

- Exact source commit and local modifications, if any.
- Tool and version.
- Test/regression/formal target and configuration.
- Command line and environment.
- Exit status.
- Complete log and machine-readable result, where available.
- Waivers, exclusions and coverage limitations.

The source tree includes documentation that may link to rolling `latest`
reports. Such links are useful context but do not automatically prove that
the pinned revision passed the linked run.

## 10. Mainline and upstream compatibility boundaries

The Earlgrey source is a reference for hardware architecture and reusable
engineering methods, not a drop-in mainline platform.

Potentially reusable concepts include:

- TileLink host/device protocol structure.
- Register-generation and register-interface practices.
- Handshake, backpressure and request/acknowledgement state machines.
- Clock gating and idle qualification.
- Reset synchronization and reset-domain organization.
- Alert aggregation and escalation structure.
- Interrupt aggregation.
- Assertions, scoreboards, UVM sequencing and formal-property patterns.

Each candidate must be classified as one of:

1. Generic protocol or engineering pattern.
2. OpenTitan reusable IP with OpenTitan-specific dependencies.
3. Earlgrey top-specific generated integration.
4. Earlgrey ASIC/FPGA implementation choice.
5. Target-specific behavior that cannot be transferred without target evidence.

The current upstream OpenTitan `master` documentation may describe Earl
Grey 2 or later revisions. Compare it with the pinned `earlgrey_1.0.0`
source explicitly. Record the revision, changed behavior and source paths
for each comparison. Do not use current documentation to fill gaps in the
pinned snapshot without labeling it as a separate revision.

"Mainline-compatible" must mean that dependencies and interface assumptions
have been identified and that the relevant target's own implementation
supports them. It must not mean merely that the design is open source or
that an interface looks generic.

## 11. Audit corrections and known discrepancies

### Generated-IP location

Top-specific generated IP is present under:

`hw/top_earlgrey/ip_autogen/`

The capability audit's generic `hw/ip_autogen` path check must not be
interpreted as proof that generated IP is absent.

### Formal collateral location

Formal collateral exists under individual IP directories, including
top-specific generated IP areas such as:

`hw/top_earlgrey/ip_autogen/rv_plic/fpv/`

The absence of an aggregate `hw/top_earlgrey/fpv/` directory is not proof
that no formal collateral exists. Inventory and report formal paths by
subsystem.

### UART count discrepancy

The inspected narrative design README describes one UART, while the pinned
top configuration declares `uart0` through `uart3` and the generated top
package provides four UART base-address definitions.

For this snapshot, use the pinned configuration and generated package as
the architectural authority. Record the narrative discrepancy rather than
silently repeating stale prose. Recheck exact line references before
treating this as a source bug.

### Source links and submodule boundary

The repository path `resources/opentitan-earlgrey` is a submodule/gitlink
boundary in the GitHub view. The vendored source mirror used for direct
GitHub file links is:

`resources/opentitan-google-husky/imports/opentitan-earlgrey/`

Plan links should target the vendored mirror where direct file navigation is
needed, while retaining the submodule pin as provenance evidence.

## Hardware areas still requiring source investigation

These are deliberately not marked complete:

- ROM contents, ROM controller, integrity checking and boot flow.
- Main SRAM, retention SRAM, memory maps, scrambling and integrity.
- Flash controller, flash physical interface and lifecycle dependencies.
- OTP macro boundary, partitions, key paths and DAI/DIF interfaces.
- AST, analog boundary, clock/reset inputs and power-good interfaces.
- Pad ring, IO configuration, pinmux, pads and package-level signals.
- ASIC and FPGA top wrappers and their differences.
- Physical-design constraints, floorplan and implementation collateral.
- Complete interrupt and alert source/destination maps.
- Complete clock/reset consumer maps.
- Per-IP RTL, register, DV and formal inventory.
- Revision-matched simulation/formal/synthesis run evidence.

Do not infer memory macro implementation, analog behavior, pad electrical
behavior or silicon properties solely from behavioral RTL or HJSON.

## Husky applicability boundary

Husky/Tensor G3/Zuma, Titan M2, Weaver, AoC, Trusty, Linux kernel,
device-tree and physical-device evidence belong in a separate applicability
comparison. They are not part of the generic Earlgrey architecture.

For each proposed reuse, record:

- Earlgrey source commit and exact RTL/testbench path.
- Generic behavior being considered.
- Target-side interface evidence.
- Protocol, register, clock, reset and security differences.
- Whether the target-side block is known to exist.
- Independent adaptation and verification evidence.

The Husky physical evidence catalog is target-side context only. It does not
establish equivalence between Earlgrey IP and Husky hardware. EDN/CSRNG is
an architectural reference, not proof of Husky entropy-source equivalence.

## Source navigation

All paths below are relative to
`resources/opentitan-google-husky/imports/opentitan-earlgrey/` unless
otherwise stated.

- `hw/top_earlgrey/data/top_earlgrey.hjson`
- `hw/top_earlgrey/data/xbar_main.hjson`
- `hw/top_earlgrey/data/xbar_peri.hjson`
- `hw/top_earlgrey/rtl/autogen/top_earlgrey.sv`
- `hw/top_earlgrey/rtl/autogen/top_earlgrey_pkg.sv`
- `hw/top_earlgrey/ip_autogen/clkmgr/`
- `hw/top_earlgrey/ip_autogen/rstmgr/`
- `hw/top_earlgrey/ip_autogen/pwrmgr/`
- `hw/ip/edn/`
- `hw/top_earlgrey/ip_autogen/rv_plic/fpv/`

Repository evidence:

- Capability report:
  `resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/REPORT.md`
- File inventory:
  `resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845/file-inventory.csv`
- Weaver/Titan M2 provenance:
  `manifests/weaver-titan-m2-provenance-v1/REPORT.md`
- Husky physical evidence:
  `docs/hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md`
