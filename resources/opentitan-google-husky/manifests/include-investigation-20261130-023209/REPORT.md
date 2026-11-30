# Device-tree include investigation

- Input: `/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/manifests/device-tree-audit-20261130-021704/include-references.json`
- Imported files indexed: **100995**
- Include candidates extracted: **21702**

## Classification results

| Classification | Count |
|---|---:|
| `AMBIGUOUS_BASENAME_MATCH` | 5030 |
| `NOT_FOUND_IN_IMPORTED_TREES` | 5716 |
| `POSSIBLE_BASENAME_MATCH` | 10956 |

## Interpretation and limitations

- Exact imported-path matches are located in the imported trees.
- Relative-path matches are candidate resolutions from the source directory.
- Basename matches are not proof of actual include resolution.
- Ambiguous matches require manual review.
- External and generated classifications are heuristic classifications.
- Not-found means no matching file was found in the three imported trees.
- This report does not prove that an include is missing from the full kernel build environment.
- No source files were modified.

## Files

- `include-investigation.csv` — per-reference results
- `summary.json` — machine-readable totals
