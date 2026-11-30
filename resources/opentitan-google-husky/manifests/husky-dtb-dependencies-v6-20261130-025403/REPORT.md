# Husky DTB Dependency Trace V6

**Mode:** read-only source-level include traversal.

## Selected inputs

- Base DTB source: `arch/arm64/boot/dts/exynos/google/zuma-husky.dts`
- Overlay source: `device/husky/husky-m1-overlay.dts`

The base DTB and overlay are traced independently. The overlay is not treated
as an include of the base DTB.

## Results

### BASE_DTB

- Root: `arch/arm64/boot/dts/exynos/google/zuma-husky.dts`
- Source files reached: 14
- Include edges: 16
- Resolved edges: 16
- Unresolved edges: 0
- Ambiguous edges: 0

### HUSKY_M1_OVERLAY

- Root: `device/husky/husky-m1-overlay.dts`
- Source files reached: 1
- Include edges: 0
- Resolved edges: 0
- Unresolved edges: 0
- Ambiguous edges: 0

## Build-selection evidence

No matching `zuma-husky` entry was found in the inspected DTS Makefiles.

## Interpretation and limitations

- This is a lexical include traversal, not a device-tree compilation.
- Conditional preprocessor branches are not evaluated.
- Generated headers, generated DTS fragments, compiler -I flags, and build-time symlinks may change effective resolution.
- The overlay is traced independently and is not merged into the base DTB closure.
- A resolved path proves file existence, not semantic correctness or hardware operation.

## Output files

- `husky-dtb-include-edges.csv`
- `husky-dtb-source-closure.csv`
- `build-selection-evidence.csv`
- `device-configuration-evidence.csv`
- `summary.json`
- `REPORT.md`
