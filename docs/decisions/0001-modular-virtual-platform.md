# ADR 0001: Modular Virtual Hardware Platform

- Status: Proposed
- Date: 2026-11-28

## Context

The target is a complete virtual implementation of the Pixel 8 Pro
Husky / Tensor G3 Zuma platform.

The system includes multiple hardware subsystems with different execution
requirements and different available implementation sources.

## Decision

Use a modular platform with:
- One primary QEMU application-processor machine initially.
- Independently managed hardware simulators.
- Actual RTL where applicable.
- A common hardware contract and interconnect.
- Additional QEMU instances only where a subsystem requires an independent
  processor or machine-level execution environment.

Bezel is a proposed platform manager pending identification and evaluation
of the exact project.

## Consequences

This avoids requiring one QEMU process per peripheral while preserving
independent subsystem development and testing.

The interconnect, timing and snapshot protocols must be designed explicitly.
