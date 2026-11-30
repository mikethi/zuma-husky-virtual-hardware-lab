# Validation and Evidence Framework

## Evidence categories

### E0 — Source inspection
Code, DTS, configuration and documentation have been inspected.

### E1 — Static validation
Schemas, configuration consistency, register definitions and source-level
checks have passed.

### E2 — Component simulation
An individual model passes its defined functional and state-machine tests.

### E3 — Integrated virtual execution
The actual target kernel, drivers or firmware interact with the connected
virtual hardware.

### E4 — Physical comparison
Virtual behaviour is compared against observations from the physical
Pixel 8 Pro.

### E5 — Bounded equivalence claim
A specific set of hardware behaviours is demonstrated to match within
defined operating conditions and tolerances.

These categories are not interchangeable. E3 does not imply E4 or E5.

## Required test record

Each test must capture:

- Test identifier.
- Date and environment.
- Kernel and firmware versions.
- Device-tree hash.
- Simulator source revisions.
- Hardware configuration.
- Fidelity level of each participating subsystem.
- Inputs and initial state.
- Expected result.
- Actual result.
- Logs and traces.
- Timing observations.
- Deviations.
- Pass/fail status.
- Evidence category.

## Initial UFS / pinctrl test suite

1. Device probe.
2. UFS controller initialization.
3. Link startup.
4. Default pinctrl selection.
5. Sleep pinctrl selection.
6. Suspend.
7. Resume.
8. Resume with link down.
9. Clock and reset sequencing.
10. Storage read/write.
11. Delayed responses.
12. Link startup failure.
13. Interrupt handling.
14. Error recovery.
15. Repeated suspend/resume cycles.

## Security test suite

- Reset and lifecycle state.
- OTP provisioning scenarios.
- Command and response behaviour.
- Key-management operations.
- Cryptographic operations.
- Invalid command handling.
- Access restrictions.
- Interrupt and alert behaviour.
- Persistence and snapshot behaviour.

Security tests must not use real user secrets or production credentials.

## Physical validation

Physical-device testing requires separate authorization and a defined
procedure. Virtual validation must not trigger flashing, rebooting or other
physical-device operations.
