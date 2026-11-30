# Zuma Peripheral and Subsystem Integration Plan

## Objective

Investigate and progressively model Husky/Zuma peripherals and subsystem
interfaces using source-backed evidence and physical observations where
available.

## Candidate approaches

1. Implement every subsystem at once.
   - Rejected: creates too many interacting assumptions.

2. Prioritize interfaces with source evidence, build relevance and measurable
   validation paths.
   - Selected: enables incremental implementation and testable milestones.

## Selected approach

Track each subsystem independently. Begin with interface discovery and
provenance, then define register/state models, then tests, then integration.

## Known investigation targets

| Subsystem | Current evidence or starting point |
|---|---|
| UFS | UFS/pinctrl proof-of-concept investigation |
| GPU | Mali-G715; device node `1f000000.mali` |
| Wireless | BCM4389 / bcmdhd |
| Graphics proxy | HuskyFE, glproxy and vkproxy |
| Power and thermal | Kernel and device configuration investigations |
| Sensors | Device-tree and driver investigations |
| GNSS and modem | Future source and interface investigation |
| Display | Future device-tree and driver investigation |

These are investigation targets, not claims of completed virtual models.

## Completed work

- [x] Identified the major subsystem investigation targets.
- [x] Established the requirement to separate source evidence from
  implementation and physical validation.

## Remaining work

- [ ] Validate the UFS/pinctrl proof of concept.
- [ ] Identify the exact UFS controller and platform integration path.
- [ ] Inventory Mali-G715 source and driver interfaces.
- [ ] Investigate BCM4389/bcmdhd integration.
- [ ] Trace HuskyFE and graphics proxy interfaces.
- [ ] Identify power, thermal and clock dependencies.
- [ ] Inventory sensor and GNSS interfaces.
- [ ] Establish subsystem-specific test fixtures.
- [ ] Compare model behavior with physical-device observations.

## Acceptance criteria

Each subsystem must have an identified source revision, interface description,
known limitations, implementation status and repeatable test procedure.
