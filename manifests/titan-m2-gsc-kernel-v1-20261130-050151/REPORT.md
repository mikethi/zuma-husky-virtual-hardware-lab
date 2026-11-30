# Titan M2 / GSC kernel interface audit

- Generated: titan-m2-gsc-kernel-v1-20261130-050151
- Mode: read-only source inspection
- Reference ioctl: `GSC_IOC_GSA_NOS_CALL`
- Reference device: `/dev/gsc0`

## Scan scope

### linux-omamobile-submodule

- Path: `/home/builder/zuma-husky-virtual-hardware-lab/resources/linux-omamobile`
- Exists: **YES**
- Git root: `/home/builder/zuma-husky-virtual-hardware-lab/resources/linux-omamobile`
- HEAD: `9450a2f14af3178b0ff65ff5e1117bf9696dea58`
- Branch: `omamobile`
- Status: `CLEAN`

### linux-omamobile-import

- Path: `/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/linux-omamobile`
- Exists: **YES**
- Git root: `/home/builder/zuma-husky-virtual-hardware-lab`
- HEAD: `c5270ec13ac64a93f57e819f5212cd1ce776f40f`
- Branch: `main`
- Status: `M ../../../../README.md
 M ../../../../cli/scripts/audit-imported-device-trees.sh
 m ../../../omamobile
?? ../../../../ROADMAP.md
?? ../../../../cli/scripts/append-v7-husky-dtb-findings-to-docs.sh
?? ../../../../cli/scripts/audit-earlgrey-existing-capabilities-v1.sh
?? ../../../../cli/scripts/audit-earlgrey-existing-capabilities-v2.sh
?? ../../../../cli/scripts/audit-husky-dtb-execution-path-v8.sh
?? ../../../../cli/scripts/audit-imported-device-trees.sh.pre-csv-fix-20261130-021703
?? ../../../../cli/scripts/audit-titan-m2-gsc-kernel-path-v1.sh
?? ../../../../cli/scripts/audit-v7-keep-classifications.sh
?? ../../../../cli/scripts/audit-v7-keep-path-distribution.sh
?? ../../../../cli/scripts/correct-v7-documentation-scope.sh
?? ../../../../cli/scripts/create-titan-m2-provenance-plan.sh
?? ../../../../cli/scripts/diagnose-github-history-v1.sh
?? ../../../../cli/scripts/fix-and-rerun-device-tree-audit.sh
?? ../../../../cli/scripts/inspect-earlgrey-edn-functional-rtl.sh
?? ../../../../cli/scripts/inspect-husky-candidates-v5.sh
?? ../../../../cli/scripts/inspect-husky-dtb-build-rules-v7.sh
?? ../../../../cli/scripts/inspect-include-investigation.sh
?? ../../../../cli/scripts/inspect-submodule-conversion.sh
?? ../../../../cli/scripts/investigate-device-tree-includes.sh
?? ../../../../cli/scripts/isolate-husky-dependencies-v4.sh
?? ../../../../cli/scripts/publish-husky-lab-to-github.sh
?? ../../../../cli/scripts/publish-local-lab-to-github-v1.sh
?? ../../../../cli/scripts/record-weaver-titan-m2-milestones-v1.sh
?? ../../../../cli/scripts/repair-v7-documentation-scope-v2.sh
?? ../../../../cli/scripts/resolve-device-tree-includes-v2.sh
?? ../../../../cli/scripts/review-earlgrey-capability-v2.sh
?? ../../../../cli/scripts/run-v7-doc-scope-dry-run.sh
?? ../../../../cli/scripts/trace-earlgrey-edn-integration-v3.sh
?? ../../../../cli/scripts/trace-husky-dtb-dependencies-v6.sh
?? ../../../../cli/scripts/update-project-roadmap-and-docs.sh
?? ../../../../cli/scripts/verify-device-tree-includes-v3.sh
?? ../../../../cli/scripts/verify-v7-documentation-repair.sh
?? ../../../../docs/
?? ../../../../manifests/
?? ../../../../project/
?? ../../manifests/device-tree-audit-20261130-021704/
?? ../../manifests/earlgrey-capability-v1-20261130-041434/
?? ../../manifests/earlgrey-capability-v2-20261130-041717/
?? ../../manifests/earlgrey-capability-v2-20261130-041845/
?? ../../manifests/husky-dependency-v4-20261130-025010/
?? ../../manifests/husky-dependency-v4-20261130-025059/
?? ../../manifests/husky-dtb-build-rules-v7-20261130-025501/
?? ../../manifests/husky-dtb-dependencies-v6-20261130-025403/
?? ../../manifests/include-investigation-20261130-023128/
?? ../../manifests/include-investigation-20261130-023209/
?? ../../manifests/include-resolution-v2-20261130-023447/
?? ../../manifests/include-resolution-v2-20261130-023831/
?? ../../manifests/include-resolution-v3-20261130-024832/`

