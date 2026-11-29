# UFS / Pinctrl Proof of Concept

Status: Planned.

## Objective

Exercise the actual Zuma UFS and pinctrl driver paths using the target
kernel and device tree in an interconnected virtual hardware environment.

PR #316 is the initial driver-level validation target.

## Required models

- UFS host controller.
- UFS PHY and link state.
- UFS storage device.
- Zuma pinctrl.
- Relevant GPIO and pin configuration.
- Clocks.
- Reset dependencies.
- Interrupt delivery.
- DMA and memory interactions.

## Required operations

- Controller probe.
- Link startup.
- Default pin state.
- Sleep pin state.
- Suspend.
- Resume.
- Link-down resume.
- Storage I/O.
- Error handling and recovery.

## Required fault injection

- Delayed link startup.
- Link startup failure.
- Interrupted command.
- Controller reset.
- Clock unavailable.
- Incorrect pin state.
- Repeated suspend/resume.

## Acceptance criteria

The actual target driver paths must execute.

Tests must demonstrate the expected pinctrl and UFS state transitions,
including failure cases.

All model limitations and unimplemented hardware behaviour must be
documented.

A passing virtual test does not replace physical-device validation.
