# OpenTitan Google Husky Integration Workspace

This directory is an independent integration workspace for research and
development around the Google Pixel 8 Pro (Husky), Tensor G3 (Zuma / GS301),
and the surrounding boot, security, firmware, kernel, and hardware stack.

## Source preservation

The original repositories remain independently available under the parent
project's `resources/` directory. Their current working-tree contents were
copied into `imports/`; their `.git` metadata was not copied.

See `manifests/source-provenance.json` for repository URLs, branches, commit
IDs, working-tree status, and submodule status.

See `manifests/sha256-files.json` and `manifests/sha256-files.txt` for the
copied-file inventory and hashes.

## Imported references

- `imports/omarchy/` — Omarchy project sources.
- `imports/omamobile/` — Omamobile device and integration sources.
- `imports/linux-omamobile/` — Linux kernel and device-tree sources.
- `imports/opentitan-earlgrey/` — historical lowRISC OpenTitan Earlgrey reference.

## Important hardware distinction

The imported Earlgrey tree is an open-source OpenTitan reference implementation.
It is not the proprietary Google Titan M2 design, and it does not establish
Titan M2 RTL, microarchitecture, firmware equivalence, or silicon behavior.

Any Google-Husky-specific hardware model must be backed by identifiable
sources, documented assumptions, and explicit validation evidence.

## Workspace layout

- `hw/` — future hardware descriptions and integration boundaries.
- `sw/device/` — future device-side software models and interfaces.
- `dv/` — design verification.
- `formal/` — formal properties and verification work.
- `tests/` — integration and regression tests.
- `configs/` — independent configuration variants.
- `scripts/` — project-local automation.
- `docs/` — architecture and implementation plans.
- `manifests/` — provenance and integrity inventories.

## Evidence levels

Keep these categories separate in all documentation and test reports:

1. Source-level evidence.
2. Software model and functional simulation.
3. RTL simulation and verification.
4. Emulation or virtual-platform execution.
5. Hardware-in-the-loop testing.
6. Physical-device and silicon evidence.

A successful software simulation is not proof of physical hardware equivalence
or successful device boot. An unlocked bootloader or successful image flash is
not, by itself, proof of a successful boot.

## Initial state

This workspace is an imported-source and planning baseline. No hardware
implementation, build, flash, commit, push, or device operation is performed
by the creation script.
