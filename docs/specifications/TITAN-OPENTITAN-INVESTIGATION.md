# Titan M2 / OpenTitan Investigation

Status: Planned.

## Objective

Determine which parts of the Pixel 8 Pro Titan M2 security subsystem can
be represented using OpenTitan RTL and which require additional models
or compatibility logic.

## Investigation areas

- Titan M2 identity and hardware revision.
- Kernel-facing interfaces.
- Firmware interfaces.
- Register maps.
- Interrupts.
- Reset and power behaviour.
- Lifecycle states.
- OTP layout and semantics.
- Key management.
- Cryptographic services.
- Secure boot interactions.
- Provisioning behaviour.
- Trusty and TEE dependencies.

## OpenTitan assessment

Inspect:
- RTL source and target configuration.
- Verilator simulation targets.
- Bus interfaces.
- OTP and lifecycle implementation.
- Key manager and cryptographic blocks.
- Reset and alert behaviour.
- Firmware and host interfaces.

## Required outcome

Produce a compatibility matrix distinguishing:
- Directly reusable implementation.
- Reusable with configuration.
- Reusable behind translation logic.
- Requires additional RTL or behavioural model.
- Unsupported or undocumented.

Do not claim Titan M2 equivalence merely because an OpenTitan simulation
runs successfully.
