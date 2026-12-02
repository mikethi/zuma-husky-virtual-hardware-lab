# Ordered Project Tasks

Tasks are numbered in README section and checklist order as a dependency-oriented sequence.

Green marks the earliest task in each section; yellow/orange marks intermediate tasks; red marks the latest task.
Completed task text is bold.

## Repository foundation and provenance

1. 🟩 ✅ **Establish the laboratory repository and source-project structure.**
2. 🟩 ✅ **Preserve the four principal source projects as independent submodules.**
3. 🟢 ✅ **Maintain the separate Google Husky integration target.**
4. 🟡 ✅ **Preserve imported snapshots and source provenance.**
5. 🟡 ✅ **Create a history-preserving local/GitHub integration commit.**
6. 🟡 ✅ **Add the Weaver endpoint architecture document to the project.**
7. 🟠 ⬜ Complete the local/GitHub integration pull-request lifecycle.
8. 🔴 ⬜ Automate source revision and submodule consistency checks.
9. 🔴 ⬜ Document repeatable source-update procedures.

## Husky DTB/DTBO and boot-image pipeline

10. 🟩 ✅ **Identify the Husky kernel DTB build target.**
11. 🟩 ✅ **Identify the Omamobile Husky device configuration.**
12. 🟢 ✅ **Identify the Husky M1 overlay and board identifiers.**
13. 🟢 ✅ **Trace the source-declared DTB and DTBO build/package implementation.**
14. 🟢 ✅ **Complete the V8 source-level execution-path audit.**
15. 🟡 ⬜ Rebuild and verify the DTB from recorded inputs.
16. 🟡 ⬜ Compile and inspect the intended overlays.
17. 🟠 ⬜ Verify packaged DTBO board identifiers and revisions.
18. 🟠 ⬜ Verify boot-image assembly and DTB/DTBO inclusion.
19. 🟠 ⬜ Verify AVB footer and vbmeta-chain consistency.
20. 🔴 ⬜ Verify bootloader acceptance.
21. 🔴 ⬜ Verify physical boot and hardware initialization.

## Kernel and Linux integration

22. 🟩 ✅ **Identify the Husky device and kernel configuration.**
23. 🟩 ✅ **Identify the Omamobile kernel build workflow.**
24. 🟢 ✅ **Produce the Husky kernel/modules build archive.**
25. 🟢 ✅ **Verify the modules archive's Zstandard integrity.**
26. 🟡 ✅ **Record the archive hash and module count.**
27. 🟡 ⬜ Reproduce the build from recorded source and toolchain revisions.
28. 🟠 ⬜ Verify kernel image and configuration hashes.
29. 🟠 ⬜ Verify module dependency and installation metadata.
30. 🔴 ⬜ Validate boot-image compatibility.
31. 🔴 ⬜ Verify physical driver initialization.

## Titan M2, GSC and Weaver

32. 🟩 ✅ **Separate the GSA/AoC and GSC/Weaver investigations.**
33. 🟩 ✅ **Examine recovery-derived Weaver service and transport references.**
34. 🟢 ✅ **Record the referenced `/dev/gsc0` and `GSC_IOC_GSA_NOS_CALL` path.**
35. 🟢 ✅ **Identify the Android-facing Weaver operations.**
36. 🟢 ✅ **Separate Weaver transport from recovery storage-proxy/RPMB.**
37. 🟡 ✅ **Document the proposed serialized GSC transport architecture.**
38. 🟡 ✅ **Record the initial Titan M2 provenance milestone.**
39. 🟠 ⬜ Verify the actual Husky kernel GSC interface.
40. 🟠 ⬜ Verify the shipping service-to-transport relationship.
41. 🟠 ⬜ Implement a bounded virtual Weaver model.
42. 🔴 ⬜ Test reset, timeout, concurrency and uncertain-write behavior.
43. 🔴 ⬜ Obtain physical-device evidence.

## OpenTitan Earlgrey reference

44. 🟩 ✅ **Import and preserve the Earlgrey reference source.**
45. 🟢 ✅ **Inspect EDN source and state-machine components.**
46. 🟢 ✅ **Identify the two top-level EDN instances and endpoint structure.**
47. 🟡 ✅ **Establish the boundary between reusable verification patterns and**
48. 🟠 ⬜ Extract reusable handshake, reset and backpressure test patterns.
49. 🟠 ⬜ Create laboratory-owned verification components.
50. 🔴 ⬜ Validate adapted components independently.

## Virtual Zuma hardware environment

51. 🟩 ✅ **Establish the virtual-hardware objective and evidence policy.**
52. 🟩 ✅ **Inventory the initial source foundation.**
53. 🟢 ✅ **Identify major subsystem integration targets.**
54. 🟢 ⬜ Define the Zuma machine topology and address-space model.
55. 🟡 ⬜ Evaluate QEMU machine and device-model extension points.
56. 🟡 ⬜ Define CPU, interconnect, interrupt and DMA models.
57. 🟡 ⬜ Define clock, reset and power-state models.
58. 🟠 ⬜ Integrate device-tree-derived hardware descriptions.
59. 🟠 ⬜ Model firmware and Linux-driver interfaces.
60. 🔴 ⬜ Build subsystem simulation and regression tests.
61. 🔴 ⬜ Compare virtual behavior against physical Husky measurements.

## Storage, GPU and connectivity

62. 🟩 ✅ **Identify UFS, GPU, wireless and graphics-proxy investigation targets.**
63. 🟢 ⬜ Validate the UFS/pinctrl proof of concept.
64. 🟢 ⬜ Establish the storage-controller model.
65. 🟡 ⬜ Investigate Mali-G715 and `1f000000.mali`.
66. 🟡 ⬜ Investigate BCM4389/bcmdhd.
67. 🟠 ⬜ Investigate HuskyFE and glproxy/vkproxy.
68. 🟠 ⬜ Establish display, wireless and peripheral models.
69. 🔴 ⬜ Compare modeled behavior with physical observations.

## Verification and evidence infrastructure

70. 🟩 ✅ **Establish source-inspection and provenance-reporting conventions.**
71. 🟩 ✅ **Establish audit manifest and log locations.**
72. 🟢 ✅ **Establish distinct source, build, artifact, simulation and physical**
73. 🟡 ⬜ Standardize manifest schemas.
74. 🟡 ⬜ Automate report and artifact hash recording.
75. 🟡 ⬜ Add repeatable build and artifact verification.
76. 🟠 ⬜ Add subsystem simulation regression tests.
77. 🔴 ⬜ Add formal verification where appropriate.
78. 🔴 ⬜ Establish physical-device reference procedures.

## Integration tasks

79. 🟩 ⬜ Resolve the exact D: path for the LWIZ expanded-region inventory.
80. 🟩 ⬜ Fingerprint source inputs and runtime module files.
81. 🟢 ⬜ Implement structured DTS/DTB parsing and phandle resolution.
82. 🟢 ⬜ Build resource and provider/consumer dependency graphs.
83. 🟡 ⬜ Match device-tree compatibles to drivers and probe dependencies.
84. 🟡 ⬜ Map driver sources through Kbuild and Kconfig dependency closure.
85. 🟡 ⬜ Reconcile runtime modules, vermagic, dependencies, aliases, and symbols.
86. 🟠 ⬜ Generate and validate a proposed Husky kernel configuration.
87. 🟠 ⬜ Implement virtual hardware models in dependency order.
88. 🔴 ⬜ Run parser, graph, build, artifact, and virtual-device tests.
89. 🔴 ⬜ Update the evidence register with independently verified results.

---

See [README.md](README.md) for plans, evidence, and project context.
