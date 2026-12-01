# LWIZ Device-Tree and Virtual Hardware Lab

**Parent repository:** [zuma-husky-virtual-hardware-lab](https://github.com/mikethi/zuma-husky-virtual-hardware-lab)

**Target:** Google Pixel 8 Pro (`husky`), Tensor G3 (`zuma` / GS301).

**Status:** Planning and evidence consolidation. This documentation does not claim a completed virtual platform, validated kernel configuration, or successful physical boot.

## Purpose

Create a reproducible, evidence-backed pipeline connecting:

1. Device-tree nodes, properties, and phandles.
2. Hardware resources and provider/consumer relationships.
3. Linux driver matching and probe dependencies.
4. Kbuild objects and Kconfig dependency closure.
5. Runtime module metadata and source reconciliation.
6. Virtual hardware models and validation tests.

## Scope

**State and services:** watchdog, thermal, Trusty, TIPC, Keymaster, Secretkeeper, GSA/GSC, boot and firmware state.

**Controls:** clocks, PLLs, regulators, DVFS, reset, GPIO, pinctrl.

**Resources:** reserved memory, DMA, IOMMU, interrupts, mailboxes, power domains, remote processors.

**Outputs:** parsed DT inventory, resource graph, driver matches, Kbuild/Kconfig graph, runtime module report, proposed configuration, virtual-device mapping, and test/evidence reports.

## Known input locations

Previously identified runtime module directory:

```text
D:\husky_native_runtime\lib\modules\6.1-husky\
```

Expected WSL path:

```text
/mnt/d/husky_native_runtime/lib/modules/6.1-husky/
```

Previously reported LWIZ inventory path:

```text
/root/readboot/tidl_expanded_regions
```

That path was not found in WSL during a prior attempt. The actual D: location remains unresolved. Do not guess or silently substitute a path.

## Documentation

- [Architecture and evidence model](ARCHITECTURE.md)
- [Device-tree pipeline](DEVICE-TREE-PIPELINE.md)
- [Runtime module inventory](RUNTIME-MODULE-INVENTORY.md)
- [Build and implementation plan](BUILD-AND-IMPLEMENTATION-PLAN.md)
- [Integration checklist](INTEGRATION-CHECKLIST.md)
- [Evidence register](EVIDENCE-REGISTER.md)

## Evidence rules

- A module file does not prove the module was loaded.
- A loaded module does not prove successful driver binding or probe.
- An enabled DT node does not prove initialization.
- A compatible string does not prove a driver was built.
- A Kconfig candidate does not prove it is present in the effective `.config`.
- A successful build or flash does not prove physical boot.
- GSA, AoC, GSC/Titan M2, Trusty IPC, TIPC, and SPI TPM paths remain distinct unless a source-backed call path establishes a relationship.

## Safety boundary

The initial workstream is source and artifact analysis. No device flashing, bootloader changes, partition writes, module loading, firmware replacement, or reboot is included.

## Current blockers

1. Resolve the exact D: path for the LWIZ inventory.
2. Hash and identify all source inputs.
3. Implement structured DTS/DTB parsing.
4. Resolve resource and driver dependencies.
5. Reconcile runtime modules against source and build metadata.
6. Implement and test virtual hardware models.
7. Record independently verifiable evidence for each claim.
