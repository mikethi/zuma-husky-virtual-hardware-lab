# Husky DTB/DTBO Build and Validation Plan

## Objective

Trace and validate the Pixel 8 Pro Husky device-tree path from device
configuration through kernel DTB construction, overlays, DTBO packaging,
boot-image assembly and AVB metadata.

## Candidate approaches

1. Search for Husky-specific strings only.
   - Advantage: fast discovery.
   - Disadvantage: does not establish execution order or reachability.

2. Trace configuration loading and actual build-script control flow.
   - Advantage: connects device selection to the relevant build operations.
   - Disadvantage: source inspection still cannot prove a successful build.

3. Build and inspect the resulting artifacts.
   - Advantage: provides compilation and artifact evidence.
   - Disadvantage: requires the correct toolchain and build environment.

## Selected approach

Use staged validation: source discovery, configuration-aware control-flow
inspection, compilation, artifact inspection, bootloader acceptance and
physical boot verification. Each stage is reported independently.

This avoids treating a source declaration as proof that a build path executed.

## Completed work

- [x] [V7 inspected kernel DTS Makefiles and identified the Husky DTB target.](../../resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md)
  Evidence: [V7 DTS/build-rule report](../../resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md). V7 source-level DTS Makefile and Husky DTB target inspection. This does not prove a DTB was generated.
- [x] [Identified the Husky device configuration and M1 overlay.](../../resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md)
  Evidence: [V7 DTS/build-rule report](../../resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md). V7 source-level build-rule investigation; device configuration and overlay identification only.
- [x] [Identified the DTB and DTBO build/package implementation.](../../resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md)
  Evidence: [V7 DTS/build-rule report](../../resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md). V7 source-level build/package implementation and rule inspection. No successful DTB/DTBO build is established by this report.
- [x] [V8 traced the source-declared Husky DTB/DTBO execution path.](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md)
  Evidence: [V8 execution-path report](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md); [V8 source-match index](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/source-matches.csv). V8 source-level execution-path trace. It is not a generated artifact or boot result.
- [x] [Recorded the distinction between `/soc_compatible` and `/soc_id`](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md)
  selection references.
  Evidence: [V8 execution-path report](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md); [V8 source-match index](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/source-matches.csv). V8 source trace documenting the distinct `/soc_compatible` and `/soc_id` fields.
  selection references.
- [x] [Recorded the configured board ID and board revision.](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md)
  Evidence: [V8 execution-path report](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md); [V8 source-match index](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/source-matches.csv). V8 source trace of configured board ID and board revision; not validation of a generated DTBO entry.
- [x] [Recorded the historical AVB footer requirements for `boot` and](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md)
  `init_boot`.
  Evidence: [V8 execution-path report](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md); [V8 source-match index](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/source-matches.csv). V8 source trace of historical AVB footer handling requirements; not proof of footer generation or vbmeta-chain validation.
  `init_boot`.

## Important files and why they are included

| Path | Purpose |
|---|---|
| `resources/opentitan-google-husky/imports/linux-omamobile/arch/arm64/boot/dts/exynos/google/Makefile` | Husky DTB target and DTC flags |
| `resources/opentitan-google-husky/imports/omamobile/device/husky/device.conf` | Device selection, DTB, overlay and image configuration |
| `resources/opentitan-google-husky/imports/omamobile/device/husky/husky-m1-overlay.dts` | Husky board overlay source |
| `resources/opentitan-google-husky/imports/omamobile/bin/omamobile` | Build and packaging control flow |
| `resources/opentitan-google-husky/imports/omamobile/device/husky/BRINGUP-M1.md` | Historical bring-up and AVB context |
| `resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md` | V7 source-level audit |
| `cli/log/husky-dtb-execution-path-v8-20261130-040128.log` | V8 execution-path audit log |

## Remaining work

- [ ] Re-run the DTB build from a recorded clean output directory.
- [ ] Inspect the generated DTB and verify its identity.
- [ ] Compile and inspect each intended overlay.
- [ ] Verify the DTBO entry board ID and revision in the artifact.
- [ ] Inspect boot-image assembly and verify the intended DTB/DTBO inclusion.
- [ ] Verify AVB footer creation and vbmeta-chain consistency.
- [ ] Compare release and device-package artifacts.
- [ ] Verify bootloader acceptance.
- [ ] Verify physical boot and hardware initialization.

## Acceptance criteria

A source-level audit is complete when the control flow and configuration are
documented. Build validation requires successful compilation. Artifact
validation requires inspecting the generated files. Physical boot validation
requires recorded device-side evidence. These are separate acceptance levels.

