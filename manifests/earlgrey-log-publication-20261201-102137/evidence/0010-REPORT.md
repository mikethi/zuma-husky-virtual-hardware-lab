# Earlgrey EDN extraction audit

- Audit time: 2026-12-01T10:19:11.766219-05:00
- Log: `/home/builder/zuma-husky-virtual-hardware-lab/manifests/earlgrey-edn-zuma-comparison-20261201-101142/earlgrey-edn-protocol-20261201-095849.log`
- Log lines: 8,029
- Actual log SHA256: `f4c125edad00dd5a9ebd74e355b6f9eb60ba3eb3f86a95d191389c3a831a3e05`
- Expected log SHA256: `f4c125edad00dd5a9ebd74e355b6f9eb60ba3eb3f86a95d191389c3a831a3e05`
- Log integrity: **PASS**

## Repository state
- Lab repository HEAD: `0e64210c95372c1f982c965a6d3ae3ce6c855e44`
- Earlgrey checkout HEAD: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`
- Expected Earlgrey HEAD: `6f750628a46e35e52c9bbe0d275e4073fbde7d10`
- Submodule revision: **PASS**
- Earlgrey working tree: `clean`

## Recorded source provenance
```text
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey
6f750628a46e35e52c9bbe0d275e4073fbde7d10
Commit date: 2026-11-29T10:43:12+01:00
Subject: [crypto/ecc] Fix reverse check in p384_verify
## earlgrey_1.0.0...origin/earlgrey_1.0.0


```

## Source file hash verification
- Recorded manifest entries: 60
- Matching files: 60
- Missing files: 0
- Hash mismatches: 0
- Complete 60-file integrity check: **PASS**

## Recorded EDN source inventory
- Inventory entries: 70
```text
BUILD	333 bytes
README.md	7580 bytes
data/BUILD	576 bytes
data/edn.hjson	28623 bytes
data/edn_sec_cm_testplan.hjson	3578 bytes
data/edn_testplan.hjson	4907 bytes
doc/checklist.md	20436 bytes
doc/edn_blk_diag.svg	72375 bytes
doc/edn_top_diag.svg	49574 bytes
doc/interfaces.md	5210 bytes
doc/programmers_guide.md	6240 bytes
doc/registers.md	32352 bytes
doc/theory_of_operation.md	14405 bytes
dv/README.md	4987 bytes
dv/cov/edn_cov.core	515 bytes
dv/cov/edn_cov_bind.sv	502 bytes
dv/cov/edn_cov_if.sv	17497 bytes
dv/cov/edn_fsm_excl.el	5925 bytes
dv/doc/edn_tb.svg	1005801 bytes
dv/edn_sim.core	610 bytes
dv/edn_sim_cfg.hjson	3389 bytes
dv/env/edn_env.core	1650 bytes
dv/env/edn_env.sv	2881 bytes
dv/env/edn_env_cfg.sv	6967 bytes
dv/env/edn_env_cov.sv	1024 bytes
dv/env/edn_env_pkg.sv	3805 bytes
dv/env/edn_if.sv	1539 bytes
dv/env/edn_scoreboard.sv	34299 bytes
dv/env/edn_virtual_sequencer.sv	531 bytes
dv/env/seq_lib/edn_alert_vseq.sv	26839 bytes
dv/env/seq_lib/edn_base_vseq.sv	14185 bytes
dv/env/seq_lib/edn_common_vseq.sv	6548 bytes
dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv	7332 bytes
dv/env/seq_lib/edn_disable_vseq.sv	4143 bytes
dv/env/seq_lib/edn_err_vseq.sv	17422 bytes
dv/env/seq_lib/edn_genbits_vseq.sv	10123 bytes
dv/env/seq_lib/edn_intr_vseq.sv	3634 bytes
dv/env/seq_lib/edn_regwen_vseq.sv	489 bytes
dv/env/seq_lib/edn_smoke_vseq.sv	1488 bytes
dv/env/seq_lib/edn_stress_all_vseq.sv	1398 bytes
dv/env/seq_lib/edn_vseq_list.sv	513 bytes
dv/sva/edn_assert_if.sv	1306 bytes
dv/sva/edn_bind.sv	461 bytes
dv/sva/edn_sva.core	817 bytes
dv/tb.sv	3316 bytes
dv/tests/edn_alert_test.sv	802 bytes
dv/tests/edn_base_test.sv	1348 bytes
dv/tests/edn_disable_auto_req_mode_test.sv	781 bytes
dv/tests/edn_disable_test.sv	739 bytes
dv/tests/edn_err_test.sv	540 bytes
dv/tests/edn_genbits_test.sv	678 bytes
dv/tests/edn_intr_test.sv	541 bytes
dv/tests/edn_smoke_test.sv	560 bytes
dv/tests/edn_stress_all_test.sv	496 bytes
dv/tests/edn_test.core	901 bytes
dv/tests/edn_test_pkg.sv	727 bytes
edn.core	1474 bytes
edn_pkg.core	476 bytes
lint/edn.vlt	196 bytes
lint/edn.waiver	387 bytes
rtl/edn.sv	4881 bytes
rtl/edn_ack_sm.sv	3802 bytes
rtl/edn_core.sv	39925 bytes
rtl/edn_field_en.sv	1413 bytes
rtl/edn_main_sm.sv	8255 bytes
rtl/edn_pkg.sv	3119 bytes
rtl/edn_reg_pkg.sv	9450 bytes
rtl/edn_reg_top.sv	41606 bytes


