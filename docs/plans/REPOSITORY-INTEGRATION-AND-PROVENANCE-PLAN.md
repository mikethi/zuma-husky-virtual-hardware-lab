# Repository Integration and Source Provenance Plan

## Objective

Maintain a source-provenance-preserving laboratory while integrating the
local Zuma-Husky project, upstream source repositories and laboratory-owned
architecture, models, tests and documentation.

## Candidate approaches

1. Copy source trees into one combined repository.
   - Advantage: simple initial browsing.
   - Disadvantage: loses independent repository history and complicates updates.

2. Use independent Git submodules and a separate integration layer.
   - Advantage: preserves source identity, revisions and independent histories.
   - Disadvantage: requires explicit submodule revision management.

## Selected approach

Use independent Git submodules for the four principal source projects and
keep the Google Husky integration target separate. Keep laboratory-owned
integration work in the laboratory repository unless a source change is
explicitly authorized.

This approach was chosen to preserve provenance and avoid silently changing
upstream source projects.

## Completed work

- [x] Established the laboratory repository.
- [x] Retained the four principal source projects as independent submodules.
- [x] Maintained the separate `resources/opentitan-google-husky` integration
  target.
- [x] Created a history-preserving local/GitHub integration commit.
- [x] Added the Weaver endpoint architecture documentation to the project.

The local/GitHub integration branch and the subsequent pull-request lifecycle
must be tracked separately. A merge commit is not proof that a pull request
has been opened or merged.

## Important files and why they are included

| Path | Purpose |
|---|---|
| `.gitmodules` | Records submodule URLs and paths |
| `resources/omarchy` | Omarchy source project |
| `resources/omamobile` | Omamobile source project |
| `resources/linux-omamobile` | Linux kernel source project |
| `resources/opentitan-earlgrey` | OpenTitan Earlgrey reference |
| `resources/opentitan-google-husky` | Husky integration target |
| `docs/architecture/` | Laboratory-owned architecture |
| `manifests/` | Provenance and audit records |
| `cli/scripts/` | Repeatable laboratory operations |
| `cli/log/` | Execution logs |

## Future work

- [ ] Record the exact source commit for every imported revision.
- [ ] Automate submodule URL and gitlink consistency checks.
- [ ] Document safe source-update and snapshot-refresh procedures.
- [ ] Verify that generated artifacts are not accidentally committed.
- [ ] Document the final GitHub pull-request URL and merge commit for the
  local/GitHub integration branch.

## Acceptance criteria

Every imported source revision must have an identifiable repository, commit,
and origin. Laboratory-owned changes must be distinguishable from imported
source. No source update may silently discard local work.
