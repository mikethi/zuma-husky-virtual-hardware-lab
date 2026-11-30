
# Hardware inventory and dependency evidence

This directory contains the authoritative hardware inventory and dependency
analysis for Husky and Zuma.

For each component, record its device-tree representation, driver, firmware,
register and memory map, clocks, resets, regulators, interrupts, DMA/IOMMU
dependencies, power states and evidence sources.

Distinguish lexical candidates, source-level relationships, configuration-aware
build dependencies and runtime-validated dependencies. Do not call a lexical
scan a complete dependency closure.
