# EDN SIMULATION CONFIGURATION


--- hw/ip/edn/dv/edn_sim_cfg.hjson ---
     1	// Copyright lowRISC contributors (OpenTitan project).
     2	// Licensed under the Apache License, Version 2.0, see LICENSE for details.
     3	// SPDX-License-Identifier: Apache-2.0
     4	{
     5	  // Name of the sim cfg - typically same as the name of the DUT.
     6	  name: edn
     7	
     8	  // Top level dut name (sv module).
     9	  dut: edn
    10	
    11	  // Top level testbench name (sv module).
    12	  tb: tb
    13	
    14	  // Simulator used to sign off this block
    15	  tool: vcs
    16	
    17	  // Fusesoc core file used for building the file list.
    18	  fusesoc_core: lowrisc:dv:edn_sim:0.1
    19	
    20	  // Testplan hjson file.
    21	  testplan: "{proj_root}/hw/ip/edn/data/edn_testplan.hjson"
    22	
    23	  // RAL spec - used to generate the RAL model.
    24	  ral_spec: "{proj_root}/hw/ip/edn/data/edn.hjson"
    25	
    26	  // Import additional common sim cfg files.
    27	  import_cfgs: [// Project wide common sim cfg file
    28	                "{proj_root}/hw/dv/tools/dvsim/common_sim_cfg.hjson",
    29	                // Common CIP test lists
    30	                "{proj_root}/hw/dv/tools/dvsim/tests/csr_tests.hjson",
    31	                "{proj_root}/hw/dv/tools/dvsim/tests/intr_test.hjson",
    32	                "{proj_root}/hw/dv/tools/dvsim/tests/alert_test.hjson",
    33	                "{proj_root}/hw/dv/tools/dvsim/tests/tl_access_tests.hjson",
    34	                "{proj_root}/hw/dv/tools/dvsim/tests/sec_cm_tests.hjson",
    35	                "{proj_root}/hw/dv/tools/dvsim/tests/stress_tests.hjson"]
    36	
    37	  // Add additional tops for simulation.
    38	  sim_tops: ["edn_bind", "edn_cov_bind",
    39	             "sec_cm_prim_sparse_fsm_flop_bind",
    40	             "sec_cm_prim_count_bind",
    41	             "sec_cm_prim_onehot_check_bind"]
    42	
    43	  vcs_cov_excl_files: ["{proj_root}/hw/ip/edn/dv/cov/edn_fsm_excl.el"]
    44	
    45	  // Default iterations for all tests - each test entry can override this.
    46	  reseed: 50
    47	
    48	  // Default UVM test and seq class name.
    49	  uvm_test: edn_base_test
    50	  uvm_test_seq: edn_base_vseq
    51	
    52	  // Enable cdc instrumentation.
    53	  run_opts: ["+cdc_instrumentation_enabled=1"]
    54	
    55	  // List of test specifications.
    56	  tests: [
    57	    {
    58	      name: edn_smoke
    59	      uvm_test: edn_smoke_test
    60	      uvm_test_seq: edn_smoke_vseq
    61	    }
    62	
    63	    {
    64	      name: edn_regwen
    65	      uvm_test: edn_smoke_test
    66	      uvm_test_seq: edn_regwen_vseq
    67	      reseed: 10
    68	    }
    69	
    70	    {
    71	      name: edn_genbits
    72	      uvm_test: edn_genbits_test
    73	      uvm_test_seq: edn_genbits_vseq
    74	      reseed: 300
    75	    }
    76	
    77	    {
    78	      name: edn_stress_all
    79	      uvm_test: edn_stress_all_test
    80	      uvm_test_seq: edn_stress_all_vseq
    81	    }
    82	
    83	    {
    84	      name: edn_stress_all_with_rand_reset
    85	      uvm_test: edn_stress_all_test
    86	    }
    87	
    88	    {
    89	      name: edn_intr
    90	      uvm_test: edn_intr_test
    91	      uvm_test_seq: edn_intr_vseq
    92	    }
    93	
    94	    {
    95	      name: edn_alert
    96	      uvm_test: edn_alert_test
    97	      uvm_test_seq: edn_alert_vseq
    98	      reseed: 200
    99	    }
   100	
   101	    {
   102	      name: edn_err
   103	      uvm_test: edn_err_test
   104	      uvm_test_seq: edn_err_vseq
   105	      reseed: 100
   106	    }
   107	
   108	    {
   109	      name: edn_disable
   110	      uvm_test: edn_disable_test
   111	      uvm_test_seq: edn_disable_vseq
   112	      // For debug purpose, this test is very short.
   113	      run_opts: ["+test_timeout_ns=500_000"]
   114	    }
   115	
   116	    {
   117	      name: edn_disable_auto_req_mode
   118	      uvm_test: edn_disable_auto_req_mode_test
   119	      uvm_test_seq: edn_disable_auto_req_mode_vseq
   120	      // For debug purpose, this test is very short.
   121	      run_opts: ["+test_timeout_ns=500_000"]
   122	    }
   123	  ]
   124	
   125	  // List of regressions.
   126	  regressions: [
   127	    {
   128	      name: smoke
   129	      tests: ["edn_smoke"]
   130	    }
   131	  ]
   132	}

