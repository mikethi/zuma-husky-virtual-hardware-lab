# Device-Tree Parsing and Dependency Pipeline

## Required outputs

Each run should create a timestamped report bundle:

```text
device-tree-nodes.jsonl
device-tree-properties.jsonl
phandle-edges.jsonl
resources.csv
driver-matches.csv
kbuild-graph.json
kconfig-closure.txt
runtime-modules.csv
virtual-device-map.csv
unresolved.csv
REPORT.md
manifest.sha256
```

Raw inputs remain unchanged.

## Stage A: provenance

1. Resolve the exact source directory.
2. Record canonical WSL path and Windows path.
3. Identify DTS, DTB, headers, generated files, overlays, and extracted text separately.
4. Record repository, branch, commit, and extraction method.
5. Hash every input.
6. Record tool and parser versions.

The previously reported `/root/readboot/tidl_expanded_regions` path was not found. Resolve its actual D: location rather than guessing.

## Stage B: structured parsing

Use `libfdt` for DTB input or a maintained DTS parser for source input. Use `dtc` for validation and decompilation where appropriate.

Handle nested nodes, labels, phandles, multiline properties, typed cells, strings, includes, and overlays.

Important properties include:

- `compatible`, `status`
- `reg`, `ranges`
- `interrupts`, `interrupt-parent`
- `#address-cells`, `#size-cells`
- `clocks`, `resets`
- `power-domains`, `iommus`, `dmas`
- `memory-region`, `mboxes`
- `pinctrl-*` and GPIO properties

A grep or line-oriented parser may assist discovery but is not authoritative for structured DT interpretation.

## Stage C: resource graph

Resolve provider/consumer relationships for IRQ controllers, clocks, resets, regulators, power domains, GPIO, pinctrl, DMA, IOMMU, reserved memory, CMA, mailboxes, and remote processors.

Report unresolved phandles, missing or disabled providers, invalid cell counts, resource overlaps, and dependency cycles. Do not silently discard unresolved references.

## Stage D: driver matching

For every enabled node:

1. Extract its compatible list.
2. Search driver `of_device_id` tables.
3. Identify bus registration and probe function.
4. Identify resource and service dependencies.
5. Determine built-in versus modular implementation.
6. Record exact, fallback, ambiguous, or unmatched status.

A compatible-table match is not proof of binding or probe success.

## Stage E: Kbuild and Kconfig

Trace:

```text
driver source
  -> Makefile/Kbuild object
  -> composite object or target
  -> CONFIG symbol
  -> depends/select/imply/default constraints
```

Resolve recursive dependencies and architecture constraints.

Classify symbols as required, transitive, optional, test-only, provider dependency, runtime-observed, unresolved, or manual-review.

Generate a proposed configuration fragment. Do not call it final until merged against the verified target defconfig and the resulting `.config` inspected.

## Stage F: virtual device mapping

Classify each device as:

- Static topology description
- Stateful behavioral model
- Firmware/service model
- Passthrough interface
- Unsupported / not yet modeled

Record the reason and fidelity level.

## Stage G: validation

1. Parser unit tests
2. Phandle resolution tests
3. Resource graph consistency
4. Driver matching tests
5. Kbuild mapping tests
6. Kconfig closure tests
7. DTB validation
8. Kernel and module build checks
9. Virtual-device tests
10. Comparison with independent device evidence

## Configuration provenance

Record base defconfig and hash, source commit, architecture, toolchain, requested symbols and reasons, dependency closure, rejected symbols, `olddefconfig` result, and final `.config` hash.
