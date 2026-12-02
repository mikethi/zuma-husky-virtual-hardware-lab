# Zuma-Husky Virtual Hardware Lab

[Ordered task roadmap](TASKSREADME.md)

A source-provenance-preserving engineering workspace for investigating and
developing a high-fidelity virtual hardware environment for Google Pixel 8 Pro
(Husky), Tensor G3 (Zuma / GS301), and associated hardware and firmware.

## Repository structure

The four source projects are independent Git submodules:

- `resources/omarchy`
- `resources/omamobile`
- `resources/linux-omamobile`
- `resources/opentitan-earlgrey`

The Google Husky integration target is maintained separately:

- `resources/opentitan-google-husky`

That integration target retains imported source snapshots and the associated
provenance, audit manifests, documentation, and future implementation areas.

## Important distinction

The Earlgrey OpenTitan repository is a historical OpenTitan reference. Its
presence does not establish equivalence with Google's Titan M2 implementation.

Software simulation, emulation, formal verification, source analysis, and
physical-device validation are distinct evidence categories. Results must
identify which category supports each claim.

## Working conventions

- Keep the four source repositories independent.
- Preserve imported snapshots until deliberate consolidation.
- Record provenance and hashes for imported material.
- Keep generated logs under `cli/log`.
- Do not treat an unlocked bootloader or successful image flash as proof of
  successful hardware initialization or complete device operation.


<!-- BEGIN ZHVL_ENGINEERING_PROGRESS_DASHBOARD -->
## Engineering progress dashboard

Legend:

- [x] Completed activity with supporting evidence.
- [ ] Planned activity.
- [~] Partially completed or awaiting verification.
- [!] Blocked by missing source, access or evidence.

A completed investigation does not mean that the corresponding hardware
subsystem is fully implemented or physically verified.

### Repository foundation and provenance

- [x] 🟩 **Establish the laboratory repository and source-project structure.**
- [x] 🟩 **Preserve the four principal source projects as independent submodules.**
- [x] 🟢 **Maintain the separate Google Husky integration target.**
- [x] 🟡 **Preserve imported snapshots and source provenance.**
- [x] 🟡 **Create a history-preserving local/GitHub integration commit.**
- [x] 🟡 **Add the Weaver endpoint architecture document to the project.**
- [ ] 🟠 Complete the local/GitHub integration pull-request lifecycle.
- [ ] 🔴 Automate source revision and submodule consistency checks.
- [ ] 🔴 Document repeatable source-update procedures.

Plan: [Repository integration and provenance](docs/plans/REPOSITORY-INTEGRATION-AND-PROVENANCE-PLAN.md)

### Husky DTB/DTBO and boot-image pipeline

- [x] 🟩 **Identify the Husky kernel DTB build target.**
- [x] 🟩 **Identify the Omamobile Husky device configuration.**
- [x] 🟢 **Identify the Husky M1 overlay and board identifiers.**
- [x] 🟢 **Trace the source-declared DTB and DTBO build/package implementation.**
- [x] 🟢 **Complete the V8 source-level execution-path audit.**
- [ ] 🟡 Rebuild and verify the DTB from recorded inputs.
- [ ] 🟡 Compile and inspect the intended overlays.
- [ ] 🟠 Verify packaged DTBO board identifiers and revisions.
- [ ] 🟠 Verify boot-image assembly and DTB/DTBO inclusion.
- [ ] 🟠 Verify AVB footer and vbmeta-chain consistency.
- [ ] 🔴 Verify bootloader acceptance.
- [ ] 🔴 Verify physical boot and hardware initialization.

Plan: [Husky DTB/DTBO build and validation](docs/plans/HUSKY-DTB-DTBO-BUILD-AND-VALIDATION-PLAN.md)

Evidence:
- [V7 DTB/DTBO audit](resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md)
- `cli/log/husky-dtb-execution-path-v8-20261130-040128.log`

### Kernel and Linux integration