--- hw/ip/edn/dv/edn_sim.core ---
     1	CAPI=2:
     2	# Copyright lowRISC contributors (OpenTitan project).
     3	# Licensed under the Apache License, Version 2.0, see LICENSE for details.
     4	# SPDX-License-Identifier: Apache-2.0
     5	name: "lowrisc:dv:edn_sim:0.1"
     6	description: "EDN DV sim target"
     7	filesets:
     8	  files_rtl:
     9	    depend:
    10	      - lowrisc:ip:edn
    11	
    12	  files_dv:
    13	    depend:
    14	      - lowrisc:dv:edn_test
    15	      - lowrisc:dv:edn_sva
    16	      - lowrisc:dv:edn_cov
    17	    files:
    18	      - tb.sv
    19	    file_type: systemVerilogSource
    20	
    21	targets:
    22	  sim: &sim_target
    23	    toplevel: tb
    24	    filesets:
    25	      - files_rtl
    26	      - files_dv
    27	    default_tool: vcs
    28	
    29	  lint:
    30	    <<: *sim_target

--- hw/ip/edn/edn.core ---
     1	CAPI=2:
     2	# Copyright lowRISC contributors (OpenTitan project).
     3	# Licensed under the Apache License, Version 2.0, see LICENSE for details.
     4	# SPDX-License-Identifier: Apache-2.0
     5	name: "lowrisc:ip:edn:0.1"
     6	description: "edn"
     7	filesets:
     8	  files_rtl:
     9	    depend:
    10	      - lowrisc:constants:top_pkg
    11	      - lowrisc:prim:all
    12	      - lowrisc:prim:count
    13	      - lowrisc:prim:edge_detector
    14	      - lowrisc:prim:assert
    15	      - lowrisc:prim:sparse_fsm
    16	      - lowrisc:ip:tlul
    17	      - lowrisc:ip:edn_pkg
    18	    files:
    19	      - rtl/edn_reg_top.sv
    20	      - rtl/edn_ack_sm.sv
    21	      - rtl/edn_main_sm.sv
    22	      - rtl/edn_core.sv
    23	      - rtl/edn.sv
    24	    file_type: systemVerilogSource
    25	
    26	  files_verilator_waiver:
    27	    depend:
    28	      # common waivers
    29	      - lowrisc:lint:common
    30	      - lowrisc:lint:comportable
    31	    files:
    32	      - lint/edn.vlt
    33	    file_type: vlt
    34	
    35	  files_ascentlint_waiver:
    36	    depend:
    37	      # common waivers
    38	      - lowrisc:lint:common
    39	      - lowrisc:lint:comportable
    40	    files:
    41	      - lint/edn.waiver
    42	    file_type: waiver
    43	
    44	
    45	parameters:
    46	  SYNTHESIS:
    47	    datatype: bool
    48	    paramtype: vlogdefine
    49	
    50	
    51	targets:
    52	  default: &default_target
    53	    filesets:
    54	      - tool_verilator  ? (files_verilator_waiver)
    55	      - tool_ascentlint ? (files_ascentlint_waiver)
    56	      - files_rtl
    57	    toplevel: edn
    58	
    59	  lint:
    60	    <<: *default_target
    61	    default_tool: verilator
    62	    parameters:
    63	      - SYNTHESIS=true
    64	    tools:
    65	      verilator:
    66	        mode: lint-only
    67	        verilator_options:
    68	          - "-Wall"