```

## Recorded implementation history
```text
30d7e787c 2024-04-02T00:58:01+02:00 Michael Munday Add the project name to the copyright header
7aa9352a8 2023-02-22T11:17:49-08:00 Cindy Chen [fpv/edn] Fix sec_cm failures
04af4e614 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Add extra stable error state assert
338059ec6 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Improve FSM behavior
1aee37b1f 2022-11-14T14:29:44-08:00 Cindy Chen [rtl/edn] Move local_escalate_i and edn_enable_i out of case statement
d57225bfd 2022-11-10T11:09:36-08:00 Cindy Chen [rtl] EDN remove unreachable logic
6cc5b0775 2022-10-31T13:34:56-07:00 Timothy Chen [edn] Minor fixes
223d918d4 2022-10-31T10:54:21-07:00 Timothy Chen [edn] Address possible 0-entropy on disable
c59157406 2022-03-30T09:27:47-07:00 Michael Schaffner [all] Introduce sparse FSM macro
72e83f01d 2022-01-29T15:11:10-06:00 Mark Branstad [edn/rtl] D2S review updates
da2e6c82b 2022-01-24T11:46:16-06:00 Mark Branstad [entropy complex/security] countermeasure lists and labels updated
d5c2d7f97 2021-12-03T09:24:36-08:00 Timothy Chen [edn / csrng / entropy_src] swap to dv streamlined sparse_fsm
b53da4bc4 2021-04-22T09:42:01+02:00 Mark Branstad [edn/rtl] halt function
910c2deb0 2021-03-26T12:24:43Z Rupert Swarbrick Remove executable bit from SV files
1692150c7 2021-03-22T09:39:16-07:00 Mark Branstad [edn/rtl] removing unneeded TODO
1e7fa2eb5 2021-02-19T09:55:49-08:00 Mark Branstad [edn/rtl] added fatal alert signal
c60393def 2021-01-14T23:14:50Z Philipp Wagner Cleanup: Remove executable bits from source files
4833f6179 2020-12-15T11:41:35-08:00 Mark Branstad [edn/rtl] endpoint hold data for async requestors
b6acfab14 2020-11-13T14:07:51+01:00 Mark Branstad [edn/rtl] non-auto gen rtl added
de6e47940 2020-11-05T15:34:56-08:00 Mark Branstad [entropy_src/rtl] IO changes updated
aace53c2d 2020-10-15T19:57:02+02:00 Mark Branstad [entropy_src/rtl] fix for dv sanity test
975eadb68 2024-06-06T10:55:20+02:00 Hakim Filali [edn/rtl] Fix bugs for SW and HW cmd status interface
7c92d49f7 2024-05-14T11:31:20+02:00 Pirmin Vogel [edn/rtl] Fix Verilator lint errors and warnings
53868edd8 2024-05-14T11:31:20+02:00 Pirmin Vogel [edn/rtl] Make Error main SM state terminal again
30d7e787c 2024-04-02T00:58:01+02:00 Michael Munday Add the project name to the copyright header
747d894bc 2024-02-12T23:42:22+01:00 Hakim Filali [edn/rtl] Assign signals to the new hw_cmd_sts register
96c75dc00 2024-02-12T23:42:22+01:00 Hakim Filali [edn/rtl] Enter recoverable alert state when error is received from CSRNG
75df0aeca 2024-02-05T09:07:40+01:00 Hakim Filali [edn/rtl] Handle backpressure from CSRNG without an output FIFO
a97410824 2024-01-22T13:46:08+01:00 Hakim Filali [edn/rtl] Change sw_cmd_sts register
a47ee96ce 2024-01-18T22:39:51+01:00 Hakim Filali [edn] Add transition to SW mode after boot sequence is done
deed3d7fe 2024-01-18T22:39:51+01:00 Hakim Filali [edn/rtl] Set sw_cmd_valid_o to high in sw mode and during auto instantiate
99acbee56 2024-01-18T22:39:28+01:00 Hakim Filali [edn] Reset auto cmd FIFOs when EDN is disabled
7aa9352a8 2023-02-22T11:17:49-08:00 Cindy Chen [fpv/edn] Fix sec_cm failures
bad029c9c 2023-01-17T10:03:54-08:00 Timothy Chen [edn] Disallow software command writes when in auto mode
04af4e614 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Add extra stable error state assert
338059ec6 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Improve FSM behavior
1aee37b1f 2022-11-14T14:29:44-08:00 Cindy Chen [rtl/edn] Move local_escalate_i and edn_enable_i out of case statement
487acd17c 2022-11-08T17:44:32-08:00 Cindy Chen [fpv/edn] Fix EDN FPV errors
29be573fb 2022-11-03T13:23:45-07:00 Steve Nelson [edn/dv] Disable test
98b4cad5f 2022-08-24T13:35:19-05:00 Steve Nelson [csrng/edn/rtl] Ensure enable/local_escalate in every state in main fsms
6bfb219da 2022-06-17T13:21:26-05:00 Mark Branstad [edn/rtl] check enable in edn main fsm
c59157406 2022-03-30T09:27:47-07:00 Michael Schaffner [all] Introduce sparse FSM macro
93d120cbf 2022-02-19T16:30:44-06:00 Mark Branstad [edn/rtl/doc] Update doc and debug state machine reg
7fb8d6a6a 2022-02-09T08:31:54-06:00 Mark Branstad [edn/rtl] Add fix for auto req mode
e87d92e0e 2022-02-07T14:55:08-06:00 Mark Branstad [edn/rtl] Add filter to cmd_req_done status
72e83f01d 2022-01-29T15:11:10-06:00 Mark Branstad [edn/rtl] D2S review updates
33007788c 2022-01-25T16:59:08-06:00 Mark Branstad [edn/rtl] Fix for boot req mode
da2e6c82b 2022-01-24T11:46:16-06:00 Mark Branstad [entropy complex/security] countermeasure lists and labels updated
a3a0896b8 2022-01-13T08:56:31-06:00 Mark Branstad [edn/rtl] simply programming for auto_req_mode
d5c2d7f97 2021-12-03T09:24:36-08:00 Timothy Chen [edn / csrng / entropy_src] swap to dv streamlined sparse_fsm
1e7fa2eb5 2021-02-19T09:55:49-08:00 Mark Branstad [edn/rtl] added fatal alert signal
c60393def 2021-01-14T23:14:50Z Philipp Wagner Cleanup: Remove executable bits from source files
b6acfab14 2020-11-13T14:07:51+01:00 Mark Branstad [edn/rtl] non-auto gen rtl added