- [x] 🟩 **Identify the Husky device and kernel configuration.**
- [x] 🟩 **Identify the Omamobile kernel build workflow.**
- [x] 🟢 **Produce the Husky kernel/modules build archive.**
- [x] 🟢 **Verify the modules archive's Zstandard integrity.**
- [x] 🟡 **Record the archive hash and module count.**
- [ ] 🟡 Reproduce the build from recorded source and toolchain revisions.
- [ ] 🟠 Verify kernel image and configuration hashes.
- [ ] 🟠 Verify module dependency and installation metadata.
- [ ] 🔴 Validate boot-image compatibility.
- [ ] 🔴 Verify physical driver initialization.

Plan: [Husky kernel integration and validation](docs/plans/HUSKY-KERNEL-INTEGRATION-AND-VALIDATION-PLAN.md)

Recorded archive:
`modules-7.3.0-rc6-omamobile-push1-gc143303b9e9c.tar.zst`

SHA-256:
`6efc40bc6924d4e43b985da5e643460dd3e19d8b96644ad56740465602442816`

### Titan M2, GSC and Weaver

- [x] 🟩 **Separate the GSA/AoC and GSC/Weaver investigations.**
- [x] 🟩 **Examine recovery-derived Weaver service and transport references.**
- [x] 🟢 **Record the referenced `/dev/gsc0` and `GSC_IOC_GSA_NOS_CALL` path.**
- [x] 🟢 **Identify the Android-facing Weaver operations.**
- [x] 🟢 **Separate Weaver transport from recovery storage-proxy/RPMB.**
- [x] 🟡 **Document the proposed serialized GSC transport architecture.**
- [x] 🟡 **Record the initial Titan M2 provenance milestone.**
- [ ] 🟠 Verify the actual Husky kernel GSC interface.
- [ ] 🟠 Verify the shipping service-to-transport relationship.
- [ ] 🟠 Implement a bounded virtual Weaver model.
- [ ] 🔴 Test reset, timeout, concurrency and uncertain-write behavior.
- [ ] 🔴 Obtain physical-device evidence.

Plan: [Titan M2 provenance investigation](docs/plans/TITAN-M2-PROVENANCE-INVESTIGATION-PLAN.md)

Architecture: [Titan M2 Weaver endpoint architecture](docs/architecture/TITAN-M2-WEAVER-ENDPOINT-ARCHITECTURE.md)

Evidence:
- `manifests/weaver-titan-m2-provenance-v1/REPORT.md`
- `manifests/weaver-titan-m2-provenance-v1/provenance-ledger.csv`
- `manifests/weaver-titan-m2-provenance-v1/source-baseline.txt`

### OpenTitan Earlgrey reference

- [x] 🟩 **Import and preserve the Earlgrey reference source.**
- [x] 🟢 **Inspect EDN source and state-machine components.**
- [x] 🟢 **Identify the two top-level EDN instances and endpoint structure.**
- [x] 🟡 **Establish the boundary between reusable verification patterns and**
  Titan M2-specific behavior.
- [ ] 🟠 Extract reusable handshake, reset and backpressure test patterns.
- [ ] 🟠 Create laboratory-owned verification components.
- [ ] 🔴 Validate adapted components independently.

Plan: [Earlgrey reference and verification](docs/plans/EARLGREY-REFERENCE-AND-VERIFICATION-PLAN.md)

### Virtual Zuma hardware environment

- [x] 🟩 **Establish the virtual-hardware objective and evidence policy.**
- [x] 🟩 **Inventory the initial source foundation.**
- [x] 🟢 **Identify major subsystem integration targets.**
- [ ] 🟢 Define the Zuma machine topology and address-space model.
- [ ] 🟡 Evaluate QEMU machine and device-model extension points.
- [ ] 🟡 Define CPU, interconnect, interrupt and DMA models.
- [ ] 🟡 Define clock, reset and power-state models.
- [ ] 🟠 Integrate device-tree-derived hardware descriptions.
- [ ] 🟠 Model firmware and Linux-driver interfaces.
- [ ] 🔴 Build subsystem simulation and regression tests.
- [ ] 🔴 Compare virtual behavior against physical Husky measurements.