## DTB/DTBO source evidence and provenance

- V7 source build-rule report: [REPORT.md](../../resources/opentitan-google-husky/manifests/husky-dtb-build-rules-v7-20261130-025501/REPORT.md).
- V7 report SHA-256: `eb8e45fd40b07fe6c756f51280c48503d04493a5c2758347a9d74fcf08327138`.
- V7 report tracked by Git: `true`.
- V8 source execution-path report: [REPORT.md](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/REPORT.md).
- V8 source-match index: [source-matches.csv](../../cli/log/husky-dtb-execution-path-v8-20261130-040128/source-matches.csv).
- V8 report SHA-256: `a9f954dc1d072ae93769ec649646a8bf93e294562a4ce843012989b4a89e35e2`.
- V8 report tracked by Git: `false`.
- V8 source-match CSV tracked by Git: `false`.
- V7 classification: source-level DTS Makefile, target, and build-rule inspection.
- V8 classification: source-level DTB/DTBO execution-path, board-ID/revision, and historical AVB-footer tracing.
- These reports do not establish a generated DTB/DTBO, binary identity validation, overlay compilation, boot-image assembly, AVB footer creation, vbmeta-chain consistency, bootloader acceptance, or physical boot.


## Source reconciliation and historical physical-device evidence

Review date: 2026-11-30
Review baseline: the repository's `main` branch at the time of this review.

This section reconciles the earlier source-only DTB/DTBO audit with the
implemented Husky packaging path and the historical device results recorded
in the imported Omamobile bring-up notes. It deliberately separates source
implementation, historical device evidence, and validation still required
against a reproducible build from the current source revisions.

### 1. Current source implementation confirmed

The following implementation is present in the committed source:

- `resources/opentitan-google-husky/imports/omamobile/device/husky/device.conf`
  declares:
  - `DTB=exynos/google/zuma-husky.dtb`
  - `SOC_COMPATIBLE="b0-foplp:0x9865:1:0:0 b1-foplp:0x9865:1:1:0"`
  - `DTBO_SOURCE=husky-m1-overlay.dts`
  - `DTBO_BOARD_ID=0x40206`
  - `DTBO_BOARD_REV=0x10000`
  - `BOOT_IMAGES="boot init_boot vendor_boot vendor_kernel_boot dtbo"`
  - `AVB_FOOTERS="boot:0x4000000 init_boot:0x800000"`
  - `AVB_ROLLBACK_INDEX=1791158400`
  - `AVB_SECURITY_PATCH=2026-10-05`

- `resources/opentitan-google-husky/imports/omamobile/bin/omamobile`
  contains the corresponding packaging implementation:
  - Checks that the configured DTB and kernel image exist.
  - Checks the base DTB's `/soc_compatible` entries against the descriptor.
  - Compiles the configured board overlay and checks its board ID and revision.
  - Packages the board overlay into `dtbo.img` using the configured identifiers.
  - Builds the Android header-v4 boot-image layout.
  - Places the base DTB and initramfs in `vendor_kernel_boot` for this
    descriptor's image layout.
  - Calls `avb_footers` when `AVB_FOOTERS` is configured.
  - Uses `avbtool add_hash_footer` for each declared image, with the
    configured partition size, rollback index, security-patch property,
    OS-version property, SHA-256 salt, and RSA-4096/SHA-256 algorithm.
  - Checks that each footer-bearing image has exactly the declared
    partition size.

**Classification:** source implementation confirmed by inspection. This
does not establish that the current source has been rebuilt successfully,
that current output images contain the expected structures, or that the
current vbmeta chain accepts those images.

### 2. Historical physical-device evidence

The historical record is in:

`resources/opentitan-google-husky/imports/omamobile/device/husky/BRINGUP-M1.md`

It records the following distinct results:

- **Test 8 — bootloader acceptance:** after adding AVB hash footers to
  `boot` and `init_boot`, ABL proceeded past the prior rejection and reached
  the orange-state screen. The phone then remained at a frozen logo.
  This is evidence of bootloader acceptance of that historical image set,
  not a successful Linux boot.

- **Test 18 — USB/userspace gate:** with the zuma USB PHY/control-block
  implementation, the host enumerated the USB gadget. Ping and SSH worked,
  the init reached `ready`, and the recorded kernel had nine CPUs online.
  The same test later exposed the ABL cluster-watchdog reset.

- **Test 19 — watchdog follow-up:** the recorded zuma watchdog driver
  reported both cluster watchdogs inactive with reset disabled; the phone
  remained running beyond the earlier reset interval.

