# Zuma-Husky Virtual Hardware Lab

A source-provenance-preserving engineering workspace for investigating and
developing a high-fidelity virtual hardware environment for Google Pixel 8 Pro
(Husky), Tensor G3 (Zuma / GS301), and associated hardware and firmware.

## Repository structure

The four source projects are independent Git submodules:

- `resources/omarchy`
- `resources/omamobile`
- `resources/linux-omamobile`
- `resources/opentitan-earlgrey`

The Google Husky integration target is maintained separately:

- `resources/opentitan-google-husky`

That integration target retains imported source snapshots and the associated
provenance, audit manifests, documentation, and future implementation areas.

## Important distinction

The Earlgrey OpenTitan repository is a historical OpenTitan reference. Its
presence does not establish equivalence with Google's Titan M2 implementation.

Software simulation, emulation, formal verification, source analysis, and
physical-device validation are distinct evidence categories. Results must
identify which category supports each claim.

## Working conventions

- Keep the four source repositories independent.
- Preserve imported snapshots until deliberate consolidation.
- Record provenance and hashes for imported material.
- Keep generated logs under `cli/log`.
- Do not treat an unlocked bootloader or successful image flash as proof of
  successful hardware initialization or complete device operation.