Plan: [Virtual Zuma architecture and implementation roadmap](docs/plans/VIRTUAL-ZUMA-ARCHITECTURE-AND-IMPLEMENTATION-ROADMAP.md)

### Storage, GPU and connectivity

- [x] 🟩 **Identify UFS, GPU, wireless and graphics-proxy investigation targets.**
- [ ] 🟢 Validate the UFS/pinctrl proof of concept.
- [ ] 🟢 Establish the storage-controller model.
- [ ] 🟡 Investigate Mali-G715 and `1f000000.mali`.
- [ ] 🟡 Investigate BCM4389/bcmdhd.
- [ ] 🟠 Investigate HuskyFE and glproxy/vkproxy.
- [ ] 🟠 Establish display, wireless and peripheral models.
- [ ] 🔴 Compare modeled behavior with physical observations.

Plan: [Zuma peripheral and subsystem integration](docs/plans/ZUMA-PERIPHERAL-AND-SUBSYSTEM-INTEGRATION-PLAN.md)

### Verification and evidence infrastructure

- [x] 🟩 **Establish source-inspection and provenance-reporting conventions.**
- [x] 🟩 **Establish audit manifest and log locations.**
- [x] 🟢 **Establish distinct source, build, artifact, simulation and physical**
  evidence categories.
- [ ] 🟡 Standardize manifest schemas.
- [ ] 🟡 Automate report and artifact hash recording.
- [ ] 🟡 Add repeatable build and artifact verification.
- [ ] 🟠 Add subsystem simulation regression tests.
- [ ] 🔴 Add formal verification where appropriate.
- [ ] 🔴 Establish physical-device reference procedures.

Plan: [Verification and evidence management](docs/plans/VERIFICATION-AND-EVIDENCE-MANAGEMENT-PLAN.md)

### Evidence status rules

A checkbox records completion of the stated activity only. Use explicit
evidence labels in reports:

- `SOURCE_OBSERVED`
- `DOCUMENTED_REFERENCE`
- `PROPOSED_ARCHITECTURE`
- `IMPLEMENTED`
- `BUILD_VERIFIED`
- `ARTIFACT_VERIFIED`
- `SIMULATION_VERIFIED`
- `FORMALLY_VERIFIED`
- `DEVICE_OBSERVED`
- `PHYSICAL_BOOT_VERIFIED`
- `UNKNOWN`

Do not promote a source inspection to build evidence, a successful build to
artifact evidence, or a successful flash to physical-boot evidence.

<!-- END ZHVL_ENGINEERING_PROGRESS_DASHBOARD -->

---

# Husky DTB/DTBO Build-Path Audit — 2026-11-30

<!-- HUSKY_DTB_DTBO_BUILD_AUDIT_V7_2026-11-30 -->

## Scope and result

The read-only V7 inspection found a source-declared and device-configured
Pixel 8 Pro (Husky / Tensor G3 / Zuma) device-tree build and packaging path
across the imported Linux-Omamobile kernel and Omamobile repositories.

This is evidence of implementation in the source tree. It is not, by itself,
proof that a particular build executed successfully, that its output was
packaged correctly, or that the resulting images booted on physical hardware.

## 1. Kernel DTS build-rule evidence

Repository:
`resources/opentitan-google-husky/imports/linux-omamobile/`

File:
`arch/arm64/boot/dts/exynos/google/Makefile`

Relevant locations:

- Line 12: declares `zuma-husky.dtb` as a device-tree build target.
- Line 24: applies `DTC_FLAGS_zuma-husky += -@`.

The target declaration is direct Husky-specific kernel build-rule evidence.
The `-@` flag enables symbol information used by device-tree overlay workflows.

## 2. Omamobile Husky device configuration

Repository:
`resources/opentitan-google-husky/imports/omamobile/`

File:
`device/husky/device.conf`

Relevant locations:

- Line 19: `CODENAME=husky`
- Line 21: `SOC=zuma`
- Line 25: `COMPATIBLE="google,zuma-husky"`
- Line 29: `DTB=exynos/google/zuma-husky.dtb`
- Line 30: documents the Zuma ABL base-DTB selection distinction involving
  `/soc_id` and the stock base DTBs.
