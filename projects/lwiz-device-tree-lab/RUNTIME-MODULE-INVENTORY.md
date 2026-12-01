# Runtime Module Inventory and Interpretation

## Reported input

Previously identified directory:

```text
D:\husky_native_runtime\lib\modules\6.1-husky\
```

Expected WSL path:

```text
/mnt/d/husky_native_runtime/lib/modules/6.1-husky/
```

The filenames and observations below are historical user-provided evidence, not a freshly verified module manifest.

## Required metadata

Collect for each module:

- Exact path and SHA-256
- File format and architecture
- `modinfo` output
- `vermagic`
- Dependencies and aliases
- Exported and undefined symbols
- Signing information
- `modules.dep` and `modules.alias` records
- Corresponding source and Kbuild target

A module file does not prove it was loaded, bound, or initialized.

## Interpretation boundaries

| Module/family | Possible indication | Does not prove |
|---|---|---|
| `softdog.ko` | Software watchdog support | SoC hardware watchdog operation |
| `cp_thermal_zone.ko` | Thermal-zone component | Complete TMU/ACPM policy |
| `tipc.ko` | TIPC support | Trusty IPC operation |
| `st33spi.ko` | ST33 SPI TPM driver | Google GSC ioctl or Weaver |
| `gxp.ko` | GXP driver support | Keymaster, Secretkeeper, or GSC |
| `gzvm.ko` | GZVM component | Complete Zuma virtualization |
| `lwis.ko` | LWIS framework | Every LWIS endpoint operational |
| `mailbox-wc.ko` | Whitechapel mailbox driver | AoC firmware loading |
| `acpm_mbox_test.ko` | ACPM mailbox test consumer | ACPM provider availability |
| `aoc_alsa_dev.ko` | AoC audio client | AoC firmware loaded |
| `aoc_channel_dev.ko` | AoC channel client | AoC core availability |
| `aoc_char_dev.ko` | AoC character client | AoC core availability |
| `aoc_control_dev.ko` | AoC control client | Firmware readiness |
| `aoc_unit_test_dev.ko` | AoC test client | Production readiness |
| `aoc_uwb_platform_drv.ko` | AoC/UWB platform client | UWB radio operation |
| `aoc_uwb_service_dev.ko` | AoC/UWB service client | Service initialization |
| `bcmdhd4398.ko` | Broadcom Wi-Fi driver family | Radio initialization |
| Mali modules | GPU driver components | GPU firmware and hardware readiness |

## Vermagic reconciliation

Two vermagic strings were previously observed:

```text
6.1.145-android14-11-gfa1d6308d1fe-ab14691759
6.1.145-android14-11-g164ae0b804dd-ab14810637
```

Recheck them against actual files. Do not assume the groups are interchangeable. Establish their kernel build, KMI, configuration, symbol-version, and signing relationships.

## AoC and ACPM providers

AoC client modules do not prove that the provider is modular or available. Investigate whether provider code is built-in, separately modular, supplied elsewhere, firmware-dependent, or absent from the collected runtime tree.

Distinguish mailbox controllers from consumers and test modules.

## GSA, GSC, and TPM

Keep GSA/GSC ioctl, GSC/Titan M2 services, SPI TPM transport, Trusty/TIPC, and recovery-only security services distinct.

A source symbol or module filename does not establish the userspace request path or service identity.

## Required per-module status fields

- `FILE_PRESENT`
- `METADATA_VERIFIED`
- `VERMAGIC_MATCHED`
- `DEPENDENCIES_RESOLVED`
- `SYMBOLS_RESOLVED`
- `LOAD_OBSERVED`
- `DRIVER_BOUND`
- `DEVICE_INITIALIZED`

Unknown fields must remain unknown.
