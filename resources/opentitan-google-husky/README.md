# OpenTitan Google Husky

Independent integration workspace for the Google Husky / Zuma /
Tensor G3 hardware investigation.

## Preserved source imports

The imports directory contains separate source snapshots:

- omarchy
- omamobile
- linux-omamobile
- opentitan-earlgrey

The original repositories remain independently available in the
parent project's resources directory.

Source provenance is recorded in:

- manifests/SOURCES.txt
- manifests/SOURCE-MANIFEST.tsv
- manifests/IMPORT-RECORD.txt

## Integration directories

- hw/top_google_husky/ - Google-Husky top-level integration
- hw/ip/ - candidate IP integration
- hw/google_husky/ - Google-Husky-specific hardware descriptions
- sw/device/ - firmware and software-facing integration
- dv/ - design verification
- formal/ - formal verification
- tests/ - component and system tests
- configs/ - independent build and test configurations
- scripts/ - project tooling
- docs/ - architecture and implementation documentation

## Fidelity requirements

Distinguish reference hardware, software models, RTL simulation,
emulation, hardware-in-the-loop, and physical silicon validation.

OpenTitan Earlgrey is a reference platform. It is not evidence of
equivalence to Google's proprietary Titan M2.

Unknown hardware properties must remain explicitly marked as unknown
until supported by source evidence or physical validation.

## Import policy

Imported source snapshots are preserved as evidence and test resources.
Integration changes belong in this project. Do not silently replace
the imported source files.