- **Tests 20–21 — display gate:** read-only register observations identified
  the splash framebuffer and masked display trigger. The simple-framebuffer
  configuration then produced a working kernel console on the physical
  panel.

- **Tests 23–29 — USB rebind investigation:** the notes document the
  DWC3 rebind freeze, isolate it to the PHY exit link-reset behavior, and
  record successful repeated re-enumeration after the reset pulse fix.

- **Tests 30–32 — follow-up validation:** the notes record PMU table
  behavior, timer-frequency observations, and ABL booting with the
  `/soc_compatible` description arrangement.

These are historical test records. They demonstrate that earlier Husky
kernels and image sets reached meaningful physical-device milestones.
They do not, by themselves, prove that the current repository `main`
revision or its current imported kernel snapshot reproduces those results.

### 3. AVB status must be reported at separate evidence levels

The AVB work is no longer merely a historical requirement:

- [x] Descriptor declares the `boot` and `init_boot` footer requirements.
- [x] Current source contains the AVB footer-generation call path.
- [x] Current source supplies the configured partition sizes, rollback
  index, security patch and OS-version properties to `avbtool`.
- [x] Historical bring-up notes record ABL rejecting images without the
  required footers and proceeding after footer generation.

Still outstanding:

- [ ] Rebuild the current Husky image set from recorded source revisions.
- [ ] Inspect the generated `boot.img` and `init_boot.img` footer metadata.
- [ ] Verify actual image sizes and partition-size padding.
- [ ] Verify the generated footer properties, algorithm, key identity and
  rollback metadata.
- [ ] Compare the generated images with the expected vbmeta descriptors
  and the device's actual chained-partition configuration.
- [ ] Preserve hashes and inspection output as tracked evidence.

A source call to `avbtool` is not proof that a particular output image has
a valid footer. Historical ABL acceptance is not proof that a newly built
image set has matching current vbmeta metadata.

### 4. Revised validation sequence

Proceed in this order:

1. **Revision provenance**
   - Record the exact parent repository commit.
   - Record the imported Omamobile and kernel source revisions.
   - Identify the exact kernel revision/configuration used by the historical
     physical tests.
   - Resolve any differences between historical test branches and current
     `main`.

2. **Reproducible kernel/DTB build**
   - Build from a clean, uniquely named output directory.
   - Record compiler/toolchain versions and build inputs.
   - Preserve the kernel image, generated DTB, build configuration and hashes.
   - Inspect the generated DTB's compatible strings and
     `/soc_compatible` entries.

3. **Overlay and DTBO artifact inspection**
   - Compile the configured Husky overlay.
   - Inspect its board ID and board revision in the compiled DTBO.
   - Inspect the packaged `dtbo.img` entry metadata and payload.
   - Record hashes and tool versions.

4. **Boot-image and AVB inspection**
   - Inspect all five configured boot-image outputs.
   - Confirm the DTB and initramfs are in the intended partition image.
   - Inspect boot-image header versions and page sizes.
   - Inspect `boot` and `init_boot` AVB footers and compare their metadata
     with the actual vbmeta chain.
   - Compare release and device-package artifacts.

5. **Device validation**
   - Treat bootloader acceptance, successful kernel boot, USB/userspace,
     watchdog takeover, display initialization and other hardware
     initialization as separate gates.
   - Obtain explicit approval before any flash or reboot.
   - Preserve device-side logs and exact image hashes for each test.

### 5. Updated status interpretation

The earlier source-discovery and source-control-flow stages are complete.
The AVB footer-generation implementation is also present in current source.
Historical physical-device evidence exists for bootloader acceptance,
USB/userspace, watchdog takeover, display console and DWC3 rebind behavior.

The following remain open and must not be marked complete from source
inspection or historical test notes alone:

- Reproducible build from current recorded revisions.
- Current generated DTB and overlay inspection.
- Current packaged DTBO and boot-image inspection.
- Current AVB footer and vbmeta-chain consistency.
- Reproduction of the historical physical-device results from the
  identified current revisions.



<!-- HUSKY-PHYSICAL-EVIDENCE-20261130 -->
## Evidence scope and device-tree interpretation

