# Zuma / Husky Hardware Inventory

This is the master component inventory. Entries are investigation targets,
not claims that a component has already been implemented or fully identified.

| Domain | Component | Target | Evidence required | Status |
|---|---|---|---|---|
| Compute | Application processor | Tensor G3 / Zuma | CPU topology, registers, execution | Unknown |
| Compute | Cache hierarchy | GS301 | Topology, coherency, timing | Unknown |
| Memory | DRAM | LPDDR5X | Controller, geometry, timing | Unknown |
| Fabric | Interconnect | Zuma | Topology, routing, QoS | Unknown |
| Interrupt | Interrupt controller | Zuma | Register map, routing, triggers | Unknown |
| DMA | DMA engines | Zuma | Channels, descriptors, IOMMU | Unknown |
| Security | Security processor | Titan M2 | Interfaces, firmware, lifecycle | Unknown |
| Security | Trusted execution | Trusty / TEE | ABI, memory, security states | Unknown |
| Storage | UFS host | Zuma UFS | Registers, driver, state machine | Unknown |
| Storage | UFS PHY | Zuma | Link, lanes, gears, power | Unknown |
| Storage | Flash media | UFS device | Geometry, persistence, errors | Unknown |
| Graphics | GPU | Mali-G715 | Driver ABI, MMU, execution | Unknown |
| Connectivity | Wi-Fi / Bluetooth | BCM4389 | Firmware, bus, DMA, IRQ | Unknown |
| Display | Display subsystem | Pixel 8 Pro | Controller, timing, panel | Unknown |
| Camera | Camera / ISP | Pixel 8 Pro | Sensors, ISP, pipelines | Unknown |
| Audio | Audio subsystem | Pixel 8 Pro | DSP, codecs, routing | Unknown |
| Power | PMIC | Device-specific | Rails, sequencing, faults | Unknown |
| Power | Clock trees | Zuma | Sources, gates, rates | Unknown |
| Power | Reset controllers | Zuma | Domains, sequencing | Unknown |
| Thermal | Thermal sensors | Pixel 8 Pro | Sensor properties, policy | Unknown |
| Safety | Watchdog | Zuma | Timing, reset effects | Unknown |
| Sensors | Motion and environmental | Pixel 8 Pro | Bus, calibration, events | Unknown |
| USB | USB-C | Pixel 8 Pro | Controller, PD, roles | Unknown |
| Radio | Cellular modem | Device-specific | Firmware and interfaces | Unknown |
| Radio | GNSS | Device-specific | Firmware and interfaces | Unknown |
| Radio | NFC | Pixel 8 Pro | Controller and protocol | Unknown |
| Physical | Fingerprint | Pixel 8 Pro | Sensor and secure interface | Unknown |
| Physical | Battery / charging | Pixel 8 Pro | Charge and power behaviour | Unknown |
| Physical | Haptics / controls | Pixel 8 Pro | Driver and electrical interface | Unknown |

## Component investigation template

For each component, record:

- Exact name and hardware revision.
- Physical location and parent subsystem.
- Device-tree node and compatible strings.
- Register map and address range.
- Kernel driver and source path.
- Firmware dependencies.
- Interrupts and DMA.
- Clock, reset and power dependencies.
- State machine.
- Timing constraints.
- Error and recovery behaviour.
- Available RTL.
- Available specifications.
- Available physical measurements.
- Proposed simulator.
- Fidelity classification.
- Validation tests.
- Known deviations.
- Evidence references.

## Status vocabulary

- `Unknown`: not yet investigated.
- `Inventoried`: identity and dependencies identified.
- `Specified`: sufficient interface information collected.
- `Modeling`: implementation underway.
- `Implemented`: executable model exists.
- `Validated`: model passes defined tests.
- `Physically compared`: compared against actual hardware.
- `Equivalent within scope`: evidence supports a clearly bounded equivalence claim.


<!-- HUSKY-PHYSICAL-EVIDENCE-20261130 -->
## Existing physical evidence status

Consult [the Husky physical evidence catalog](hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md) and the upstream [Omamobile device matrix](https://github.com/derekross/omamobile/blob/main/docs/DEVICES.md). Existing bounded physical observations include display, GPU, touch, keys, Bluetooth A2DP, haptics, torch, UFS and AoC speaker playback. Partial areas include Wi-Fi, USB recovery, charging modes, NFC and suspend. Modem remains offline/on hold; GNSS and AoC/USF sensors are not functionally demonstrated; camera and fingerprint lack working evidence in the cited matrix.

Do not classify all subsystems as simply unknown when bounded observations exist. Conversely, do not mark a complete subsystem validated merely because one operation worked. Record exact unit, kernel, firmware, date, operation and limitations.
