# Device-tree include resolution V2

- Input records: **16014**
- Originally resolved: **8163**
- Originally unresolved: **7851**

## Classification totals

| Classification | Count |
|---|---:|
| `ORIGINAL_AUDIT_RESOLVED` | 8163 |
| `RESOLVED_EXACT_SAME_REPOSITORY` | 7851 |

## Resolution rules

1. Preserve the original audit's resolved status.
2. Test source-relative paths in the same repository.
3. Test repository-relative and common kernel include paths.
4. Report cross-repository matches separately.
5. Report basename-only matches as unverified.
6. Report references absent from all imported trees separately.

## Important limitations

This is a static path investigation, not a device-tree compiler run.
The actual build may use additional -i include paths, generated files,
preprocessor definitions, symlinks, or build-specific rules.
A candidate path is not proof of successful compilation.

## Output files

- `include-resolution-v2.csv`
- `summary.json`