Use [the physical evidence catalog](../hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md) alongside upstream [Omamobile device status](https://github.com/derekross/omamobile/blob/main/docs/DEVICES.md). Keep these states separate: DT node exists; DTB/DTBO compiles; overlay applies; driver probes; a physical operation is observed; subsystem survives reset/suspend/recovery. Compiled GNSS overlays do not prove receiver operation; modem source/overlay stages did not bring the modem online; AoC SMMU generation mismatches have caused resets. Record unit, kernel, overlay, source revision, IRQ, clock, reset, IOMMU and memory-region provenance for each extracted relationship.

## Omarchy reference baseline and complete build-toolchain reuse

The Omarchy Mobile Husky implementation is the reference implementation
for this DTB/DTBO work. The user has confirmed that the Omarchy DTBO has
already worked on the physical device. Treat that result as established
historical device evidence and the known-good comparison baseline.

### 1. Known-working Omarchy DTBO

- [x] Record the Omarchy Husky DTBO as the known-working device baseline.
- [x] Preserve the established configuration:
  - DTB: `exynos/google/zuma-husky.dtb`
  - Overlay: `husky-m1-overlay.dts`
  - Board ID: `0x40206`
  - Board revision: `0x10000`
- [ ] Identify the exact Omarchy source commit used for the successful
  device result.
- [ ] Record the original build invocation and source inputs.
- [ ] Record the known-good `dtbo.img` SHA-256 and available device-test
  evidence.
- [ ] Compare the current repository's DTBO metadata and payload against
  the Omarchy baseline.

Do not alter board ID, board revision, overlay contents, entry ordering
or packaging behavior without a specific source-backed reason.

### 2. Import the complete Omarchy toolchain

Use the actual Omarchy Mobile provisioning implementation as the
source of truth. Import and follow:

- `tools/fetch-toolchain`
- `tools/toolchain.lock`
- The associated container and build definitions.
- Every dependency manifest and setup step referenced by those files.

Do not create a partial substitute toolchain or silently use floating
versions or unrelated host-installed tools.

The expected pinned environment includes:

- Android Clang `clang-r596125` (Clang 22.0.2).
- LLVM source revision
  `de03d430485c884861198b25459851f429cbdbad`.
- `mkbootimg`.
- `mkdtboimg`.
- `avbtool`.
- The complete Python dependency environment.
- All declared system build packages.
- Required source checkouts and submodules.
- The pinned Ubuntu 24.04 build container, including its immutable
  image digest where provided by Omarchy.

These are not an exhaustive substitute for reading the lockfile:
every dependency declared by the actual provisioning implementation
must be accounted for.

### 3. Provisioning and dependency verification

- [ ] Inspect the actual Omarchy fetch script and lockfile.
- [ ] Record their repository commit and SHA-256 hashes.
- [ ] Extract every declared tool version, URL, checksum and dependency.
- [ ] Reuse the original provisioning scripts and pinned revisions.
- [ ] Verify the provisioned environment at
  `/home/builder/.cache/omamobile/toolchain`.
- [ ] Verify the actual compiler, linker, DTC, image utilities and
  Python dependencies used by the build.
- [ ] Record the container image digest and dependency revisions.
- [ ] Ensure the Husky build runner invokes the provisioned Omarchy
  tools rather than unrelated PATH entries.

### 4. Reproducible build integration

- [ ] Record the Omarchy source revision and imported kernel revision.
- [ ] Record the exact toolchain lockfile and fetch-script hashes.
- [ ] Record all dependencies and submodule revisions.
- [ ] Build in a clean, uniquely named output directory.
- [ ] Preserve the complete build command and relevant environment.
- [ ] Generate the Husky DTB using the pinned environment.
- [ ] Compile the intended overlay using the pinned environment.
- [ ] Package the DTBO using the original configured board identifiers.
- [ ] Record generated artifact hashes and tool versions.

### 5. Known-good artifact comparison

Compare the newly generated artifacts against the known-working
Omarchy implementation:

- Base DTB identity and compatible strings.
- Overlay source and compiled overlay payload.
- DTBO board ID and board revision.
- DTBO entry ordering and metadata.
- DTBO image header and packaging format.
- Generated artifact SHA-256 values.

Do not replace a known-working Omarchy implementation with a
different implementation merely because the latter compiles.

### 6. Evidence and status discipline

The successful historical Omarchy physical-device DTBO is the
reference baseline.

Keep these separate:

1. Historical physical-device success.
2. Toolchain and dependency import.
3. Reproducible current-source build.
4. Generated DTB and DTBO inspection.
5. Artifact comparison with Omarchy.
6. Boot-image and AVB validation.
7. Bootloader acceptance.
8. Physical boot and hardware initialization.

Only mark a stage complete when its own evidence exists.

This plan addition authorizes documentation and build-environment
preparation only. It does not authorize flashing, partition writes
or device rebooting.
