# System Architecture

## 1. Architectural objective

The platform is a coordinated virtual hardware system, not simply one QEMU
instance with a collection of unrelated device stubs.

The architecture must support:
- One primary application-processor machine.
- Independently executing hardware models.
- Actual RTL simulation where available.
- Hardware-facing compatibility layers.
- Shared timing and state coordination.
- Reproducible integrated testing.

## 2. Proposed logical topology

```text
                  BEZEL / PLATFORM MANAGER
              configuration, lifecycle, evidence
                              |
                    SIMULATION CONTROL
                              |
                    ZUMA HARDWARE FABRIC
       MMIO | IRQ | DMA | clocks | reset | power | timing
                              |
                    MAIN QEMU MACHINE
                 GS301 / ZUMA / HUSKY
                              |
       +----------------------+----------------------+
       |                      |                      |
   TITAN M2                 UFS                  PERIPHERALS
 OpenTitan RTL          host / PHY              pinctrl / GPIO
 Verilator              storage                clocks / resets
       |                      |                      |
       +----------------------+----------------------+
                              |
                   ADDITIONAL HARDWARE DOMAINS
                  GPU | radio | multimedia | sensors
                              |
                    VALIDATION / EVIDENCE
```

This is a logical diagram. It does not prescribe one process per box.

## 3. Process and machine boundaries

A hardware subsystem may be:
- A QEMU device model.
- A separate simulator process.
- A Verilator executable.
- A separate QEMU machine.
- A model hosted by a shared peripheral process.

A separate QEMU instance is justified when the component has an independent
processor, firmware execution environment, address space or machine-level
requirements.

A peripheral does not automatically need its own QEMU.

## 4. Hardware fabric contract

Every connected model must declare:

| Contract | Required description |
|---|---|
| Identity | Hardware block and revision |
| MMIO | Address range, register width and access semantics |
| Interrupts | Lines, polarity, trigger and delivery |
| DMA | Addressing, permissions and memory interaction |
| Clock | Parent, rate, gating and transition rules |
| Reset | Reset source, ordering and effects |
| Power | Power domains and state transitions |
| Timing | Latency, timeouts and synchronization |
| Persistence | State retained across resets or snapshots |
| Faults | Error conditions and propagation |
| Save/restore | Snapshot consistency requirements |

## 5. Timing and synchronization

The integrated platform must define how time advances across QEMU and
external simulators.

The design must investigate:
- Deterministic virtual time.
- Synchronous versus asynchronous device execution.
- Interrupt delivery ordering.
- Cross-process event queues.
- DMA completion ordering.
- Clock-domain crossings.
- Snapshot and restore consistency.

Uncoordinated wall-clock timing must not be treated as hardware timing
equivalence.

## 6. Security boundaries

Titan M2 must be represented by an explicit compatibility boundary.

OpenTitan RTL can provide executable hardware logic where the target
semantics match. A translation layer may be required for differences in
register maps, lifecycle behaviour, OTP, firmware protocols and security
properties.

The platform must not claim Titan M2 equivalence merely because OpenTitan
boots or accepts commands.

## 7. Architecture decisions still open

- Exact Bezel project and integration model.
- QEMU custom machine versus external machine/device architecture.
- QEMU device-process boundaries.
- OpenTitan integration transport.
- Shared memory and DMA model.
- Virtual time coordinator.
- Snapshot protocol.
- Firmware execution boundaries.
