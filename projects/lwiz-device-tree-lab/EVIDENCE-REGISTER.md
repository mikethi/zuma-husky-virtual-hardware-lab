# Evidence Register

Entries summarize previously supplied project observations. They are not a substitute for rechecking original source files.

## E-001: LWIZ expanded-region inventory

- Reported path: `/root/readboot/tidl_expanded_regions`
- Reported timestamp: 2026-08-05 06:51:52 EDT
- Reported domains: watchdog, thermal, Trusty, TIPC, Keymaster, Secretkeeper, GSA/GSC, boot state, clocks, PLL, regulators, DVFS, reset, GPIO, reserved memory, DMA, IOMMU.
- Status: `SOURCE_OBSERVED` as a user-provided inventory description.
- Limitation: path was not found in WSL during a prior pipeline attempt. Actual D: location remains `UNKNOWN`.

## E-002: Husky runtime module filenames

- Reported path: `D:\husky_native_runtime\lib\modules\6.1-husky\`
- Expected WSL path: `/mnt/d/husky_native_runtime/lib/modules/6.1-husky/`
- Status: `SOURCE_OBSERVED` as a user-provided filename inventory.
- Limitation: hashes, metadata, vermagic, load state, binding, and initialization require independent verification.

## E-003: Previous parser attempt

- A previous pipeline attempt did not find its configured source root.
- A line-oriented parser and Kbuild mapping were identified as insufficient for authoritative DT interpretation.
- Status: `SOURCE_OBSERVED`.
- Required action: structured parsing and explicit unresolved-reference reporting.

## E-004: Omamobile module archive

Previously reported archive:

```text
modules-7.3.0-rc6-omamobile-push1-gc143303b9e9c.tar.zst
```

Previously reported SHA-256:

```text
6efc40bc6924d4e43b985da5e643460dd3e19d8b96644ad56740465602442816
```

Previously reported contents: 2334 archive entries, 1828 module files, Zstandard integrity test passed.

- Status: `ARTIFACT_VERIFIED` in the earlier build report.
- Limitation: this is not the stock Android runtime module inventory and is not physical boot evidence.

## E-005: GSA/GSC source observations

Previously supplied observations:

- `gsa_gsc.c` dispatches `GSC_IOC_GSA_NOS_CALL`.
- `gsc-spi.c` is a separate SPI TPM path.
- `CONFIG_GSA_GSC=m` appeared in Zuma defconfig sources.
- The ioctl uses `gsc_ioc_nos_call_req`.

- Status: `SOURCE_OBSERVED` based on supplied source-search output.
- Open questions: application identifier, argument length, parameters, buffer handling, reply length, call status, userspace caller, and target application.
- Limitation: this does not prove a given call is Weaver or that the driver is loaded.

## E-006: AoC and ACPM provider distinction

Previously supplied observations included AoC client modules, `acpm_mbox_test.ko`, and `mailbox-wc.ko`.

An earlier archive search did not find module files named:

```text
aoc_core.ko
gs_acpm.ko
gsa.ko
```

- Status: `SOURCE_OBSERVED` for the reported search result.
- Open question: provider code may be built-in, separately modular, supplied elsewhere, or absent from that archive.
- Limitation: absence of a module filename does not prove absence of the driver.

## E-007: Exact LWIZ source location

- Status: `UNKNOWN`.
- Required action: locate the original inventory on D: and record canonical path and hash.
- Rule: do not substitute a guessed directory.

## Evidence policy

Every future entry should include evidence ID, collection date, exact source or repository, commit or hash, collection method, relevant output or source lines, status, limitations, and unresolved questions.

Do not claim a complete module inventory, complete driver probe state, final kernel configuration, completed virtual machine, or physical boot without direct evidence.