- Lines 46–50: configure the Husky M1 overlay and board identifiers:
  `DTBO_SOURCE=husky-m1-overlay.dts`,
  `DTBO_BOARD_ID=0x40206`,
  `DTBO_BOARD_REV=0x10000`.
- Line 65: declares the boot image set:
  `boot init_boot vendor_boot vendor_kernel_boot dtbo`.

The configured DTB path agrees with the kernel target location.

## 3. Omamobile build implementation

Repository:
`resources/opentitan-google-husky/imports/omamobile/`

File:
`bin/omamobile`

Relevant locations:

- Line 412: invokes the kernel build with
  `Image.gz dtbs modules`.
- Lines 926–927: locate the configured DTB beneath the kernel output tree.
- Lines 964–974: compile device overlays and apply them to the base DTB.
- Lines 1120–1127: validate the board overlay identifiers, compile the
  board overlay, and package it into `dtbo.img`.

These locations establish that the repository contains implementation for
the kernel DTB build, device overlay application, and board DTBO packaging.
They do not establish that every path is reached in a specific Husky build.

Additional related implementation locations:

- `tools/stage-boot-files`: lines 19–21, 50, 106–108, 223–237.
- `tools/kernel-pr-check`: lines 363–398 and 471–482.
- `tools/release`: lines 444–448, which compare the device-package DTBO
  with the release bundle DTBO.

## 4. Husky overlay source

File:
`resources/opentitan-google-husky/imports/omamobile/device/husky/husky-m1-overlay.dts`

V7 verified that this file exists.

Recorded size: 586 bytes.

Recorded SHA-256:
`67ff87dade6474f8deb8e359db6011a0cbabbceefdfd1964bb22b118528167d3`

The device configuration associates this overlay with board ID `0x40206`
and board revision `0x10000`.

## 5. Historical bring-up and AVB evidence

File:
`resources/opentitan-google-husky/imports/omamobile/device/husky/BRINGUP-M1.md`

Relevant locations:

- Line 108: records the historical AVB footer requirement for Zuma's
  chained `boot` and `init_boot` partitions, and discusses the proposed
  `AVB_FOOTERS="boot init_boot"` descriptor key.
- Line 178: records a historical Husky DTB/ABL test result involving
  `zuma-husky` and `/soc_compatible`.

These are historical bring-up records. They must not be treated as proof
that the current imported build implementation already performs every
described AVB operation.

The AVB footer behavior must be verified directly in the current image
build and signing paths. In particular, determine whether both chained
images receive the required footers and whether the resulting metadata is
consistent with the configured vbmeta chain.

## 6. V7 inspection metrics

V7 inspected the imported source trees in read-only mode and reported:

- Kernel DTS Makefiles inspected: 48
- Kernel DTS build-rule matching lines: 786
- Omamobile build/config matching lines: 187
- Exact Husky kernel DTB build-rule matches: 2
- Omamobile overlay-related matches: 7
- Husky M1 overlay source: present

The broad match totals include generic build rules and documentation.
They are not counts of Husky-specific build targets.

V7 did not compile a device tree, apply an overlay, execute the image
build, inspect newly generated image contents, or boot a device.

## 7. Required follow-up: V8 execution-path audit

The next audit should remain read-only and trace the actual Husky build path
from device selection to final image artifacts.

It should inspect:

1. Device configuration loading and validation.
2. Whether the Husky configuration selects the expected kernel tree,
   output directory, and `zuma-husky.dtb` target.
3. The actual Zuma base-DTB selection logic, including the documented
   `/soc_compatible` versus `/soc_id` distinction.
4. DTB output path and existence checks.
5. Device overlay compilation and application order.
6. Board overlay compilation and `dtbo.img` packaging.
7. Whether the configured board ID and revision reach the packaged entry.
8. Boot-image assembly and the inclusion of the intended DTB/DTBO artifacts.
9. AVB footer creation for chained partitions, especially `boot` and
   `init_boot`.
10. Release bundle and device-package consistency checks.