### omamobile-submodule

- Path: `/home/builder/zuma-husky-virtual-hardware-lab/resources/omamobile`
- Exists: **YES**
- Git root: `/home/builder/zuma-husky-virtual-hardware-lab/resources/omamobile`
- HEAD: `df29cf4fa587993f760448e08ed6eb44a16f30d0`
- Branch: `main`
- Status: `M device/husky/AOC-PLAN.md
 M device/husky/GNSS-PLAN.md
 M device/husky/MODEM-PLAN.md
 M device/husky/SENSORS-PLAN.md
 M device/husky/SUSPEND-PLAN.md
 M device/husky/UFS-PLAN.md`

### omamobile-import

- Path: `/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/omamobile`
- Exists: **YES**
- Git root: `/home/builder/zuma-husky-virtual-hardware-lab`
- HEAD: `04f582e0a9b774d244916fcb397a47245cfe8609`
- Branch: `integration/local-and-github-20261130-051355`
- Status: `M  ../../../../.gitignore
A  ../../../../CONTRIBUTING.md
A  ../../../../cli/scripts/resume-local-github-merge-v2.sh
A  ../../../../docs/ARCHITECTURE.md
A  ../../../../docs/FIDELITY-MODEL.md
A  ../../../../docs/HARDWARE-INVENTORY.md
A  ../../../../docs/ROADMAP.md
A  ../../../../docs/VALIDATION.md
A  ../../../../docs/decisions/0001-modular-virtual-platform.md
A  ../../../../docs/decisions/0002-hardware-fidelity.md
A  ../../../../docs/specifications/BEZEL-INVESTIGATION.md
A  ../../../../docs/specifications/TITAN-OPENTITAN-INVESTIGATION.md
A  ../../../../docs/specifications/UFS-PINCTRL-POC.md
A  ../../../../project/STATUS.md
 m ../../../omamobile
?? ../../../../cli/scripts/finish-local-github-merge-v3.sh`

## Scan statistics

- Text files inspected: 196352
- Files with matching lines: 82
- Matching records: 420
- Binary files skipped: 200
- Files over size limit skipped: 112
- Read errors: 0

## Match counts

- `GSC_DEVICE`: 128
- `GSC_DRIVER`: 288
- `GSC_IOCTL_HANDLER`: 4

## High-value candidate files