```

## Tool availability at audit time
| Tool | Current availability |
|---|---|
| `bazel` | missing |
| `bazelisk` | missing |
| `fusesoc` | missing |
| `verilator` | missing |
| `iverilog` | missing |
| `yosys` | missing |
| `vcs` | missing |
| `xrun` | missing |
| `questa` | missing |
| `vsim` | missing |
| `ninja` | missing |
| `python3` | available |
| `gcc` | available |
| `clang` | available |
| `make` | available |

### Tool availability recorded during original extraction
```text
bazel            MISSING
bazelisk         MISSING
fusesoc          MISSING
verilator        MISSING
iverilog         MISSING
yosys            MISSING
vcs              MISSING
xrun             MISSING
questa           MISSING
vsim             MISSING
python3          /usr/bin/python3
gcc              /usr/bin/gcc
clang            /usr/bin/clang
make             /usr/bin/make
ninja            MISSING


```

## Original extraction boundary
```text
REUSABLE PROTOCOL CANDIDATES
- Request/acknowledge sequencing.
- Consumer-side backpressure.
- FIFO boundary and flow-control behaviour.
- Reset and disable sequencing.
- State-machine recovery and error handling.
- Assertions and verification strategies.

EARLGREY-SPECIFIC BEHAVIOUR THAT MUST NOT BE COPIED AS TITAN M2
- Earlgrey EDN entropy distribution and CSRNG semantics.
- Earlgrey register map and address decoding.
- Earlgrey top-level interconnect and endpoint wiring.
- Earlgrey reset, clock, alert and escalation implementation.
- Earlgrey entropy source and security lifecycle assumptions.

A lab-owned model must define its own interface and semantics.
It must not claim to reproduce Titan M2, Weaver, or Zuma silicon.


```

## Audit interpretation

This audit verifies source provenance and file integrity only.
It does not run RTL simulation, formal verification, synthesis,
hardware emulation or physical-device tests.

Reusable candidates remain request/ack sequencing, FIFO flow
control, backpressure, reset/disable sequencing, FSM recovery,
assertions and verification methodology.

Earlgrey-specific entropy, CSRNG, register-map, interconnect,
reset, alert, escalation and lifecycle semantics must not be
treated as Titan M2, Weaver or Zuma implementation evidence.