Each step should be classified as:

- IMPLEMENTED_AND_REACHABLE_FOR_HUSKY
- IMPLEMENTED_BUT_NOT_REACHABLE_FOR_HUSKY
- MISSING_OR_INCONSISTENT
- REQUIRES_BUILD_OR_DEVICE_VERIFICATION

The audit must distinguish source inspection, successful compilation,
artifact inspection, bootloader acceptance, and a successful physical boot.
These are separate levels of evidence.

## 8. V7 report location and integrity

V7 report directory:

`resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501`

Key artifacts:

- `REPORT.md`
- `summary.json`
- `kernel-dts-build-rule-hits.csv`
- `kernel-dts-makefile-inventory.txt`
- `omamobile-dtb-dtbo-build-hits.csv`

V7 `REPORT.md` SHA-256:

`eb8e45fd40b07fe6c756f51280c48503d04493a5c2758347a9d74fcf08327138`

The V7 audit was read-only and reported that no imported source files
were modified during that inspection. This documentation append is a
separate, intentional documentation-only change.

<!-- BEGIN ZHVL_CURRENT_ENGINEERING_BASELINE_2026_11_30 -->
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
<!-- END ZHVL_CURRENT_ENGINEERING_BASELINE_2026_11_30 -->

---

# Titan M2, Weaver and GSC Investigation — 2026-11-30

<!-- BEGIN ZHVL_TITAN_M2_WEAVER_GSC_BASELINE_2026_11_30 -->

## 1. Weaver architecture investigation

The laboratory now has an initial source-derived architecture for investigating the Android Weaver interface and its possible relationship to Google's Titan M2 / GSC security hardware.

The architecture distinguishes three layers:

1. **Android-facing Weaver interface** — the `android.hardware.weaver.IWeaver/default` service and its `getConfig`, `read` and `write` operations.
2. **Weaver protocol and adapter layer** — translates the Android-facing operations into the underlying request and response representation.
3. **GSC transport layer** — the proposed serialized transport to the Google Security Chip, subject to verification against the actual Husky platform implementation and available interfaces.

These layers must remain independently testable. An Android service implementation does not establish that the underlying hardware transport is available or functional.

### Recovery-derived implementation references

The following recovery-side sources were examined as architectural references:

- Repository: `leegarchat/twrp_device_google_pixels`
- Branch: `R12_16`
- Reference commit: `274afbe5b6273e99e370b3745dd14446e24e629d`

Relevant source areas include:

- `include/recovery-tensor-daemon/src/weaver/service.rs`
- `include/recovery-tensor-daemon/src/weaver/proto.rs`
- `include/recovery-tensor-daemon/src/weaver/gsc.rs`
- `patches/files/modified/system/vold/Weaver1.cpp`
- `patches/files/modified/system/vold/Decrypt.cpp`
- `docs/decrypt.md`

The recovery implementation provides useful evidence for a possible service-to-GSC request path. It is a recovery-derived reference, not proof that the same implementation, protocol, or ABI exists in the shipping Husky firmware or kernel.

### Android and storage integration

The Android-side reference includes the `.weaver` metadata format:

- One version byte.
- A four-byte big-endian slot identifier.

The referenced Vold path uses `PERSONALISATION_WEAVER_KEY` when deriving the key and calls `IWeaver.read(slot, key)` through the Android Weaver interface.

The reference also contains a separate `recovery_storageproxyd` path for Trusty IPC/RPMB-related storage operations.

**Important:** the storage-proxy/RPMB path is not the Weaver GSC transport. These interfaces must not be merged into one assumed hardware path merely because they participate in related recovery or decryption workflows.

### GSC request and transport observations

The recovery reference contains the following implementation details:

- GSC device access through `/dev/gsc0`.
- `GSC_IOC_GSA_NOS_CALL` as the referenced ioctl.
- GSC application ID `0x03`.
- A maximum buffer size of 4096 bytes.
- A 24-byte request descriptor.
- A mutex protecting the shared transport buffer.
- A zero call status representing transport-level success in the referenced implementation.
- Protocol operation parameters:
  - `getConfig`: 0
  - `write`: 1
  - `read`: 2

