# Build and Implementation Plan

## Ground rules

- Follow the parent repository's documented build workflow and pinned toolchain.
- Do not invent defconfigs, targets, toolchain versions, or source paths.
- Keep generated output outside tracked source directories.
- Do not commit build products or proprietary firmware.
- No flashing, bootloader changes, partition writes, module loading, or reboot is included.

## Phase 0: inputs and provenance

- [ ] Resolve exact D: path for the LWIZ inventory.
- [ ] Confirm runtime module directory.
- [ ] Identify source repositories and commits.
- [ ] Hash inputs and preserve originals.
- [ ] Record tool versions.

Exit condition: complete input manifest with traceable origins.

## Phase 1: structured parser

- [ ] Select maintained DTS/DTB parser.
- [ ] Parse nodes, properties, labels, and phandles.
- [ ] Preserve node paths and source locations.
- [ ] Handle includes and overlays.
- [ ] Add parser fixtures and regression tests.
- [ ] Validate against `dtc` or `libfdt`.

Exit condition: parser tests pass and unresolved constructs are reported.

## Phase 2: resource graph

- [ ] Resolve provider/consumer references and cell counts.
- [ ] Map interrupts, clocks, resets, regulators, power domains, GPIO, pinctrl, DMA, IOMMU, memory, and mailboxes.
- [ ] Detect missing providers, invalid references, and cycles.
- [ ] Export graph and report.

Exit condition: every parsed reference is resolved or explicitly reported unresolved.

## Phase 3: driver and build mapping

- [ ] Match compatible strings to driver tables.
- [ ] Identify probe functions and dependencies.
- [ ] Map source files to Kbuild targets.
- [ ] Resolve composite objects.
- [ ] Map targets to Kconfig symbols.
- [ ] Resolve recursive dependencies.
- [ ] Label ambiguous and manual-review cases.

Exit condition: every claimed relationship has source evidence.

## Phase 4: proposed configuration

- [ ] Identify exact target defconfig from checked-out source.
- [ ] Record base configuration hash.
- [ ] Generate proposed fragment.
- [ ] Merge in disposable output directory.
- [ ] Run `olddefconfig`.
- [ ] Compare requested and effective symbols.
- [ ] Record rejected and unavailable symbols.

Illustrative sequence only. Replace the placeholder with a verified defconfig:

```bash
export ARCH=arm64
export O="$HOME/out-lwiz-husky"
mkdir -p "$O"
make O="$O" VERIFIED_HUSKY_DEFCONFIG
scripts/kconfig/merge_config.sh -O "$O" "$O/.config" "$HOME/lwiz-husky-proposed.fragment"
make O="$O" olddefconfig
```

This is not a ready-to-run build recipe until source, defconfig, and fragment paths are verified.

Exit condition: reviewed `.config` and provenance archived.

## Phase 5: kernel and module build

- [ ] Use documented parent-repository build entry point.
- [ ] Use pinned toolchain.
- [ ] Build in disposable output directory.
- [ ] Capture complete logs and exit status.
- [ ] Verify kernel image and DTB.
- [ ] Verify module archive contents, hashes, and metadata.

Exit condition: artifacts pass independent checks.

## Phase 6: virtual platform

Implement in dependency order:

1. CPU, memory, interrupt topology
2. Interconnect and register interfaces
3. Clock, reset, regulator, and power domains
4. GPIO and pinctrl
5. Reserved memory, DMA, and IOMMU
6. Mailbox and firmware/service boundaries
7. Watchdog and thermal
8. Peripheral devices and subsystem clients

Document interface, state model, supported operations, timing assumptions, unsupported behavior, fidelity, and tests for each device.

## Phase 7: validation

- [ ] Parser and graph tests
- [ ] Kbuild and Kconfig consistency tests
- [ ] DTB validation
- [ ] Kernel/module artifact checks
- [ ] Virtual device unit and integration tests
- [ ] Compare against independent physical-device observations
- [ ] Update evidence register

A successful build is not physical boot evidence. Physical validation is a separate activity requiring explicit authorization and a separately reviewed safety plan.

## Suggested output layout

```text
$HOME/lwiz-builds/YYYYMMDD-HHMMSS/
    input-manifest/
    parser/
    graph/
    config/
    build/
    modules/
    tests/
    reports/
```

Do not place generated build output in the tracked documentation directory.
