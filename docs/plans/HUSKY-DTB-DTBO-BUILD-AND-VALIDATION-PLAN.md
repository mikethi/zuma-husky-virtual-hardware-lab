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