These are observations about the examined recovery reference. They are not independently verified Husky kernel UAPI guarantees or confirmation of Titan M2 internals.

### Proposed virtual transport model

The architecture uses one serialized transport rather than assuming that three independent hardware queues exist for `getConfig`, `read` and `write`.

The proposed logical state progression is:

`OFFLINE → READY → REQUEST_QUEUED → IN_FLIGHT → RESPONSE_VALIDATION → COMPLETE → READY`

Transport or protocol failures transition to a fault state. Reset invalidates outstanding work. Shared request and response buffers require explicit ownership and zeroization rules.

A virtual model should separately report:

- Transport errors.
- Protocol errors.
- Weaver operation errors.
- Platform or device availability errors.

A failed or uncertain write must not be blindly retried: the model must represent the possibility that the operation reached the device even if the response was lost.

The proposed `gsc_nos_xfer(...)` adapter is an architectural abstraction. It is not a claim that this function already exists in the Husky kernel or that it is an established Linux UAPI.

## 2. GSA / AoC and GSC / Weaver are separate investigations

The laboratory tracks Google security and always-on subsystems separately.

- **GSA / AoC:** the application and always-on processor integration work, including the Linux-facing support investigated in the Husky kernel.
- **GSC / Weaver:** the security-chip transport and Android Weaver operation path investigated through recovery references and protocol analysis.

The Husky Linux PR reference:

`https://github.com/derekross/linux-omamobile/pull/313`

is relevant to the GSA/AoC investigation. It is not evidence that the GSC/Weaver interface is implemented.

Searches in the examined `derekross/linux-omamobile` and `derekross/omamobile` source trees did not locate the exact recovery-reference symbols and paths, including `GSC_IOC_GSA_NOS_CALL` and `/dev/gsc0`.

That is a bounded search result, not proof that the interface is absent from every kernel branch, downstream patch set, firmware component, or proprietary implementation.

## 3. Earlgrey OpenTitan reference boundary

The imported OpenTitan Earlgrey source tree is a substantial RTL, firmware, verification, formal-analysis and build-system reference.

It is useful for studying reusable hardware-engineering patterns, including:

- Finite-state-machine structure.
- Request/acknowledgement handshakes.
- Backpressure and endpoint flow control.
- Reset behavior.
- Error propagation.
- Buffer clearing and lifecycle handling.
- Register interfaces and interrupt behavior.
- Verification and formal-property organization.

It is not a substitute implementation of Tensor G3, Zuma, Titan M2 or Google's proprietary security hardware.

### EDN investigation

The Earlgrey Entropy Distribution Network (EDN) was examined as a reference subsystem.

Relevant source areas include:

- `edn.sv`
- `edn_core.sv`
- `edn_main_sm.sv`
- `edn_ack_sm.sv`
- `edn_field_en.sv`
- `edn_reg_top.sv`
- `edn_pkg.sv`

The examined Earlgrey top-level design contains two EDN instances:

- EDN0, with eight endpoints.
- EDN1, with one endpoint.

The documented consumer relationships include Key Manager, OTP, AST, KMAC, Alert Handler, AES, OTBN URND and Ibex-related consumers. EDN1 is associated with OTBN RND.

The EDN is an entropy-distribution subsystem. It is not a Weaver implementation, a GSC transport, or evidence of Titan M2's internal architecture.

Only general engineering patterns such as handshaking, backpressure, reset handling, endpoint isolation and error-state design should be transferred into the laboratory's proposed models. Entropy-specific semantics must not be reused as if they described Weaver operations.

## 4. Titan M2 provenance and evidence requirements

Titan M2 investigation is maintained as a separate provenance-driven workstream.

The laboratory must distinguish:

- Publicly documented platform behavior.
- Recovery-derived implementation observations.
- Kernel source and UAPI evidence.
- Firmware and service-interface evidence.
- Proposed architecture.
- Simulated behavior.
- Physical-device measurements.

