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
