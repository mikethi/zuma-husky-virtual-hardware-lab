# ADR 0002: Explicit Hardware Fidelity and Evidence

- Status: Proposed
- Date: 2026-11-28

## Context

A virtual machine can boot and still differ substantially from the physical
device.

A device tree describes hardware but does not implement it.

## Decision

Every component receives an explicit fidelity classification and evidence
record.

The project distinguishes source inspection, static validation, component
simulation, integrated virtual execution, physical comparison and bounded
equivalence claims.

## Consequences

The project can progress incrementally without misrepresenting partial
models as physically equivalent hardware.
