
# UFS and pinctrl proof of concept

This is the first designated end-to-end driver-facing subsystem proof of concept.

Investigate the Husky/Zuma UFS device-tree node, driver, pinctrl states, clocks,
resets, regulators, interrupts, DMA and storage dependencies.

PR #316 is a designated source-level validation target for the UFS sleep
pinctrl change.

Validation stages:

1. Source and device-tree correctness.
2. Actual DTB selection and compilation.
3. Driver probe and initialization.
4. Default and sleep pinctrl transitions.
5. Clock and reset sequencing.
6. Link startup, shutdown and recovery.
7. Suspend, resume and link-down resume.
8. Storage operations and error injection.

Record which physical PHY and electrical properties are not modelled. A
successful software model test must not be reported as physical UFS equivalence.