- `resources/linux-omamobile/Documentation/devicetree/bindings/iommu/samsung,sysmmu.yaml`
- `resources/linux-omamobile/Documentation/devicetree/bindings/media/samsung,exynos5250-gsc.yaml`
- `resources/linux-omamobile/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml`
- `resources/linux-omamobile/arch/arm/boot/dts/samsung/exynos5250.dtsi`
- `resources/linux-omamobile/arch/arm/boot/dts/samsung/exynos5420.dtsi`
- `resources/linux-omamobile/arch/arm64/boot/dts/exynos/exynos5433-tm2-common.dtsi`
- `resources/linux-omamobile/drivers/clk/mediatek/clk-mt8196-mfg.c`
- `resources/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_6_0_sh_mask.h`
- `resources/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_7_2_sh_mask.h`
- `resources/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_8_0_sh_mask.h`
- `resources/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_8_1_sh_mask.h`
- `resources/linux-omamobile/drivers/gpu/drm/exynos/exynos_drm_drv.c`
- `resources/linux-omamobile/drivers/gpu/drm/exynos/exynos_drm_drv.h`
- `resources/linux-omamobile/drivers/gpu/drm/exynos/exynos_drm_gsc.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/intel_engine_cs.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/intel_engine_pm.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/intel_engine_types.h`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/intel_gsc.h`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/intel_gt_irq.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/intel_reset.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/uc/intel_guc_ads.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/gt/uc/intel_huc.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/i915_pci.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/intel_uncore.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp_gsccs.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp_pm.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp_session.c`
- `resources/linux-omamobile/drivers/gpu/drm/i915/selftests/i915_selftest.c`
- `resources/linux-omamobile/drivers/hwmon/gsc-hwmon.c`
- `resources/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-core.c`
- `resources/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-core.h`
- `resources/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c`
- `resources/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-regs.c`
- `resources/linux-omamobile/drivers/mfd/gateworks-gsc.c`
- `resources/linux-omamobile/drivers/misc/mei/gsc-me.c`
- `resources/linux-omamobile/drivers/net/ethernet/renesas/rswitch.h`
- `resources/linux-omamobile/drivers/parisc/gsc.c`
- `resources/linux-omamobile/include/dt-bindings/clock/mediatek,mt8196-clock.h`
- `resources/linux-omamobile/include/linux/mfd/gsc.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/Documentation/devicetree/bindings/iommu/samsung,sysmmu.yaml`
- `resources/opentitan-google-husky/imports/linux-omamobile/Documentation/devicetree/bindings/media/samsung,exynos5250-gsc.yaml`
- `resources/opentitan-google-husky/imports/linux-omamobile/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml`
- `resources/opentitan-google-husky/imports/linux-omamobile/arch/arm/boot/dts/samsung/exynos5250.dtsi`
- `resources/opentitan-google-husky/imports/linux-omamobile/arch/arm/boot/dts/samsung/exynos5420.dtsi`
- `resources/opentitan-google-husky/imports/linux-omamobile/arch/arm64/boot/dts/exynos/exynos5433-tm2-common.dtsi`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/clk/mediatek/clk-mt8196-mfg.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_6_0_sh_mask.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_7_2_sh_mask.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_8_0_sh_mask.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_8_1_sh_mask.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/exynos/exynos_drm_drv.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/exynos/exynos_drm_drv.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/exynos/exynos_drm_gsc.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/intel_engine_cs.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/intel_engine_pm.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/intel_engine_types.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/intel_gsc.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/intel_gt_irq.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/intel_reset.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/uc/intel_guc_ads.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/gt/uc/intel_huc.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/i915_pci.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/intel_uncore.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp_gsccs.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp_pm.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/pxp/intel_pxp_session.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/gpu/drm/i915/selftests/i915_selftest.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/hwmon/gsc-hwmon.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-core.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-core.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/media/platform/samsung/exynos-gsc/gsc-regs.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/mfd/gateworks-gsc.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/misc/mei/gsc-me.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/net/ethernet/renesas/rswitch.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/drivers/parisc/gsc.c`
- `resources/opentitan-google-husky/imports/linux-omamobile/include/dt-bindings/clock/mediatek,mt8196-clock.h`
- `resources/opentitan-google-husky/imports/linux-omamobile/include/linux/mfd/gsc.h`

## Initial interpretation

No exact NOS-call symbol was found in the scanned roots. This does not prove the driver is absent: the implementation may be in another repository, use a different symbol name, or reside in a separately imported kernel tree. Do not infer implementation from the Rust caller alone.

## Required trace points

- [ ] UAPI definition of `GSC_IOC_GSA_NOS_CALL` and its numeric ioctl encoding.
- [ ] Kernel ioctl handler and the file_operations or equivalent registration.
- [ ] Registration and lifetime of `/dev/gsc0` (miscdevice, cdev, or other mechanism).
- [ ] Request descriptor layout, field widths, alignment, and compat-ioctl behavior.
- [ ] User/kernel buffer ownership and copy_from_user/copy_to_user semantics.
- [ ] GSC or Trusty transport call path, locking, timeout, and error propagation.
- [ ] Kernel response length validation and applet status propagation.
- [ ] Device-tree, Kconfig, and Makefile integration for the driver.
- [ ] Whether the local Husky/Zuma kernel tree contains this implementation or only the client UAPI.

## Limitations

This is lexical source discovery. It does not prove compilation, linkage, runtime device registration, ioctl success, Titan M2 firmware behavior, or physical hardware equivalence. The scan is limited to the four repository roots listed above and skips binary files and files larger than 2 MiB.

## Safety

No source files were changed. No build, test, device access, flash, reboot, wipe, commit, or push was performed.
