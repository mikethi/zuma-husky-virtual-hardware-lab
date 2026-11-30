# Hardware Fidelity Model

## Purpose

Every simulated hardware component must have a documented fidelity level.
The classification describes evidence, not project ambition.

## Level 1 — Executable hardware implementation

Actual RTL or a hardware implementation demonstrated to reproduce the
target hardware's relevant behaviour.

Evidence should include:
- Identified source and revision.
- Hardware mapping.
- Interface compatibility.
- Test vectors.
- Known implementation differences.
- Comparison against target specifications or measurements.

Actual RTL from a different chip is not automatically Level 1 for the target.

## Level 2 — Behaviourally faithful model

A detailed implementation reproducing documented and experimentally
validated hardware interfaces, state transitions and operational
characteristics.

Evidence should include:
- Register-level tests.
- State-machine tests.
- Timing tests.
- Interrupt and DMA tests.
- Error-path tests.
- Physical comparison where possible.

## Level 3 — Partial model

An implementation supporting a limited subset of target hardware behaviour.

The unsupported operations and conditions must be explicitly listed.

## Level 4 — Interface stub

A placeholder used for development, isolation or basic integration testing.

A stub cannot establish complete driver compatibility, hardware operation
or physical equivalence.

## Per-component record

Each component must record:

- Current level.
- Intended target level.
- Evidence supporting current level.
- Missing evidence.
- Unsupported behaviour.
- Known differences.
- Confidence.
- Validation owner.
- Next promotion criteria.

## Project-wide reporting

The platform must report the fidelity of each subsystem participating in
every test. A test result must never be described as more faithful than its
least-capable critical dependency.


<!-- HUSKY-PHYSICAL-EVIDENCE-20261130 -->
## Physical provenance and fidelity scope

Apply fidelity levels per operation and dependency, not as one label for an entire subsystem. [The evidence catalog](hardware/HUSKY-PHYSICAL-EVIDENCE-CATALOG.md) records unit variants, observed operations and non-results.

A result on a Samsung UFS 3.1 unit does not automatically validate Kioxia UFS 4.0. AoC/audio operation on a test branch does not prove published-kernel support. PCIe PHY initialization without L0 or an endpoint is not a working modem. A compiled GNSS overlay is not a powered receiver. A sysfs read is not a functioning sensor service.

For every fidelity claim, record exact operation, physical unit, kernel/commit, firmware/overlay, date, conditions, evidence class and unsupported behavior. Earlgrey RTL fidelity applies to Earlgrey itself; it does not transfer to Zuma or Titan M2 by analogy.
