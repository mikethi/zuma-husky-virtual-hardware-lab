# Contributing

## Project principles

- Preserve hardware fidelity.
- Prefer actual RTL when appropriate.
- Document all approximations.
- Keep hardware contracts explicit.
- Provide reproducible tests.
- Record evidence and known deviations.
- Do not claim equivalence without validation.

## Repository safety

- Do not modify external Omamobile repositories as part of this project
  without explicit authorization.
- Do not flash or reboot physical devices without explicit authorization.
- Do not commit proprietary firmware, private keys, credentials or
  production security material.
- Do not add large generated build artifacts to source control.

## Changes

Every hardware model should include:
- Component identity.
- Hardware contract.
- Implementation fidelity.
- Tests.
- Known limitations.
- Evidence references.

Architectural changes should include an Architecture Decision Record under
`docs/decisions/`.

## Commit messages

Use concise, descriptive commit subjects. Include relevant test results
and explain behavioural changes.
