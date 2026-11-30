
# System architecture

The virtual Husky/Zuma platform is one coordinated machine, not a collection
of unrelated peripheral demonstrations.

The architecture must define:

- Main processor execution and memory.
- MMIO address ownership and register semantics.
- Shared memory, DMA and IOMMU behaviour.
- Interrupt routing and delivery.
- Clock, reset and power dependencies.
- Simulator lifecycle and synchronization.
- Fault propagation and recovery.
- Snapshot and evidence interfaces.

QEMU is the initial main application-processor execution environment candidate.
Independent simulators may implement subsystems where their execution and
interfaces are justified. A separate QEMU instance is not required for every
peripheral.

The common hardware fabric and its contracts must remain independent of any
one orchestration framework until that framework has been evaluated.
