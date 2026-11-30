# Verification and Evidence Management Plan

## Objective

Make every engineering claim traceable to the source, build, artifact,
simulation, formal verification or physical observation that supports it.

## Candidate approaches

1. Use a single PASS/FAIL status for all work.
   - Rejected: obscures the difference between source inspection and runtime
     verification.

2. Use staged evidence categories and explicit acceptance criteria.
   - Selected: prevents source-level findings from being overstated as
     successful builds or physical behavior.

## Selected approach

Use distinct evidence levels:

- `SOURCE_OBSERVED`
- `DOCUMENTED_REFERENCE`
- `PROPOSED_ARCHITECTURE`
- `IMPLEMENTED`
- `BUILD_VERIFIED`
- `ARTIFACT_VERIFIED`
- `SIMULATION_VERIFIED`
- `FORMALLY_VERIFIED`
- `DEVICE_OBSERVED`
- `PHYSICAL_BOOT_VERIFIED`
- `UNKNOWN`

A status applies only to the exact component, revision, configuration and
test described in its evidence record.

## Completed work

- [x] Established source-provenance and hash-recording conventions.
- [x] Established audit manifest and log locations.
- [x] Established the distinction between source, build, artifact, simulation
  and physical-device evidence.
- [x] Recorded initial DTB/DTBO, kernel build and Weaver provenance findings.

## Important files and why they are included

| Path | Purpose |
|---|---|
| `manifests/` | Structured investigation records |
| `cli/log/` | Persistent execution logs |
| `cli/scripts/` | Repeatable audit and engineering procedures |
| `docs/plans/` | Intended routes and acceptance criteria |
| `docs/architecture/` | Proposed and established architecture |
| `resources/` | Imported source and integration references |

## Remaining work

- [ ] Standardize manifest schemas.
- [ ] Record source revisions in every relevant report.
- [ ] Automate report hashes and artifact inventories.
- [ ] Add repeatable build verification.
- [ ] Add artifact inspection tests.
- [ ] Add subsystem simulation regression tests.
- [ ] Add formal verification where appropriate.
- [ ] Define safe physical-device test procedures.
- [ ] Link every README completion checkbox to supporting evidence.

## Acceptance criteria

A completed item must have a report, source reference, artifact or test record
appropriate to the claim. A checkbox must never imply a stronger evidence
category than the supporting record establishes.