--- hw/ip/edn/README.md ---
     1	# EDN HWIP Technical Specification
     2	
     3	[`edn`](https://reports.opentitan.org/hw/ip/edn/dv/latest/report.html):
     4	![](https://dashboards.lowrisc.org/badges/dv/edn/test.svg)
     5	![](https://dashboards.lowrisc.org/badges/dv/edn/passing.svg)
     6	![](https://dashboards.lowrisc.org/badges/dv/edn/functional.svg)
     7	![](https://dashboards.lowrisc.org/badges/dv/edn/code.svg)
     8	
     9	# Overview
    10	
    11	This document specifies EDN hardware IP functionality.
    12	This module conforms to the [Comportable guideline for peripheral functionality.](../../../doc/contributing/hw/comportability/README.md)
    13	
    14	## Features
    15	
    16	The Entropy Distribution Network (EDN) block provides both hardware and software interfaces to the [CSRNG IP](../csrng/README.md) module.
    17	A primary objective of the EDN block is to provide a simpler hardware interface for the peripheral blocks to use, in which case they do not have to directly interface with the CSRNG module.
    18	- The EDN block provides a set of registers for firmware to manage a CSRNG application interface port.
    19	- There are eight request/acknowledge hardware interfaces.
    20	- Each hardware interface supports a fixed bus width of 32 bits.
    21	- The EDN block has an "auto request mode" where `generate` and `reseed` CSRNG application commands can be programmed to be done continuously in hardware.
    22	- There is also a "boot-time request mode",  where a single TL-UL configuration write will trigger a proper CSRNG application command sequence to fetch the pre-FIPS entropy for tasks immediately at boot-time or after reset.
    23	- There are two interrupts that are supported:
    24	  - CSRNG application command has completed.
    25	  - An internal FIFO error has occurred.
    26	- There are two alerts that are implemented in this revision:
    27	  - A fatal alert to report common security fatal errors and EDN specific fatal errors. A list of fatal errors are listed in the [`ERR_CODE`](data/edn.hjson#err_code) register.
    28	  - A recoverable alert to report recoverable error. A list of fatal errors are listed in the [`RECOV_ALERT_STS`](data/edn.hjson#recov_alert_sts) register.
    29	
    30	## Description
    31	
    32	This IP block acts as a gasket between peripheral hardware blocks and the CSRNG block.
    33	One function this IP block performs is to translate data transfer size.
    34	For example, CSRNG will return 128 bits on the `genbits` bus.
    35	A peripheral block will connect with a 32-bit data bus.
    36	The EDN block will move the first 32 bits from the returned `genbits` bus, and hold on to the remaining data until another request asks for more data.
    37	Furthermore, if data is not consumed immediately, the interface to the CSRNG will indicate back pressure to the CSRNG block.
    38	Each of the hardware interfaces can request data such that any `genbits` bus return can supply any requesting peripheral block.
    39	
    40	At most one hardware peripheral block can connect to each EDN peripheral port.
    41	Hardware peripherals request more data from the EDN by asserting the `req` signal.
    42	When random values are available, the EDN transmits them on the `bus` and asserts an `ack` signal to signify the arrival of fresh values.
    43	
    44	Application interface commands to the CSRNG block can be generated by either firmware or hardware.
    45	
    46	Firmware can issue CSRNG commands on behalf of hardware peripherals, by writing the commands to the [`SW_CMD_REQ`](data/edn.hjson#sw_cmd_req) register.
    47	The command status response is captured in the [`SW_CMD_STS`](data/edn.hjson#sw_cmd_sts) register.
    48	Even when CRSNG `generate` commands are issued by firmware, all random values are distributed to the hardware peripherals.
    49	
    50	If firmware applications require random values for their *own* use, they must issue the commands directly to the CSRNG, which maintains a dedicated CSRNG instance for firmware that is accessible through TL-UL.
    51	
    52	There are two modes for EDN hardware to generate CSRNG commands.
    53	One is the "auto request mode", where two FIFOs are used to send commands.
    54	The general operation of this mode is that the CSRNG instance is set up by firmware, then the FIFOs are preloaded with commands.
    55	One FIFO can be programmed to send `generate` commands.
    56	The other FIFO can be programmed to send `reseed` commands.
    57	The [`MAX_NUM_REQS_BETWEEN_RESEEDS`](data/edn.hjson#max_num_reqs_between_reseeds) register sets the number of `generate` commands allowed between `reseed` commands.
    58	Once this is done, the EDN block can request data from the CSRNG once firmware has instantiated the associated instance through the EDN command forwarding interface.
    59	When in this mode, the EDN emits `generate` commands from the first FIFO to get more data.
    60	Once the [`MAX_NUM_REQS_BETWEEN_RESEEDS`](data/edn.hjson#max_num_reqs_between_reseeds) timer expires, the EDN block emits a `reseed` command from the second FIFO.
    61	The process of sending these two commands will repeat forever until the `EDN_ENABLE` field is cleared, the `AUTO_REQ_MODE` field is cleared, or the EDN is reset.
    62	
    63	Any of the command FIFOs can be reset by asserting the `CMD_FIFO_RST` field in the [`CTRL`](data/edn.hjson#ctrl) register.
    64	
    65	The other mode is "boot-time request mode", where only the hardware generates CSRNG application interface commands.
    66	In this mode a single `instantiate` command is sent, followed by a stream of `generate` commands.
    67	This sequence fetches the initial random values needed for the system to boot.
    68	Use of boot-time request mode, though simpler in operation, is only for applications which do not require FIPS-approved random values.
    69	Please see the [entropy_src IP documentation](../entropy_src/README.md) for more information on trade-offs when creating CSRNG seeds before the completion of the FIPS-required health checks.
    70	In boot-time request mode the generate commands continue until `EDN_ENABLE` field is cleared (set to false), the `BOOT_REQ_MODE` field is cleared, or the EDN is reset.
    71	Note that when the `EDN_ENABLE` field is cleared or the `BOOT_REQ_MODE` field is cleared, an `uninstantiate` command needs to be sent by firmware to destroy the instance in csrng.
    72	Note that the EDNs and CSRNG should always be reset together to ensure proper instantiation or uninstantiation of state variables.
    73	
    74	### Security
    75	
    76	All module assets and countermeasures performed by hardware are listed in the hjson countermeasures section.
    77	Labels for each instance of asset and countermeasure are located throughout the RTL source code.
    78	
    79	The receiving FIFO for genbits from CSRNG will have a hardware check on the output bus.
    80	This is done to make sure repeated values are not occurring.
    81	Only 64 bits (out of 128 bits) are checked, since this is statistically significant, and more checking would cost more silicon.
    82	It is expected that an endpoint requiring high-quality entropy will do an additional consistency hardware check on the 32 bit data bus.
    83	Additionally the FIPS signal on the endpoint bus should also be checked for high-quality entropy consumers.
    84	Boot request mode is an example where the FIPS signal will not be ever be set, and consuming endpoint of low-quality entropy do not need to check this signal.
    85	
    86	
    87	## Example Topology
    88	In general, the OpenTitan random number subsystem consists of one `entropy_src`, one CSRNG, and one or more EDNs.
    89	The `entropy_src` only supports one connection to a CSRNG, but the CSRNG has multiple application interface ports for connecting to EDN's or other hardware blocks.
    90	In the example below, two EDN modules are used to distribute `genbits` from the CSRNG to peripheral modules.
    91	(Note that this is just an example; consult the specification of a specific top-level design for the specific configuration used there.)
    92	
    93	![EDN Example Topology Diagram](./doc/edn_top_diag.svg)
