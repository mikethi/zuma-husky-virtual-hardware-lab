#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
SCRIPT="$PROJECT/cli/scripts/append-v7-husky-dtb-findings-to-docs.sh"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$PROJECT/cli/log/doc-append-backup-v7-$STAMP"
MARKER="HUSKY_DTB_DTBO_BUILD_AUDIT_V7_2026-11-30"

if [[ ! -d "$PROJECT/.git" ]]; then
    echo "ERROR: Project Git root not found: $PROJECT"
    exit 1
fi

mkdir -p "$PROJECT/cli/scripts" "$PROJECT/cli/log" "$BACKUP"

echo "HUSKY DTB/DTBO V7 DOCUMENTATION APPEND"
echo "Date: 2026-11-30"
echo "Project: $PROJECT"
echo "Backup: $BACKUP"
echo "Mode: APPEND-ONLY; existing document content is preserved"
echo

APPENDED=0
SKIPPED=0
FAILED=0

while IFS= read -r -d '' DOC; do
    REL="${DOC#"$PROJECT"/}"

    if grep -Fq "$MARKER" "$DOC"; then
        echo "SKIP (already appended): $REL"
        SKIPPED=$((SKIPPED + 1))
        continue
    fi

    DEST="$BACKUP/$REL"
    mkdir -p "$(dirname "$DEST")"

    if ! cp -a "$DOC" "$DEST"; then
        echo "ERROR: Could not back up: $REL"
        FAILED=$((FAILED + 1))
        continue
    fi

    if cat >> "$DOC" <<'DOC_APPEND'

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

DOC_APPEND
    then
        echo "APPENDED: $REL"
        APPENDED=$((APPENDED + 1))
    else
        echo "ERROR: Append failed: $REL"
        cp -a "$DEST" "$DOC"
        FAILED=$((FAILED + 1))
    fi

done < <(
    find "$PROJECT" \
        \( -name .git \
           -o -path "$PROJECT/cli/log" \
           -o -path "$PROJECT/resources/opentitan-google-husky/manifests" \
        \) -prune -o \
        -type f \
        \( -iname 'readme*.md' -o -iname '*plan*.md' \) \
        -print0
)

echo
echo "=== DOCUMENTATION APPEND SUMMARY ==="
echo "Appended: $APPENDED"
echo "Already present: $SKIPPED"
echo "Errors: $FAILED"
echo "Backups: $BACKUP"

if (( APPENDED == 0 && SKIPPED == 0 )); then
    echo "WARNING: No eligible Markdown README or plan documents were found."
    exit 1
fi

if (( FAILED > 0 )); then
    echo "WARNING: One or more documents could not be updated."
    exit 1
fi

echo
echo "Documentation append completed."
echo "No source code, build configuration, or imported binary artifacts were changed."