A recovery implementation can demonstrate that a particular software path has been implemented in that recovery project. It cannot, by itself, establish the exact hardware protocol, cryptographic implementation, anti-hammering behavior, persistence model, timing, or internal state machine of the shipping Titan M2.

Unknown or proprietary behavior must remain explicitly marked as unknown, inferred, or modeled.

### Required future evidence

The Titan M2 workstream should seek:

1. A verified Husky kernel interface or driver path.
2. A verified device-node and ioctl relationship, where applicable.
3. Protocol framing and request/response validation evidence.
4. Reset, timeout, concurrency and error behavior.
5. Android service registration and lifecycle evidence.
6. The relationship between Weaver operations and the device's actual storage/decryption path.
7. Physical-device observations where they can be collected safely.
8. A clear distinction between transport success and successful completion of a security operation.

## 5. Weaver provenance milestone artifacts

The initial Weaver/Titan M2 provenance milestone report is recorded under:

`manifests/weaver-titan-m2-provenance-v1/`

Key artifacts:

- `REPORT.md`
- `provenance-ledger.csv`
- `source-baseline.txt`

The associated investigation plan is:

`docs/plans/TITAN-M2-PROVENANCE-INVESTIGATION-PLAN.md`

The milestone report records source references and provenance. It does not establish a completed Titan M2 implementation or physical-device validation.

The corresponding execution log is retained under:

`cli/log/`

The milestone-recording activity was intended to document and inventory existing evidence, not to modify imported source implementations.

## 6. Repository integration and architecture documentation

The laboratory's repository integration work preserves the distinction between the laboratory's own integration layer and the independent source projects.

The four principal source repositories remain independent Git submodules:

- `resources/omarchy`
- `resources/omamobile`
- `resources/linux-omamobile`
- `resources/opentitan-earlgrey`

The Google Husky integration target remains separately maintained under:

`resources/opentitan-google-husky`

The Titan M2 Weaver endpoint architecture was documented in:

`docs/architecture/TITAN-M2-WEAVER-ENDPOINT-ARCHITECTURE.md`

That architecture document was introduced through the Weaver endpoint architecture change merged into the repository's GitHub `main` branch on 2026-11-30.

The architecture document is a proposed integration and modeling boundary. It must not be read as proof that the proposed transport adapter or a complete Titan M2 hardware model has already been implemented.

## 7. Virtual hardware implementation boundaries

The intended laboratory is broader than a device-tree or kernel build workspace. Its long-term objective is a traceable, testable virtual hardware environment for the Husky / Zuma platform.

The implementation should progressively model and connect:

- SoC-level topology and address spaces.
- CPU and subsystem boundaries.
- Interconnects and register interfaces.
- Interrupt routing and DMA.
- Reset, clock and power sequencing.
- Device-tree-described hardware.
- Firmware and bootloader interactions.
- Linux drivers and userspace services.
- Storage and UFS behavior.
- GPU and display interfaces.
- Wireless and connectivity subsystems.
- Security boundaries and hardware-backed services.
- Timing, error handling and state transitions.

Each modeled component should identify its source of truth, interface assumptions, known unknowns, validation method and current implementation status.

A software model must not claim cycle accuracy, electrical fidelity, cryptographic equivalence or undocumented proprietary behavior unless those properties have actually been implemented and validated.

## 8. Evidence and implementation status vocabulary

Use explicit status labels in audit reports, architecture documents and manifests.

| Status | Meaning |
|---|---|
| `SOURCE_OBSERVED` | The behavior or interface is present in an identified source. |
| `DOCUMENTED_REFERENCE` | A document describes the behavior, but implementation has not necessarily been verified. |
| `PROPOSED_ARCHITECTURE` | A design or interface is proposed for the laboratory. |
| `IMPLEMENTED` | The laboratory contains an implementation of the described component. |
| `BUILD_VERIFIED` | The relevant implementation successfully compiled or built. |
| `ARTIFACT_VERIFIED` | The generated artifact was inspected and passed the stated checks. |
| `SIMULATION_VERIFIED` | The modeled behavior passed the stated virtual test. |
| `FORMALLY_VERIFIED` | The stated properties passed the identified formal verification process. |
| `DEVICE_OBSERVED` | The behavior was observed on a physical device. |
| `PHYSICAL_BOOT_VERIFIED` | The specified image completed the defined physical boot and initialization checks. |
| `UNKNOWN` | Available evidence does not establish the behavior. |

