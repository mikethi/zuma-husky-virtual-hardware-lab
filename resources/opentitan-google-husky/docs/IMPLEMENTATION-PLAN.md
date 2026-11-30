# Google Husky Integration Plan

## Phase 1: Source preservation and mapping

- Preserve all imported source snapshots.
- Inventory device-tree sources, overlays, bindings, drivers, firmware,
  hardware descriptions, build systems, and test infrastructure.
- Map source files to hardware blocks and interfaces.
- Record missing information and unresolved hardware identities.
- Classify components as reusable, adaptable, reference-only, or unknown.

## Phase 2: Hardware architecture

- Establish the Google-Husky hardware inventory.
- Define top-level components and interfaces.
- Identify security and lifecycle boundaries.
- Map candidate OpenTitan IP and infrastructure.

## Phase 3: Implementation

- Develop Google-Husky-specific top-level integration.
- Integrate reusable IP where technically appropriate.
- Develop hardware-specific interfaces and models.
- Add firmware and software-facing integration.

## Phase 4: Verification

- Establish independent build configurations.
- Add unit and subsystem tests.
- Add system-level verification.
- Evaluate emulation and hardware-in-the-loop options.
- Record physical-device validation separately.

A successful software build or simulation does not by itself establish
hardware equivalence or physical-device validation.
