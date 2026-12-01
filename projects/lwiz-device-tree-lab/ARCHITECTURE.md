# Architecture and Evidence Model

## Objective

Build a provenance-preserving graph from device-tree descriptions through Linux driver implementation and into a virtual hardware model.

The graph must answer:

- Which hardware node is described?
- Which resources does it provide or consume?
- Which driver can match it?
- Which Kbuild target contains that driver?
- Which Kconfig symbols enable the code?
- Is a corresponding runtime module present?
- What virtual device represents it?
- What evidence supports each relationship?

## Domains

**State and services**
- Watchdog
- Thermal
- Trusty
- TIPC
- Keymaster
- Secretkeeper
- GSA/GSC
- Boot and firmware state

**Controls**
- Clocks and PLLs
- Regulators and DVFS
- Reset
- GPIO and pinctrl

**Resources**
- Reserved memory
- DMA and IOMMU
- Interrupts
- Mailboxes
- Power domains
- Remote processors

## Dependency flow

```text
DTS / DTB
  -> structured parser
  -> nodes, properties, phandles
  -> resource graph
  -> driver compatible matching
  -> probe and source dependencies
  -> Kbuild object graph
  -> Kconfig dependency closure
  -> proposed configuration
  -> runtime module reconciliation
  -> virtual hardware mapping
  -> tests and evidence comparison
```

## Graph entities

| Entity | Meaning |
|---|---|
| DT node | Node in DTS or DTB |
| DT property | Typed property and value |
| Phandle edge | Reference between nodes |
| Resource | IRQ, clock, reset, regulator, DMA, memory, etc. |
| Driver | Linux driver implementation |
| Kbuild target | Object or composite target |
| Kconfig symbol | Build-time configuration dependency |
| Runtime module | Module with verified metadata |
| Virtual device | Virtual implementation or interface |
| Evidence edge | Sourced claim connecting entities |

Every edge should retain source path, line or node path, source revision, and evidence status.

## Driver lifecycle states

Do not collapse these states into a single supported flag:

- `DT_DISABLED`
- `DT_ENABLED_UNMATCHED`
- `DRIVER_AVAILABLE`
- `DRIVER_BOUND`
- `PROBE_FAILED`
- `INITIALIZED`
- `RUNTIME_OBSERVED`
- `VIRTUAL_ONLY`
- `UNKNOWN`

A source match only establishes that a driver may support a node. Binding, probe success, and initialization require separate evidence.

## Security and service boundaries

Keep these paths distinct until source evidence proves a relationship:

- Trusty IPC
- TIPC
- Keymaster
- Secretkeeper
- GSA
- AoC
- GSC/Titan M2
- SPI TPM
- Recovery-only services

The presence of `GSC_IOC_GSA_NOS_CALL` does not prove a particular request is Weaver. That requires tracing the request ABI, application identifier, arguments, kernel dispatch, userspace caller, and target application.

## Virtualization fidelity

| Level | Meaning |
|---|---|
| L0 | Inventory only |
| L1 | Interface or register stub |
| L2 | Functional behavior model |
| L3 | Timing-aware model |
| L4 | Validated against physical observations |

A matching interface alone does not establish hardware equivalence.

## Evidence vocabulary

Use consistent labels:

`SOURCE_OBSERVED`, `DOCUMENTED_REFERENCE`, `PROPOSED_ARCHITECTURE`, `IMPLEMENTED`, `BUILD_VERIFIED`, `ARTIFACT_VERIFIED`, `SIMULATION_VERIFIED`, `FORMALLY_VERIFIED`, `DEVICE_OBSERVED`, `PHYSICAL_BOOT_VERIFIED`, `UNKNOWN`.

Unknown is a valid result. Never silently convert it into a positive claim.