A status applies only to the specific component, configuration, revision and test described in its evidence record. It must not be generalized to the whole platform.

## 9. Continuing engineering priorities

The following work remains necessary:

1. Complete the configuration-aware kernel and device-tree dependency closure.
2. Verify actual Husky DTB and DTBO compilation, selection and packaging.
3. Verify boot-image assembly and AVB metadata against the intended partition chain.
4. Establish reproducible kernel and userspace build provenance.
5. Inspect the Bezel project before deciding whether it provides useful emulator infrastructure.
6. Evaluate QEMU extension points for a Zuma-specific machine model.
7. Separate verified GSA/AoC support from unverified GSC/Weaver support.
8. Find and verify the actual Husky GSC kernel and userspace interface, if publicly available.
9. Implement the Weaver adapter and serialized transport model only with clearly labeled assumptions.
10. Develop Earlgrey-derived verification patterns without importing EDN semantics into unrelated subsystems.
11. Implement and validate the UFS/pinctrl proof of concept.
12. Establish physical-device reference measurements and boot evidence.
13. Maintain provenance, hashes, source revisions and reproducible test records for each milestone.

<!-- END ZHVL_TITAN_M2_WEAVER_GSC_BASELINE_2026_11_30 -->

## Husky physical evidence

The existing physical bring-up results, unit variants, subsystem limitations
and Zuma emulation implications are indexed in
[the Husky physical evidence catalog](docs/hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md).
The catalog distinguishes physical observations from source facts, build
artifacts, partial results and untested functionality.

<!-- BEGIN LWIZ DEVICE TREE LAB -->

## LWIZ Device-Tree and Virtual Hardware Lab

A dedicated workstream tracks the Pixel 8 Pro Husky / Tensor G3 device-tree dependency pipeline, runtime module reconciliation, and virtual hardware implementation plan.

**Project documentation:** [LWIZ Device-Tree Lab](./projects/lwiz-device-tree-lab/README.md)

Key documents:

- [Architecture and evidence model](./projects/lwiz-device-tree-lab/ARCHITECTURE.md)
- [Device-tree parsing pipeline](./projects/lwiz-device-tree-lab/DEVICE-TREE-PIPELINE.md)
- [Runtime module inventory](./projects/lwiz-device-tree-lab/RUNTIME-MODULE-INVENTORY.md)
- [Build and implementation plan](./projects/lwiz-device-tree-lab/BUILD-AND-IMPLEMENTATION-PLAN.md)
- [Integration checklist](./projects/lwiz-device-tree-lab/INTEGRATION-CHECKLIST.md)
- [Evidence register](./projects/lwiz-device-tree-lab/EVIDENCE-REGISTER.md)

### Integration tasks

- [ ] 🟩 Resolve the exact D: path for the LWIZ expanded-region inventory.
- [ ] 🟩 Fingerprint source inputs and runtime module files.
- [ ] 🟢 Implement structured DTS/DTB parsing and phandle resolution.
- [ ] 🟢 Build resource and provider/consumer dependency graphs.
- [ ] 🟡 Match device-tree compatibles to drivers and probe dependencies.
- [ ] 🟡 Map driver sources through Kbuild and Kconfig dependency closure.
- [ ] 🟡 Reconcile runtime modules, vermagic, dependencies, aliases, and symbols.
- [ ] 🟠 Generate and validate a proposed Husky kernel configuration.
- [ ] 🟠 Implement virtual hardware models in dependency order.
- [ ] 🔴 Run parser, graph, build, artifact, and virtual-device tests.
- [ ] 🔴 Update the evidence register with independently verified results.

**Evidence boundary:** source presence, module-file presence, successful builds, and successful flashing are not equivalent to driver initialization or physical boot.

<!-- END LWIZ DEVICE TREE LAB -->
