# LWIZ Integration Checklist

## A. Inputs and provenance

- [ ] Locate exact D: path for `tidl_expanded_regions`.
- [ ] Confirm Windows and WSL paths.
- [ ] Confirm `/mnt/d/husky_native_runtime/lib/modules/6.1-husky/`.
- [ ] Inventory DTS, DTB, headers, overlays, extracted text, and modules separately.
- [ ] Record repositories, branches, commits, and extraction methods.
- [ ] Generate SHA-256 manifests.
- [ ] Preserve original inputs.

## B. Parser and resource graph

- [ ] Implement structured DTS/DTB parsing.
- [ ] Preserve node paths and source locations.
- [ ] Resolve phandles and provider cell counts.
- [ ] Decode `reg`, `ranges`, interrupts, clocks, resets, regulators, power domains, GPIO, pinctrl, DMA, IOMMU, reserved memory, and mailboxes.
- [ ] Report unresolved references and disabled providers.
- [ ] Detect invalid cell counts, overlaps, and cycles.
- [ ] Add regression tests.

## C. State and driver matching

- [ ] Separate software and hardware watchdog paths.
- [ ] Separate thermal sensors, zones, and policy providers.
- [ ] Keep Trusty and TIPC distinct.
- [ ] Keep Keymaster and Secretkeeper distinct.
- [ ] Keep GSA, AoC, GSC/Titan M2, and SPI TPM distinct.
- [ ] Match compatibles to driver tables.
- [ ] Identify probe functions and resource dependencies.
- [ ] Distinguish availability, binding, probe success, and initialization.

## D. Kbuild, Kconfig, and modules

- [ ] Map sources to Kbuild objects.
- [ ] Resolve composite object relationships.
- [ ] Map objects to Kconfig symbols.
- [ ] Calculate recursive dependency closure.
- [ ] Reconcile module filenames with source targets.
- [ ] Collect hashes, vermagic, aliases, dependencies, and symbols.
- [ ] Investigate the two observed vermagic groups.
- [ ] Establish whether AoC/ACPM providers are built-in, modular, external, or absent.
- [ ] Generate proposed config fragment.
- [ ] Merge and validate against verified target defconfig.
- [ ] Archive effective `.config` and provenance.

## E. Build and artifacts

- [ ] Follow documented parent build workflow.
- [ ] Use pinned toolchain.
- [ ] Keep output in disposable directories.
- [ ] Capture logs and exit status.
- [ ] Validate kernel image and DTB.
- [ ] Validate module paths, counts, hashes, and metadata.
- [ ] Do not commit generated binaries or proprietary firmware.

## F. Virtual platform

- [ ] Define CPU, memory, and interrupt topology.
- [ ] Define register and interconnect contracts.
- [ ] Model clock, reset, regulator, and power dependencies.
- [ ] Model GPIO and pinctrl.
- [ ] Model reserved memory, DMA, and IOMMU.
- [ ] Define mailbox and firmware/service contracts.
- [ ] Implement watchdog and thermal behavior.
- [ ] Map peripheral drivers and services.
- [ ] Assign fidelity levels and unsupported behavior.
- [ ] Add unit and integration tests.

## G. Validation and parent integration

- [ ] Verify parser, graph, Kbuild, and Kconfig tests.
- [ ] Verify DTB and build artifacts.
- [ ] Run virtual device tests.
- [ ] Compare against independent device evidence.
- [ ] Update evidence register.
- [ ] Link workstream from parent README.
- [ ] Keep parent dashboard status synchronized.
- [ ] Review changes before merging.

## Safety and claim discipline

- [ ] No device writes or flashing without explicit authorization.
- [ ] No boot-success claims from build or flash alone.
- [ ] No probe claims from DT presence or module filenames.
- [ ] No security-service equivalence claims without a traced call path.
- [ ] Keep unresolved questions visible.
