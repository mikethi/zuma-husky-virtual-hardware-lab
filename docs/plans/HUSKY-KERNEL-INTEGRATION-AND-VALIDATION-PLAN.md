# Husky Kernel Integration and Validation Plan

## Objective

Establish a reproducible Linux kernel and module build for Pixel 8 Pro Husky,
then validate the resulting artifacts independently of physical boot.

## Candidate approaches

1. Build with an ad hoc host toolchain.
   - Advantage: quick experimentation.
   - Disadvantage: weak reproducibility and uncertain dependencies.

2. Use the repository's documented Omamobile build workflow and pinned
   toolchain configuration.
   - Advantage: follows project conventions and records build inputs.
   - Disadvantage: container ownership and module-staging behavior require
     attention.

## Selected approach

Use the repository's documented build scripts and toolchain configuration.
Keep build worktrees and output directories separate from imported source.
Record the exact revision, configuration, toolchain and archive hashes.

## Completed work

- [x] Identified the Husky device configuration and kernel configuration.
- [x] Identified the Omamobile build entry point.
- [x] Executed a Husky kernel/modules build.
- [x] Produced a compressed modules archive.
- [x] Verified the archive with the Zstandard integrity test.
- [x] Recorded the archive hash and module count.

Recorded build:

- Release: `7.3.0-rc6-omamobile-push1-gc143303b9e9c`
- Worktree: `wt-husky-build-20261128-072325`
- Output: `out-husky-build-20261128-072325`
- Archive: `modules-7.3.0-rc6-omamobile-push1-gc143303b9e9c.tar.zst`
- SHA-256: `6efc40bc6924d4e43b985da5e643460dd3e19d8b96644ad56740465602442816`
- Size: 17,285,200 bytes
- Archive entries: 2,334
- Module files: 1,828

This is build and archive-integrity evidence, not boot evidence.

## Important files and why they are included

| Path | Purpose |
|---|---|
| `resources/opentitan-google-husky/imports/omamobile/device/husky/device.conf` | Selects Husky build configuration |
| `resources/opentitan-google-husky/imports/omamobile/device/husky/kernel.config` | Device kernel configuration |
| `resources/opentitan-google-husky/imports/omamobile/kernel/configs/omamobile.config` | Shared kernel configuration |
| `resources/opentitan-google-husky/imports/omamobile/tools/toolchain.lock` | Toolchain provenance |
| `resources/opentitan-google-husky/imports/omamobile/bin/omamobile` | Build workflow |
| `out-husky-build-20261128-072325/` | Recorded build output, if retained |
| `modules-7.3.0-rc6-omamobile-push1-gc143303b9e9c.tar.zst` | Verified modules archive, if retained |

## Remaining work

- [ ] Reproduce the build from recorded source revisions.
- [ ] Record the final kernel image hash and configuration hash.
- [ ] Verify module dependency metadata and installation layout.
- [ ] Verify kernel and module compatibility.
- [ ] Inspect boot image headers and partition packaging.
- [ ] Validate AVB metadata.
- [ ] Validate bootloader acceptance.
- [ ] Validate physical boot and driver initialization.

## Acceptance criteria

A reproducible build must identify its source revisions, configuration,
toolchain and output hashes. A successful archive integrity test does not
establish kernel runtime compatibility or successful boot.
