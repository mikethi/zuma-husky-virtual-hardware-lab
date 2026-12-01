# CORE RTL FILES


--- hw/ip/edn/rtl/edn_ack_sm.sv ---
8b13ef2f54c57512eb1d9ab0f2b58975aa453b1b3247301532216a6eeab40315  /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv
     1	// Copyright lowRISC contributors (OpenTitan project).
     2	// Licensed under the Apache License, Version 2.0, see LICENSE for details.
     3	// SPDX-License-Identifier: Apache-2.0
     4	//
     5	// Description: interface between a req/ack interface and a fifo
     6	//
     7	
     8	module edn_ack_sm (
     9	  input logic                clk_i,
    10	  input logic                rst_ni,
    11	
    12	  input logic                enable_i,
    13	  input logic                req_i,
    14	  output logic               ack_o,
    15	  input logic                local_escalate_i,
    16	  input logic                fifo_not_empty_i,
    17	  output logic               fifo_pop_o,
    18	  output logic               fifo_clr_o,
    19	  output logic               ack_sm_err_o
    20	);
    21	
    22	  // Encoding generated with:
    23	  // $ ./util/design/sparse-fsm-encode.py -d 3 -m 4 -n 6 \
    24	  //      -s 2299232677 --language=sv
    25	  //
    26	  // Hamming distance histogram:
    27	  //
    28	  //  0: --
    29	  //  1: --
    30	  //  2: --
    31	  //  3: |||||||||||||||||||| (50.00%)
    32	  //  4: ||||||||||||| (33.33%)
    33	  //  5: |||||| (16.67%)
    34	  //  6: --
    35	  //
    36	  // Minimum Hamming distance: 3
    37	  // Maximum Hamming distance: 5
    38	  // Minimum Hamming weight: 1
    39	  // Maximum Hamming weight: 4
    40	  //
    41	  localparam int StateWidth = 9;
    42	  typedef enum logic [StateWidth-1:0] {
    43	    Disabled      = 9'b100110010, // Disabled
    44	    EndPointClear = 9'b110001110, // Clear out end point before beginning
    45	    Idle          = 9'b001011100, // idle (hamming distance = 3)
    46	    DataWait      = 9'b011101011, // wait for data to return
    47	    AckPls        = 9'b000100101, // signal ack to endpoint
    48	    Error         = 9'b111010001  // illegal state reached and hang
    49	  } state_e;
    50	  state_e state_d, state_q;
    51	
    52	  `PRIM_FLOP_SPARSE_FSM(u_state_regs, state_d, state_q, state_e, Disabled)
    53	
    54	  always_comb begin
    55	    state_d      = state_q;
    56	    ack_o        = 1'b0;
    57	    fifo_clr_o   = 1'b0;
    58	    fifo_pop_o   = 1'b0;
    59	    ack_sm_err_o = 1'b0;
    60	    unique case (state_q)
    61	      Disabled: begin
    62	        if (enable_i) begin
    63	          state_d = EndPointClear;
    64	          fifo_clr_o = 1'b1;
    65	        end
    66	      end
    67	      EndPointClear: begin
    68	        state_d = Idle;
    69	      end
    70	      Idle: begin
    71	        if (req_i) begin
    72	          if (fifo_not_empty_i) begin
    73	            fifo_pop_o = 1'b1;
    74	          end
    75	          state_d = DataWait;
    76	        end
    77	      end
    78	      DataWait: begin
    79	        if (fifo_not_empty_i) begin
    80	          state_d = AckPls;
    81	        end
    82	      end
    83	      AckPls: begin
    84	        ack_o = 1'b1;
    85	        state_d = Idle;
    86	      end
    87	      Error: begin
    88	        ack_sm_err_o = 1'b1;
    89	      end
    90	      default: begin
    91	        ack_sm_err_o = 1'b1;
    92	        state_d = Error;
    93	      end
    94	    endcase // unique case (state_q)
    95	
    96	    // If local escalation is seen, transition directly to
    97	    // error state.
    98	    if (local_escalate_i) begin
    99	      state_d = Error;
   100	      // Tie off outputs, except for ack_sm_err_o.
   101	      ack_o      = 1'b0;
   102	      fifo_clr_o = 1'b0;
   103	      fifo_pop_o = 1'b0;
   104	    end else if (!enable_i && state_q inside {EndPointClear, Idle, DataWait, AckPls}) begin
   105	      // Only disable if state is legal and not Disabled or Error.
   106	      // Even when disabled, illegal states must result in a transition to Error.
   107	      state_d = Disabled;
   108	      // Tie off all outputs, except for ack_sm_err_o.
   109	      ack_o        = 1'b0;
   110	      fifo_pop_o   = 1'b0;
   111	      fifo_clr_o   = 1'b0;
   112	    end
   113	  end
   114	
   115	  // The `local_escalate_i` includes `ack_sm_err_o`.
   116	  // The following assertion ensures the Error state is stable until reset.
   117	  // With `FpvSecCm` prefix, this assertion will added to weekly FPV sec_cm regression.
   118	  `ASSERT(FpvSecCmErrorStEscalate_A, state_q == Error |-> local_escalate_i)
   119	
   120	  // This assertion does not have `FpvSecCm` prefix because the sec_cm FPV environment will
   121	  // blackbox the `prim_sparse_fsm` `state_q` output.
   122	  `ASSERT(AckSmErrorStStable_A,   state_q == Error |=> $stable(state_q))
   123	
   124	endmodule

--- hw/ip/edn/rtl/edn_main_sm.sv ---
1b11c9b6c02f0a1c48f17f5d2d17aafc4fcd80b0aa2602f6d6f70260f5798c0e  /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv
     1	// Copyright lowRISC contributors (OpenTitan project).
     2	// Licensed under the Apache License, Version 2.0, see LICENSE for details.
     3	// SPDX-License-Identifier: Apache-2.0
     4	//
     5	// Description: edn csrng application request state machine module
     6	//
     7	//   does hardware-based csrng app interface command requests
     8	
     9	module edn_main_sm import edn_pkg::*;
    10	(
    11	  input logic                   clk_i,
    12	  input logic                   rst_ni,
    13	
    14	  input logic                   edn_enable_i,
    15	  input logic                   boot_req_mode_i,
    16	  input logic                   auto_req_mode_i,
    17	  input logic                   sw_cmd_req_load_i,
    18	  output logic                  sw_cmd_mode_o,
    19	  output logic                  boot_wr_ins_cmd_o,
    20	  output logic                  boot_send_ins_cmd_o,
    21	  output logic                  boot_wr_gen_cmd_o,
    22	  output logic                  boot_wr_uni_cmd_o,
    23	  output logic                  accept_sw_cmds_pulse_o,
    24	  output logic                  main_sm_done_pulse_o,
    25	  input logic                   csrng_cmd_ack_i,
    26	  output logic                  capt_gencmd_fifo_cnt_o,
    27	  output logic                  send_gencmd_o,
    28	  input logic                   max_reqs_cnt_zero_i,
    29	  output logic                  capt_rescmd_fifo_cnt_o,
    30	  output logic                  send_rescmd_o,
    31	  input logic                   cmd_sent_i,
    32	  output logic                  auto_req_mode_busy_o,
    33	  output logic [StateWidth-1:0] main_sm_state_o,
    34	  input logic                   csrng_ack_err_i,
    35	  output logic                  reject_csrng_entropy_o,
    36	  input logic                   local_escalate_i,
    37	  output logic                  main_sm_err_o
    38	);
    39	
    40	  state_e state_d, state_q;
    41	
    42	  `PRIM_FLOP_SPARSE_FSM(u_state_regs, state_d, state_q, state_e, Idle)
    43	
    44	  assign main_sm_state_o = state_q;
    45	
    46	  always_comb begin
    47	    state_d                = state_q;
    48	    boot_wr_ins_cmd_o      = 1'b0;
    49	    boot_send_ins_cmd_o    = 1'b0;
    50	    boot_wr_gen_cmd_o      = 1'b0;
    51	    boot_wr_uni_cmd_o      = 1'b0;
    52	    accept_sw_cmds_pulse_o = 1'b0;
    53	    auto_req_mode_busy_o   = 1'b0;
    54	    capt_gencmd_fifo_cnt_o = 1'b0;
    55	    send_gencmd_o          = 1'b0;
    56	    capt_rescmd_fifo_cnt_o = 1'b0;
    57	    send_rescmd_o          = 1'b0;
    58	    main_sm_done_pulse_o   = 1'b0;
    59	    main_sm_err_o          = 1'b0;
    60	    reject_csrng_entropy_o = 1'b0;
    61	    sw_cmd_mode_o         = 1'b0;
    62	    unique case (state_q)
    63	      Idle: begin
    64	        if (boot_req_mode_i && edn_enable_i) begin
    65	          state_d = BootLoadIns;
    66	        end else if (auto_req_mode_i && edn_enable_i) begin
    67	          accept_sw_cmds_pulse_o = 1'b1;
    68	          sw_cmd_mode_o = 1'b1;
    69	          state_d = AutoLoadIns;
    70	        end else if (edn_enable_i) begin
    71	          main_sm_done_pulse_o = 1'b1;
    72	          accept_sw_cmds_pulse_o = 1'b1;
    73	          sw_cmd_mode_o = 1'b1;
    74	          state_d = SWPortMode;
    75	        end
    76	      end
    77	      BootLoadIns: begin
    78	        boot_wr_ins_cmd_o = 1'b1;
    79	        boot_send_ins_cmd_o = 1'b1;
    80	        state_d = BootInsAckWait;
    81	      end
    82	      BootInsAckWait: begin
    83	        boot_send_ins_cmd_o = 1'b1;
    84	        if (csrng_cmd_ack_i) begin
    85	          state_d = BootLoadGen;
    86	        end
    87	      end
    88	      BootLoadGen: begin
    89	        boot_wr_gen_cmd_o = 1'b1;
    90	        state_d = BootGenAckWait;
    91	      end
    92	      BootGenAckWait: begin
    93	        if (csrng_cmd_ack_i) begin
    94	          state_d = BootPulse;
    95	        end
    96	      end
    97	      BootPulse: begin
    98	        state_d = BootDone;
    99	      end
   100	      BootDone: begin
   101	        if (!boot_req_mode_i) begin
   102	          state_d = BootLoadUni;
   103	        end
   104	      end
   105	      BootLoadUni: begin
   106	        boot_wr_uni_cmd_o = 1'b1;
   107	        state_d = BootUniAckWait;
   108	      end
   109	      BootUniAckWait: begin
   110	        if (csrng_cmd_ack_i) begin
   111	          main_sm_done_pulse_o = 1'b1;
   112	          state_d = Idle;
   113	        end
   114	      end
   115	      //-----------------------------------
   116	      AutoLoadIns: begin
   117	        sw_cmd_mode_o = 1'b1;
   118	        if (sw_cmd_req_load_i) begin
   119	          state_d = AutoFirstAckWait;
   120	        end
   121	      end
   122	      AutoFirstAckWait: begin
   123	        sw_cmd_mode_o = 1'b1;
   124	        if (csrng_cmd_ack_i) begin
   125	          state_d = AutoDispatch;
   126	        end
   127	      end
   128	      AutoAckWait: begin
   129	        auto_req_mode_busy_o = 1'b1;
   130	        if (csrng_cmd_ack_i) begin
   131	          state_d = AutoDispatch;
   132	        end
   133	      end
   134	      AutoDispatch: begin
   135	        auto_req_mode_busy_o = 1'b1;
   136	        if (!auto_req_mode_i) begin
   137	          main_sm_done_pulse_o = 1'b1;
   138	          state_d = Idle;
   139	        end else begin
   140	          if (max_reqs_cnt_zero_i) begin
   141	            state_d = AutoCaptReseedCnt;
   142	          end else begin
   143	            state_d = AutoCaptGenCnt;
   144	          end
   145	        end
   146	      end
   147	      AutoCaptGenCnt: begin
   148	        auto_req_mode_busy_o = 1'b1;
   149	        capt_gencmd_fifo_cnt_o = 1'b1;
   150	        state_d = AutoSendGenCmd;
   151	      end
   152	      AutoSendGenCmd: begin
   153	        auto_req_mode_busy_o = 1'b1;
   154	        send_gencmd_o = 1'b1;
   155	        if (cmd_sent_i) begin
   156	          state_d = AutoAckWait;
   157	        end
   158	      end
   159	      AutoCaptReseedCnt: begin
   160	        auto_req_mode_busy_o = 1'b1;
   161	        capt_rescmd_fifo_cnt_o = 1'b1;
   162	        state_d = AutoSendReseedCmd;
   163	      end
   164	      AutoSendReseedCmd: begin
   165	        auto_req_mode_busy_o = 1'b1;
   166	        send_rescmd_o = 1'b1;
   167	        if (cmd_sent_i) begin
   168	          state_d = AutoAckWait;
   169	        end
   170	      end
   171	      SWPortMode: begin
   172	        sw_cmd_mode_o = 1'b1;
   173	      end
   174	      RejectCsrngEntropy: begin
   175	        reject_csrng_entropy_o = 1'b1;
   176	      end
   177	      Error: begin
   178	        main_sm_err_o = 1'b1;
   179	      end
   180	      default: begin
   181	        state_d = Error;
   182	        main_sm_err_o = 1'b1;
   183	      end
   184	    endcase
   185	
   186	    if (local_escalate_i || csrng_ack_err_i) begin
   187	      // Either move into RejectCsrngEntropy or Error but don't move out of Error as it's terminal.
   188	      state_d = local_escalate_i ? Error :
   189	                state_q == Error ? Error : RejectCsrngEntropy;
   190	      // Tie off outputs, except for main_sm_err_o, auto_req_mode_busy_o, boot_send_ins_cmd_o,
   191	      // sw_cmd_mode_o and reject_csrng_entropy_o.
   192	      boot_wr_ins_cmd_o      = 1'b0;
   193	      boot_wr_gen_cmd_o      = 1'b0;
   194	      boot_wr_uni_cmd_o      = 1'b0;
   195	      accept_sw_cmds_pulse_o = 1'b0;
   196	      capt_gencmd_fifo_cnt_o = 1'b0;
   197	      send_gencmd_o          = 1'b0;
   198	      capt_rescmd_fifo_cnt_o = 1'b0;
   199	      send_rescmd_o          = 1'b0;
   200	      main_sm_done_pulse_o   = 1'b0;
   201	    end else if (!edn_enable_i && state_q inside {BootLoadIns, BootInsAckWait, BootLoadGen,
   202	                                                  BootGenAckWait, BootLoadUni, BootUniAckWait,
   203	                                                  BootPulse, BootDone,
   204	                                                  AutoLoadIns, AutoFirstAckWait, AutoAckWait,
   205	                                                  AutoDispatch, AutoCaptGenCnt, AutoSendGenCmd,
   206	                                                  AutoCaptReseedCnt, AutoSendReseedCmd,
   207	                                                  SWPortMode, RejectCsrngEntropy
   208	                                                 }) begin
   209	      // Only go to idle if the state is legal and not Idle or Error.
   210	      // Even when disabled, illegal states must result in a transition to Error.
   211	      state_d = Idle;
   212	      // Tie off outputs, except for main_sm_err_o.
   213	      boot_wr_ins_cmd_o      = 1'b0;
   214	      boot_send_ins_cmd_o    = 1'b0;
   215	      boot_wr_gen_cmd_o      = 1'b0;
   216	      boot_wr_uni_cmd_o      = 1'b0;
   217	      accept_sw_cmds_pulse_o = 1'b0;
   218	      auto_req_mode_busy_o   = 1'b0;
   219	      capt_gencmd_fifo_cnt_o = 1'b0;
   220	      send_gencmd_o          = 1'b0;
   221	      capt_rescmd_fifo_cnt_o = 1'b0;
   222	      send_rescmd_o          = 1'b0;
   223	      sw_cmd_mode_o          = 1'b0;
   224	      reject_csrng_entropy_o = 1'b0;
   225	      main_sm_done_pulse_o   = 1'b1;
   226	    end
   227	  end
   228	
   229	  // The `local_escalate_i` includes `main_sm_err_o`.
   230	  // The following assertion ensures the Error state is stable until reset.
   231	  // With `FpvSecCm` prefix, this assertion will added to weekly FPV sec_cm regression.
   232	  `ASSERT(FpvSecCmErrorStEscalate_A, state_q == Error |-> local_escalate_i)
   233	
   234	  // This assertion does not have `FpvSecCm` prefix because the sec_cm FPV environment will
   235	  // blackbox the `prim_sparse_fsm` `state_q` output.
   236	  `ASSERT(ErrorStStable_A, state_q == Error |=> $stable(state_q))
   237	endmodule

--- hw/ip/edn/rtl/edn_core.sv ---
3e4fe681a9512cec576e8bd60d7276a096281366e6542e505c0608270a4b2ad9  /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv
     1	// Copyright lowRISC contributors (OpenTitan project).
     2	// Licensed under the Apache License, Version 2.0, see LICENSE for details.
     3	// SPDX-License-Identifier: Apache-2.0
     4	//
     5	// Description: entropy distrubution network core module
     6	//  - this module will make requests to the CSRNG module
     7	//    and return the genbits back to up four requesting
     8	//    end points.
     9	//
    10	
    11	`include "prim_assert.sv"
    12	
    13	module edn_core import edn_pkg::*;
    14	#(
    15	  parameter int NumEndPoints = 4
    16	) (
    17	  input logic clk_i,
    18	  input logic rst_ni,
    19	
    20	  input  edn_reg_pkg::edn_reg2hw_t reg2hw,
    21	  output edn_reg_pkg::edn_hw2reg_t hw2reg,
    22	
    23	  // EDN interfaces
    24	  input  edn_req_t [NumEndPoints-1:0] edn_i,
    25	  output edn_rsp_t [NumEndPoints-1:0] edn_o,
    26	
    27	  // CSRNG Application Interface
    28	  output  csrng_pkg::csrng_req_t  csrng_cmd_o,
    29	  input   csrng_pkg::csrng_rsp_t  csrng_cmd_i,
    30	
    31	  // Alerts
    32	  output logic        recov_alert_test_o,
    33	  output logic        fatal_alert_test_o,
    34	  output logic        recov_alert_o,
    35	  output logic        fatal_alert_o,
    36	
    37	  // Interrupts
    38	  output logic        intr_edn_cmd_req_done_o,
    39	  output logic        intr_edn_fatal_err_o
    40	);
    41	
    42	  import edn_reg_pkg::*;
    43	
    44	  localparam int RegWidth = 32;
    45	  localparam int RescmdFifoWidth = 32;
    46	  localparam int RescmdFifoDepth = 13;
    47	  localparam int GencmdFifoWidth = 32;
    48	  localparam int GencmdFifoDepth = 13;
    49	  localparam int CSGenBitsWidth = 128;
    50	  localparam int EndPointBusWidth = 32;
    51	  localparam int RescmdFifoIdxWidth = $clog2(RescmdFifoDepth);
    52	  localparam int FifoRstCopies = 4;
    53	  localparam int BootReqCopies = 2;
    54	
    55	  typedef enum logic [4:0] {
    56	    MuBiCheck,
    57	    FatalErr,
    58	    ReseedCmdErr,
    59	    GenCmdErr,
    60	    FifoWrErr,
    61	    FifoRdErr,
    62	    FifoStErr,
    63	    CsrngCmdReq,
    64	    CsrngCmdReqValid,
    65	    CsrngCmdReqOut,
    66	    CsrngCmdReqValidOut,
    67	    SwCmdSts,
    68	    HwCmdSts,
    69	    MainFsmEn,
    70	    CmdFifoCnt,
    71	    CsrngPackerClr,
    72	    CsrngFipsEn,
    73	    CsrngDataVld,
    74	    CsrngAckErr,
    75	    AckFsmEn,
    76	    LastEdnEntry
    77	  } edn_enable_e;
    78	  localparam int EdnEnableCopies = int'(LastEdnEntry);
    79	
    80	  // signals
    81	  logic event_edn_cmd_req_done;
    82	  logic event_edn_fatal_err;
    83	  logic event_edn_recov_err;
    84	  logic [EdnEnableCopies-1:FatalErr] edn_enable_fo;
    85	  logic [FifoRstCopies-1:1] cmd_fifo_rst_fo;
    86	  logic [BootReqCopies-1:1] boot_req_mode_fo;
    87	  logic edn_enable_pfa;
    88	  logic cmd_fifo_rst_pfa;
    89	  logic packer_arb_valid;
    90	  logic packer_arb_ready;
    91	  logic [NumEndPoints-1:0] packer_arb_req;
    92	  logic [NumEndPoints-1:0] packer_arb_gnt;
    93	  logic                    auto_req_mode_pfe;
    94	  logic                    auto_req_mode_pfa;
    95	  logic                    main_sm_done_pulse;
    96	  logic                    capt_gencmd_fifo_cnt;
    97	  logic                    capt_rescmd_fifo_cnt;
    98	  logic                    max_reqs_cnt_zero;
    99	  logic                    max_reqs_cnt_load;
   100	  logic                    max_reqs_between_reseed_load;
   101	  logic [31:0]             max_reqs_between_reseed_bus;
   102	  logic                    send_rescmd, send_rescmd_gated;
   103	  logic                    send_gencmd, send_gencmd_gated;
   104	  logic                    cs_cmd_handshake, gencmd_handshake, rescmd_handshake;
   105	  logic                    cs_hw_cmd_handshake;
   106	  logic                    cs_hw_cmd_handshake_1st;
   107	  logic                    main_sm_idle;
   108	  logic                    cmd_sent;
   109	  logic                    boot_wr_ins_cmd;
   110	  logic                    boot_send_ins_cmd;
   111	  logic                    boot_wr_gen_cmd;
   112	  logic                    boot_wr_uni_cmd;
   113	  logic                    sw_cmd_req_load;
   114	  logic                    sw_cmd_mode;
   115	  logic [31:0]             sw_cmd_req_bus;
   116	  logic                    send_cs_cmd_gated;
   117	  logic                    reseed_cmd_load;
   118	  logic [31:0]             reseed_cmd_bus;
   119	  logic                    generate_cmd_load;
   120	  logic [31:0]             generate_cmd_bus;
   121	  logic                    packer_cs_clr;
   122	  logic                    packer_cs_push;
   123	  logic [CSGenBitsWidth-1:0] packer_cs_wdata;
   124	  logic                      packer_cs_wready;
   125	  logic                      packer_cs_rvalid;
   126	  logic                      packer_cs_rready;
   127	  logic [CSGenBitsWidth-1:0] packer_cs_rdata;
   128	  logic                      boot_req_mode_pfa;
   129	  logic                      auto_req_mode_busy;
   130	  logic                      accept_sw_cmds_pulse;
   131	
   132	  logic [NumEndPoints-1:0]   packer_ep_clr;
   133	  logic [NumEndPoints-1:0]   packer_ep_ack;
   134	  logic [NumEndPoints-1:0]   packer_ep_push;
   135	  logic [CSGenBitsWidth-1:0] packer_ep_wdata [NumEndPoints];
   136	  logic [NumEndPoints-1:0]   packer_ep_wready;
   137	  logic [NumEndPoints-1:0]   packer_ep_rvalid;
   138	  logic [NumEndPoints-1:0]   packer_ep_rready;
   139	  logic                      edn_ack_sm_err_sum;
   140	  logic [NumEndPoints-1:0]   edn_ack_sm_err;
   141	  logic [EndPointBusWidth-1:0] packer_ep_rdata [NumEndPoints];
   142	
   143	  // rescmd fifo
   144	  logic [RescmdFifoIdxWidth-1:0]      sfifo_rescmd_depth;
   145	  logic [RescmdFifoWidth-1:0]         sfifo_rescmd_rdata;
   146	  logic                               sfifo_rescmd_clr;
   147	  logic                               sfifo_rescmd_push;
   148	  logic [RescmdFifoWidth-1:0]         sfifo_rescmd_wdata;
   149	  logic                               sfifo_rescmd_pop;
   150	  logic                               sfifo_rescmd_err_sum;
   151	  logic [2:0]                         sfifo_rescmd_err;
   152	  logic                               sfifo_rescmd_full;
   153	  logic                               sfifo_rescmd_not_empty;
   154	  logic                               sfifo_rescmd_int_err;
   155	
   156	  // gencmd fifo
   157	  logic [GencmdFifoWidth-1:0]         sfifo_gencmd_rdata;
   158	  logic [$clog2(GencmdFifoDepth)-1:0] sfifo_gencmd_depth;
   159	  logic                               sfifo_gencmd_clr;
   160	  logic                               sfifo_gencmd_push;
   161	  logic [GencmdFifoWidth-1:0]         sfifo_gencmd_wdata;
   162	  logic                               sfifo_gencmd_pop;
   163	  logic                               sfifo_gencmd_err_sum;
   164	  logic [2:0]                         sfifo_gencmd_err;
   165	  logic                               sfifo_gencmd_full;
   166	  logic                               sfifo_gencmd_not_empty;
   167	  logic                               sfifo_gencmd_int_err;
   168	
   169	  logic                               edn_main_sm_err_sum;
   170	  logic [8:0]                         edn_main_sm_state;
   171	  logic                               edn_main_sm_err;
   172	  logic                               csrng_ack_err;
   173	  logic                               reject_csrng_entropy;
   174	  logic [30:0]                        err_code_test_bit;
   175	  logic                               fifo_write_err_sum;
   176	  logic                               fifo_read_err_sum;
   177	  logic                               fifo_status_err_sum;
   178	  logic                               cs_rdata_capt_vld;
   179	  logic                               edn_bus_cmp_alert;
   180	  logic                               edn_cntr_err_sum;
   181	  logic                               edn_cntr_err;
   182	  logic [RegWidth-1:0]                max_reqs_cnt;
   183	  logic                               max_reqs_cnt_err;
   184	  logic                               cmd_rdy;
   185	  logic [31:0]                        boot_ins_cmd;
   186	  logic [31:0]                        boot_gen_cmd;
   187	
   188	  // unused
   189	  logic                               unused_err_code_test_bit;
   190	
   191	  import prim_mubi_pkg::mubi4_t;
   192	  import prim_mubi_pkg::mubi4_test_true_strict;
   193	  import prim_mubi_pkg::mubi4_test_invalid;
   194	
   195	  prim_mubi_pkg::mubi4_t [EdnEnableCopies-1:0] mubi_edn_enable_fanout;
   196	  prim_mubi_pkg::mubi4_t [FifoRstCopies-1:0] mubi_cmd_fifo_rst_fanout;
   197	  prim_mubi_pkg::mubi4_t [BootReqCopies-1:0] mubi_boot_req_mode_fanout;
   198	  prim_mubi_pkg::mubi4_t [1:0] mubi_auto_req_mode_fanout;
   199	
   200	  // flops
   201	  logic [31:0]                        cs_cmd_req_q, cs_cmd_req_d;
   202	  logic                               cs_cmd_req_vld_q, cs_cmd_req_vld_d;
   203	  logic [31:0]                        cs_cmd_req_out_q, cs_cmd_req_out_d;
   204	  logic                               cs_cmd_req_vld_out_q, cs_cmd_req_vld_out_d;
   205	  logic                               cs_cmd_req_vld_hold_q, cs_cmd_req_vld_hold_d;
   206	  logic [RescmdFifoIdxWidth-1:0]      cmd_fifo_cnt_q, cmd_fifo_cnt_d;
   207	  logic                               csrng_fips_q, csrng_fips_d;
   208	  logic [NumEndPoints-1:0]            edn_fips_q, edn_fips_d;
   209	  logic [63:0]                        cs_rdata_capt_q, cs_rdata_capt_d;
   210	  logic                               cs_rdata_capt_vld_q, cs_rdata_capt_vld_d;
   211	  logic                               cmd_rdy_q, cmd_rdy_d;
   212	  csrng_pkg::csrng_cmd_sts_e          csrng_cmd_sts_q, csrng_cmd_sts_d;
   213	  logic                               csrng_sw_cmd_ack_q, csrng_sw_cmd_ack_d;
   214	  logic                               csrng_hw_cmd_ack_q, csrng_hw_cmd_ack_d;
   215	  csrng_pkg::csrng_cmd_sts_e          csrng_hw_cmd_sts_q, csrng_hw_cmd_sts_d;
   216	  logic                               boot_mode_q, boot_mode_d,
   217	                                      auto_mode_q, auto_mode_d;
   218	  logic [3:0]                         cmd_type_q, cmd_type_d;
   219	  logic                               cmd_reg_rdy_d, cmd_reg_rdy_q;
   220	  logic                               cmd_hdr_busy_d, cmd_hdr_busy_q;
   221	
   222	  always_ff @(posedge clk_i or negedge rst_ni)
   223	    if (!rst_ni) begin
   224	      cs_cmd_req_q  <= '0;
   225	      cs_cmd_req_vld_q  <= '0;
   226	      cs_cmd_req_out_q  <= '0;
   227	      cs_cmd_req_vld_out_q  <= '0;
   228	      cs_cmd_req_vld_hold_q <= '0;
   229	      cmd_fifo_cnt_q <= '0;
   230	      csrng_fips_q <= '0;
   231	      edn_fips_q <= '0;
   232	      cs_rdata_capt_q <= '0;
   233	      cs_rdata_capt_vld_q <= '0;
   234	      cmd_rdy_q   <= '0;
   235	      csrng_cmd_sts_q   <= csrng_pkg::CMD_STS_SUCCESS;
   236	      csrng_sw_cmd_ack_q   <= '0;
   237	      csrng_hw_cmd_sts_q   <= csrng_pkg::CMD_STS_SUCCESS;
   238	      boot_mode_q   <= '0;
   239	      auto_mode_q   <= '0;
   240	      cmd_type_q   <= {1'b0, csrng_pkg::INV};
   241	      cmd_reg_rdy_q   <= '0;
   242	      cmd_hdr_busy_q <= 1'b0;
   243	    end else begin
   244	      cs_cmd_req_q  <= cs_cmd_req_d;
   245	      cs_cmd_req_vld_q  <= cs_cmd_req_vld_d;
   246	      cs_cmd_req_out_q <= cs_cmd_req_out_d;
   247	      cs_cmd_req_vld_out_q <= cs_cmd_req_vld_out_d;
   248	      cs_cmd_req_vld_hold_q <= cs_cmd_req_vld_hold_d;
   249	      cmd_fifo_cnt_q <= cmd_fifo_cnt_d;
   250	      csrng_fips_q <= csrng_fips_d;
   251	      edn_fips_q <= edn_fips_d;
   252	      cs_rdata_capt_q <= cs_rdata_capt_d;
   253	      cs_rdata_capt_vld_q <= cs_rdata_capt_vld_d;
   254	      cmd_rdy_q   <= cmd_rdy_d;
   255	      csrng_cmd_sts_q   <= csrng_cmd_sts_d;
   256	      csrng_sw_cmd_ack_q   <= csrng_sw_cmd_ack_d;
   257	      csrng_hw_cmd_ack_q   <= csrng_hw_cmd_ack_d;
   258	      csrng_hw_cmd_sts_q   <= csrng_hw_cmd_sts_d;
   259	      boot_mode_q   <= boot_mode_d;
   260	      auto_mode_q   <= auto_mode_d;
   261	      cmd_type_q   <= cmd_type_d;
   262	      cmd_reg_rdy_q   <= cmd_reg_rdy_d;
   263	      cmd_hdr_busy_q <= cmd_hdr_busy_d;
   264	    end
   265	
   266	  //--------------------------------------------
   267	  // instantiate interrupt hardware primitives
   268	  //--------------------------------------------
   269	
   270	  prim_intr_hw #(
   271	    .Width(1)
   272	  ) u_intr_hw_edn_cmd_req_done (
   273	    .clk_i                  (clk_i),
   274	    .rst_ni                 (rst_ni),
   275	    .event_intr_i           (event_edn_cmd_req_done),
   276	    .reg2hw_intr_enable_q_i (reg2hw.intr_enable.edn_cmd_req_done.q),
   277	    .reg2hw_intr_test_q_i   (reg2hw.intr_test.edn_cmd_req_done.q),
   278	    .reg2hw_intr_test_qe_i  (reg2hw.intr_test.edn_cmd_req_done.qe),
   279	    .reg2hw_intr_state_q_i  (reg2hw.intr_state.edn_cmd_req_done.q),
   280	    .hw2reg_intr_state_de_o (hw2reg.intr_state.edn_cmd_req_done.de),
   281	    .hw2reg_intr_state_d_o  (hw2reg.intr_state.edn_cmd_req_done.d),
   282	    .intr_o                 (intr_edn_cmd_req_done_o)
   283	  );
   284	
   285	
   286	  prim_intr_hw #(
   287	    .Width(1)
   288	  ) u_intr_hw_edn_fatal_err (
   289	    .clk_i                  (clk_i),
   290	    .rst_ni                 (rst_ni),
   291	    .event_intr_i           (event_edn_fatal_err),
   292	    .reg2hw_intr_enable_q_i (reg2hw.intr_enable.edn_fatal_err.q),
   293	    .reg2hw_intr_test_q_i   (reg2hw.intr_test.edn_fatal_err.q),
   294	    .reg2hw_intr_test_qe_i  (reg2hw.intr_test.edn_fatal_err.qe),
   295	    .reg2hw_intr_state_q_i  (reg2hw.intr_state.edn_fatal_err.q),
   296	    .hw2reg_intr_state_de_o (hw2reg.intr_state.edn_fatal_err.de),
   297	    .hw2reg_intr_state_d_o  (hw2reg.intr_state.edn_fatal_err.d),
   298	    .intr_o                 (intr_edn_fatal_err_o)
   299	  );
   300	
   301	  // interrupt for sw app interface only
   302	  assign event_edn_cmd_req_done = csrng_cmd_i.csrng_rsp_ack && sw_cmd_mode;
   303	
   304	  // Counter, internal FIFO errors and FSM errors are structural errors and are always active
   305	  // regardless of the functional state.
   306	  logic fatal_loc_events;
   307	  assign fatal_loc_events =  sfifo_rescmd_int_err ||
   308	                             sfifo_gencmd_int_err ||
   309	                             edn_cntr_err_sum ||
   310	                             edn_main_sm_err_sum ||
   311	                             edn_ack_sm_err_sum;
   312	
   313	  // set the interrupt sources
   314	  assign event_edn_fatal_err = (edn_enable_fo[FatalErr] && (
   315	         sfifo_rescmd_err_sum ||
   316	         sfifo_gencmd_err_sum )) ||
   317	         fatal_loc_events;
   318	
   319	  // set fifo errors that are single instances of source
   320	  assign sfifo_rescmd_err_sum = (|sfifo_rescmd_err) ||
   321	         err_code_test_bit[0];
   322	  assign sfifo_gencmd_err_sum = (|sfifo_gencmd_err) ||
   323	         err_code_test_bit[1];
   324	  assign edn_ack_sm_err_sum = (|edn_ack_sm_err) ||
   325	         err_code_test_bit[20];
   326	  assign edn_main_sm_err_sum = edn_main_sm_err ||
   327	         err_code_test_bit[21];
   328	  assign edn_cntr_err_sum = edn_cntr_err ||
   329	         err_code_test_bit[22];
   330	
   331	  assign fifo_write_err_sum =
   332	         sfifo_rescmd_err[2] ||
   333	         sfifo_gencmd_err[2] ||
   334	         err_code_test_bit[28];
   335	  assign fifo_read_err_sum =
   336	         sfifo_rescmd_err[1] ||
   337	         sfifo_gencmd_err[1] ||
   338	         err_code_test_bit[29];
   339	  assign fifo_status_err_sum =
   340	         sfifo_rescmd_err[0] ||
   341	         sfifo_gencmd_err[0] ||
   342	         err_code_test_bit[30];
   343	
   344	
   345	  // set the err code source bits
   346	  assign hw2reg.err_code.sfifo_rescmd_err.d = 1'b1;
   347	  assign hw2reg.err_code.sfifo_rescmd_err.de = edn_enable_fo[ReseedCmdErr] && sfifo_rescmd_err_sum;
   348	
   349	  assign hw2reg.err_code.sfifo_gencmd_err.d = 1'b1;
   350	  assign hw2reg.err_code.sfifo_gencmd_err.de = edn_enable_fo[GenCmdErr] && sfifo_gencmd_err_sum;
   351	
   352	  assign hw2reg.err_code.edn_ack_sm_err.d = 1'b1;
   353	  assign hw2reg.err_code.edn_ack_sm_err.de = edn_ack_sm_err_sum;
   354	
   355	  assign hw2reg.err_code.edn_main_sm_err.d = 1'b1;
   356	  assign hw2reg.err_code.edn_main_sm_err.de = edn_main_sm_err_sum;
   357	
   358	  assign hw2reg.err_code.edn_cntr_err.d = 1'b1;
   359	  assign hw2reg.err_code.edn_cntr_err.de = edn_cntr_err_sum;
   360	
   361	  assign boot_ins_cmd = reg2hw.boot_ins_cmd.q;
   362	  assign boot_gen_cmd = reg2hw.boot_gen_cmd.q;
   363	
   364	
   365	 // set the err code type bits
   366	  assign hw2reg.err_code.fifo_write_err.d = 1'b1;
   367	  assign hw2reg.err_code.fifo_write_err.de = edn_enable_fo[FifoWrErr] && fifo_write_err_sum;
   368	
   369	  assign hw2reg.err_code.fifo_read_err.d = 1'b1;
   370	  assign hw2reg.err_code.fifo_read_err.de = edn_enable_fo[FifoRdErr] && fifo_read_err_sum;
   371	
   372	  assign hw2reg.err_code.fifo_state_err.d = 1'b1;
   373	  assign hw2reg.err_code.fifo_state_err.de = edn_enable_fo[FifoStErr] && fifo_status_err_sum;
   374	
   375	
   376	  // Error forcing
   377	  for (genvar i = 0; i < 31; i = i+1) begin : gen_err_code_test_bit
   378	    assign err_code_test_bit[i] = (reg2hw.err_code_test.q == i) && reg2hw.err_code_test.qe;
   379	  end : gen_err_code_test_bit
   380	
   381	  // CSRNG acknowledgement error status
   382	  assign csrng_ack_err = edn_enable_fo[CsrngAckErr] &&
   383	      csrng_cmd_i.csrng_rsp_ack && (csrng_cmd_i.csrng_rsp_sts != csrng_pkg::CMD_STS_SUCCESS);
   384	  assign hw2reg.recov_alert_sts.csrng_ack_err.de = csrng_ack_err;
   385	  assign hw2reg.recov_alert_sts.csrng_ack_err.d  = csrng_ack_err;
   386	
   387	  // Combine all recoverable alert signals into one singular signal.
   388	  assign event_edn_recov_err = edn_bus_cmp_alert || cmd_fifo_rst_pfa || auto_req_mode_pfa ||
   389	                               boot_req_mode_pfa || edn_enable_pfa || csrng_ack_err;
   390	
   391	  // Turn event_edn_recov_err into a pulse for the case when
   392	  // the signals are high for more then one cycle.
   393	  prim_edge_detector #(
   394	    .Width(1),
   395	    .ResetValue(0),
   396	    .EnSync(0)
   397	  ) u_prim_edge_detector_recov_alert (
   398	    .clk_i,
   399	    .rst_ni,
   400	    .d_i(event_edn_recov_err),
   401	    .q_sync_o(),
   402	    .q_posedge_pulse_o(recov_alert_o),
   403	    .q_negedge_pulse_o()
   404	  );
   405	
   406	  // alert - send all interrupt sources to the alert for the fatal case
   407	  assign fatal_alert_o = event_edn_fatal_err || sfifo_rescmd_int_err || sfifo_gencmd_int_err;
   408	
   409	  // alert test
   410	  assign recov_alert_test_o = {
   411	    reg2hw.alert_test.recov_alert.q &&
   412	    reg2hw.alert_test.recov_alert.qe
   413	  };
   414	  assign fatal_alert_test_o = {
   415	    reg2hw.alert_test.fatal_alert.q &&
   416	    reg2hw.alert_test.fatal_alert.qe
   417	  };
   418	
   419	  // check for illegal enable field states, and set alert if detected
   420	
   421	  // SEC_CM: CONFIG.MUBI
   422	  mubi4_t mubi_edn_enable;
   423	  assign mubi_edn_enable = mubi4_t'(reg2hw.ctrl.edn_enable.q);
   424	  assign edn_enable_pfa = mubi4_test_invalid(mubi_edn_enable_fanout[MuBiCheck]);
   425	  assign hw2reg.recov_alert_sts.edn_enable_field_alert.de = edn_enable_pfa;
   426	  assign hw2reg.recov_alert_sts.edn_enable_field_alert.d  = edn_enable_pfa;
   427	
   428	  for (genvar i = int'(FatalErr); i < LastEdnEntry; i = i+1) begin : gen_mubi_en_copies
   429	    assign edn_enable_fo[i] = mubi4_test_true_strict(mubi_edn_enable_fanout[i]);
   430	  end : gen_mubi_en_copies
   431	
   432	  prim_mubi4_sync #(
   433	    .NumCopies(EdnEnableCopies),
   434	    .AsyncOn(0)
   435	  ) u_prim_mubi4_sync_edn_enable (
   436	    .clk_i,
   437	    .rst_ni,
   438	    .mubi_i(mubi_edn_enable),
   439	    .mubi_o(mubi_edn_enable_fanout)
   440	  );
   441	
   442	  // SEC_CM: CONFIG.MUBI
   443	  mubi4_t mubi_cmd_fifo_rst;
   444	  assign mubi_cmd_fifo_rst = mubi4_t'(reg2hw.ctrl.cmd_fifo_rst.q);
   445	  assign cmd_fifo_rst_pfa = mubi4_test_invalid(mubi_cmd_fifo_rst_fanout[0]);
   446	  assign hw2reg.recov_alert_sts.cmd_fifo_rst_field_alert.de = cmd_fifo_rst_pfa;
   447	  assign hw2reg.recov_alert_sts.cmd_fifo_rst_field_alert.d  = cmd_fifo_rst_pfa;
   448	
   449	  for (genvar i = 1; i < FifoRstCopies; i = i+1) begin : gen_mubi_rst_copies
   450	    assign cmd_fifo_rst_fo[i] = mubi4_test_true_strict(mubi_cmd_fifo_rst_fanout[i]);
   451	  end : gen_mubi_rst_copies
   452	
   453	  prim_mubi4_sync #(
   454	    .NumCopies(FifoRstCopies),
   455	    .AsyncOn(0)
   456	  ) u_prim_mubi4_sync_cmd_fifo_rst (
   457	    .clk_i,
   458	    .rst_ni,
   459	    .mubi_i(mubi_cmd_fifo_rst),
   460	    .mubi_o(mubi_cmd_fifo_rst_fanout)
   461	  );
   462	
   463	  // counter errors
   464	  assign edn_cntr_err = max_reqs_cnt_err;
   465	
   466	  //--------------------------------------------
   467	  // sw register interface
   468	  //--------------------------------------------
   469	  // SEC_CM: CONFIG.MUBI
   470	  mubi4_t mubi_auto_req_mode;
   471	  assign mubi_auto_req_mode = mubi4_t'(reg2hw.ctrl.auto_req_mode.q);
   472	  assign auto_req_mode_pfe = mubi4_test_true_strict(mubi_auto_req_mode_fanout[0]);
   473	  assign auto_req_mode_pfa = mubi4_test_invalid(mubi_auto_req_mode_fanout[1]);
   474	  assign hw2reg.recov_alert_sts.auto_req_mode_field_alert.de = auto_req_mode_pfa;
   475	  assign hw2reg.recov_alert_sts.auto_req_mode_field_alert.d  = auto_req_mode_pfa;
   476	
   477	  prim_mubi4_sync #(
   478	    .NumCopies(2),
   479	    .AsyncOn(0)
   480	  ) u_prim_mubi4_sync_auto_req_mode (
   481	    .clk_i,
   482	    .rst_ni,
   483	    .mubi_i(mubi_auto_req_mode),
   484	    .mubi_o(mubi_auto_req_mode_fanout)
   485	  );
   486	
   487	
   488	  // SW interface connection
   489	  // cmd req
   490	  assign sw_cmd_req_load = reg2hw.sw_cmd_req.qe && cmd_reg_rdy_q;
   491	  assign sw_cmd_req_bus = reg2hw.sw_cmd_req.q;
   492	
   493	  assign max_reqs_between_reseed_load = reg2hw.max_num_reqs_between_reseeds.qe;
   494	  assign max_reqs_between_reseed_bus = reg2hw.max_num_reqs_between_reseeds.q;
   495	
   496	  assign reseed_cmd_load = reg2hw.reseed_cmd.qe;
   497	  assign reseed_cmd_bus = reg2hw.reseed_cmd.q;
   498	
   499	  assign generate_cmd_load = reg2hw.generate_cmd.qe;
   500	  assign generate_cmd_bus = reg2hw.generate_cmd.q;
   501	
   502	  assign cs_cmd_handshake = cs_cmd_req_vld_out_q && send_cs_cmd_gated;
   503	  assign gencmd_handshake = cs_cmd_req_vld_out_q && send_gencmd_gated;
   504	  assign rescmd_handshake = cs_cmd_req_vld_out_q && send_rescmd_gated;
   505	
   506	  // The cs_cmd_req register feeds commands from the EDN TL-UL registers to the output register.
   507	  assign cs_cmd_req_d =
   508	         (!edn_enable_fo[CsrngCmdReq]) ? '0 :
   509	         boot_wr_ins_cmd ? boot_ins_cmd :
   510	         boot_wr_gen_cmd ? boot_gen_cmd :
   511	         boot_wr_uni_cmd ? edn_pkg::BOOT_UNINSTANTIATE :
   512	         sw_cmd_req_load ? sw_cmd_req_bus :
   513	         cs_cmd_req_q;
   514	
   515	  // The cs_cmd_req_vld register handles the valid signal that is sent along with cs_cmd_req_q.
   516	  assign cs_cmd_req_vld_d =
   517	         (!edn_enable_fo[CsrngCmdReqValid]) ? '0 :
   518	         cs_cmd_handshake ? '0 :
   519	         (sw_cmd_req_load || boot_wr_ins_cmd ||
   520	          boot_wr_gen_cmd || boot_wr_uni_cmd) ? 1'b1 :
   521	         cs_cmd_req_vld_q; // cmd reg write
   522	
   523	  assign send_cs_cmd_gated = cs_cmd_req_vld_q && csrng_cmd_i.csrng_req_ready;
   524	
   525	  // The cs_cmd_req_out register feeds the commands coming from the auto mode FIFOs
   526	  // or the cs_cmd_req register to the CSRNG.
   527	  assign cs_cmd_req_out_d =
   528	         (!edn_enable_fo[CsrngCmdReqOut]) ? '0 :
   529	         // Update the output value with the next word of the reseed command in auto mode.
   530	         (send_rescmd || capt_rescmd_fifo_cnt) ? (sfifo_rescmd_pop ?
   531	                                                  sfifo_rescmd_rdata :
   532	                                                  cs_cmd_req_out_q) :
   533	         // Update the output value with the next word of the generate command in auto mode.
   534	         (send_gencmd || capt_gencmd_fifo_cnt) ? (sfifo_gencmd_pop ?
   535	                                                  sfifo_gencmd_rdata :
   536	                                                  cs_cmd_req_out_q) :
   537	         // Update the output value with the next word of the cs_cmd_req register.
   538	         (cs_cmd_req_vld_q && !cs_cmd_handshake) ? cs_cmd_req_q :
   539	         cs_cmd_req_out_q;
   540	
   541	  // Hold the valid until completing the valid/ready handshake. This is required to not violate
   542	  // the valid/ready protocol in case of acknowledgement errors received from CSRNG.
   543	  assign cs_cmd_req_vld_hold_d =
   544	         (!edn_enable_fo[CsrngCmdReqValidOut]) ? 1'b0 :
   545	         (cs_cmd_req_vld_hold_q || cs_cmd_req_vld_out_q) && !csrng_cmd_i.csrng_req_ready;
   546	
   547	  // The cs_cmd_req_vld_out register handles the valid signal that is sent along with
   548	  // cs_cmd_req_out. Unless EDN is disabled, the valid must not be dropped before seeing the
   549	  // ready.
   550	  assign cs_cmd_req_vld_out_d =
   551	         (!edn_enable_fo[CsrngCmdReqValidOut]) ? '0 :
   552	         cmd_sent ? '0 :
   553	         (send_rescmd || capt_rescmd_fifo_cnt) ? 1'b1 :
   554	         (send_gencmd || capt_gencmd_fifo_cnt) ? 1'b1 :
   555	         cs_cmd_req_vld_q && !cs_cmd_handshake;
   556	
   557	  // drive outputs
   558	  assign csrng_cmd_o.csrng_req_valid =
   559	         (cs_cmd_req_vld_out_q && !reject_csrng_entropy) || cs_cmd_req_vld_hold_q;
   560	  assign csrng_cmd_o.csrng_req_bus = cs_cmd_req_out_q;
   561	
   562	  // Accept a new command only if no command is currently being written to SW_CMD_REQ
   563	  // and the register is ready for the next word.
   564	  assign hw2reg.sw_cmd_sts.cmd_rdy.de = 1'b1;
   565	  assign hw2reg.sw_cmd_sts.cmd_rdy.d = cmd_rdy;
   566	  assign cmd_rdy = !sw_cmd_req_load && cmd_rdy_d && cmd_reg_rdy_d;
   567	  // We accept SW commands only in SW or auto mode.
   568	  // In auto mode, sw_cmd_mode will transition to low after the initial instantiate command.
   569	  // In SW mode, cmd_rdy is low when a previous command has not been acked yet.
   570	  assign cmd_rdy_d =
   571	         !edn_enable_fo[SwCmdSts] ? 1'b0 :
   572	         !sw_cmd_mode ? 1'b0 :
   573	         reject_csrng_entropy ? 1'b0 :
   574	         sw_cmd_req_load ? 1'b0 :
   575	         accept_sw_cmds_pulse ? 1'b1 :
   576	         csrng_cmd_i.csrng_rsp_ack ? 1'b1 :
   577	         cmd_rdy_q;
   578	
   579	  // cmd_reg_rdy_d is high if SW_CMD_REQ is ready to accept a new word.
   580	  assign hw2reg.sw_cmd_sts.cmd_reg_rdy.de = 1'b1;
   581	  assign hw2reg.sw_cmd_sts.cmd_reg_rdy.d = cmd_reg_rdy_d;
   582	  assign cmd_reg_rdy_d =
   583	         !edn_enable_fo[SwCmdSts] ? 1'b0 :
   584	         !sw_cmd_mode ? 1'b0 :
   585	         reject_csrng_entropy ? 1'b0 :
   586	         sw_cmd_req_load ? 1'b0 :
   587	         accept_sw_cmds_pulse ? 1'b1 :
   588	         cs_cmd_handshake ? 1'b1 :
   589	         cmd_reg_rdy_q;
   590	
   591	  // Whenever a sw_cmd_req is acked by CSRNG, update the command status.
   592	  assign hw2reg.sw_cmd_sts.cmd_sts.de = 1'b1;
   593	  assign hw2reg.sw_cmd_sts.cmd_sts.d = csrng_cmd_sts_d;
   594	  assign csrng_cmd_sts_d =
   595	         !edn_enable_fo[SwCmdSts] ? csrng_pkg::CMD_STS_SUCCESS :
   596	         csrng_cmd_i.csrng_rsp_ack && sw_cmd_mode &&
   597	            !reject_csrng_entropy ? csrng_cmd_i.csrng_rsp_sts :
   598	         csrng_cmd_sts_q;
   599	
   600	  // cmd_ack goes high only when a command is acknowledged that has been loaded into sw_cmd_req.
   601	  assign hw2reg.sw_cmd_sts.cmd_ack.de = 1'b1;
   602	  assign hw2reg.sw_cmd_sts.cmd_ack.d = csrng_sw_cmd_ack_d;
   603	  assign csrng_sw_cmd_ack_d =
   604	         !edn_enable_fo[SwCmdSts] ? 1'b0 :
   605	         sw_cmd_req_load ? 1'b0 :
   606	         csrng_cmd_i.csrng_rsp_ack && sw_cmd_mode && !reject_csrng_entropy ? 1'b1 :
   607	         csrng_sw_cmd_ack_q;
   608	
   609	  //--------------------------------------------
   610	  // hw_cmd_sts register
   611	  //--------------------------------------------
   612	  assign main_sm_idle = (edn_main_sm_state == Idle);
   613	  assign cs_hw_cmd_handshake = !sw_cmd_mode && csrng_cmd_o.csrng_req_valid &&
   614	                               csrng_cmd_i.csrng_req_ready;
   615	  assign cs_hw_cmd_handshake_1st = cs_hw_cmd_handshake &&
   616	                                   ((send_rescmd || capt_rescmd_fifo_cnt ||
   617	                                     send_gencmd || capt_gencmd_fifo_cnt) ? cmd_hdr_busy_q : 1'b1);
   618	
   619	  // Set the boot_mode field to one when boot mode is entered and to zero when it is left.
   620	  assign hw2reg.hw_cmd_sts.boot_mode.de = 1'b1;
   621	  assign hw2reg.hw_cmd_sts.boot_mode.d = boot_mode_d;
   622	  assign boot_mode_d = main_sm_done_pulse || main_sm_idle ? 1'b0 :
   623	                       boot_send_ins_cmd && cs_hw_cmd_handshake ? 1'b1 :
   624	                       boot_mode_q;
   625	  // Set the auto_mode field to one when auto mode is entered and to zero when it is left. In case
   626	  // the first handshake in automode leads to an error, we still set the auto_mode field to know
   627	  // that the error happened upon entering auto mode.
   628	  assign hw2reg.hw_cmd_sts.auto_mode.de = 1'b1;
   629	  assign hw2reg.hw_cmd_sts.auto_mode.d = auto_mode_d;
   630	  assign auto_mode_d = main_sm_done_pulse || main_sm_idle ? 1'b0 :
   631	                       auto_req_mode_busy && cs_hw_cmd_handshake ? 1'b1 :
   632	                       auto_mode_q;
   633	  // Record the cmd_sts signal each time a hardware command is acknowledged.
   634	  // Reset it each time a new hardware command is issued. In case we saw an error previously,
   635	  // keep status returned with the error.
   636	  assign hw2reg.hw_cmd_sts.cmd_sts.de = 1'b1;
   637	  assign hw2reg.hw_cmd_sts.cmd_sts.d = csrng_hw_cmd_sts_d;
   638	  assign csrng_hw_cmd_sts_d =
   639	         !edn_enable_fo[HwCmdSts] ? csrng_pkg::CMD_STS_SUCCESS :
   640	         csrng_cmd_i.csrng_rsp_ack && !sw_cmd_mode &&
   641	            !reject_csrng_entropy ? csrng_cmd_i.csrng_rsp_sts :
   642	         reject_csrng_entropy ? csrng_hw_cmd_sts_q :
   643	         cs_hw_cmd_handshake ? csrng_pkg::CMD_STS_SUCCESS :
   644	         csrng_hw_cmd_sts_q;
   645	  // Set the cmd_ack signal to high whenever a hardware command is acknowledged and set it
   646	  // to low whenever a new hardware command is issued to the CSRNG. Don't clear it in case we saw
   647	  // an error previously.
   648	  assign hw2reg.hw_cmd_sts.cmd_ack.de = 1'b1;
   649	  assign hw2reg.hw_cmd_sts.cmd_ack.d = csrng_hw_cmd_ack_d;
   650	  assign csrng_hw_cmd_ack_d =
   651	         !edn_enable_fo[HwCmdSts] ? 1'b0 :
   652	         csrng_cmd_i.csrng_rsp_ack && !sw_cmd_mode && !reject_csrng_entropy ? 1'b1 :
   653	         reject_csrng_entropy ? csrng_hw_cmd_ack_q :
   654	         cs_hw_cmd_handshake ? 1'b0 :
   655	         csrng_hw_cmd_ack_q;
   656	  // Set the cmd_type to the application command type value of the hardware controlled
   657	  // command issued last. Only the command header but not the additional data matters.
   658	  // Don't update it in case we saw an error previously.
   659	  assign hw2reg.hw_cmd_sts.cmd_type.de = 1'b1;
   660	  assign hw2reg.hw_cmd_sts.cmd_type.d = cmd_type_d;
   661	  assign cmd_type_d =
   662	         !edn_enable_fo[HwCmdSts] ? {1'b0, csrng_pkg::INV} :
   663	         reject_csrng_entropy ? cmd_type_q :
   664	         cs_hw_cmd_handshake_1st ? cs_cmd_req_out_q[3:0] : cmd_type_q;
   665	
   666	  // rescmd fifo
   667	  // SEC_CM: FIFO.CTR.REDUN
   668	  prim_fifo_sync #(
   669	    .Width(RescmdFifoWidth),
   670	    .Pass(0),
   671	    .Depth(RescmdFifoDepth),
   672	    .OutputZeroIfEmpty(0),
   673	    .Secure(1)
   674	  ) u_prim_fifo_sync_rescmd (
   675	    .clk_i    (clk_i),
   676	    .rst_ni   (rst_ni),
   677	    .clr_i    (sfifo_rescmd_clr),
   678	    .wvalid_i (sfifo_rescmd_push),
   679	    .wready_o (),
   680	    .wdata_i  (sfifo_rescmd_wdata),
   681	    .rvalid_o (sfifo_rescmd_not_empty),
   682	    .rready_i (sfifo_rescmd_pop),
   683	    .rdata_o  (sfifo_rescmd_rdata),
   684	    .full_o   (sfifo_rescmd_full),
   685	    .depth_o  (sfifo_rescmd_depth),
   686	    .err_o    (sfifo_rescmd_int_err)
   687	  );
   688	
   689	  // Gate rescmd FIFO operations in case of CSRNG backpressure.
   690	  assign send_rescmd_gated = (send_rescmd || capt_rescmd_fifo_cnt) && csrng_cmd_i.csrng_req_ready;
   691	
   692	  assign sfifo_rescmd_push =
   693	         rescmd_handshake ? 1'b1  :
   694	         reseed_cmd_load;
   695	
   696	  assign sfifo_rescmd_wdata =
   697	         auto_req_mode_busy ? cs_cmd_req_out_q :
   698	         reseed_cmd_bus;
   699	
   700	  assign sfifo_rescmd_pop = (rescmd_handshake && !cmd_sent) || capt_rescmd_fifo_cnt;
   701	
   702	  assign sfifo_rescmd_clr = (cmd_fifo_rst_fo[1] || main_sm_done_pulse);
   703	
   704	  assign sfifo_rescmd_err =
   705	         {(sfifo_rescmd_push && sfifo_rescmd_full),
   706	          (sfifo_rescmd_pop && !sfifo_rescmd_not_empty),
   707	          (sfifo_rescmd_full && !sfifo_rescmd_not_empty) || sfifo_rescmd_int_err};
   708	
   709	  // gencmd fifo
   710	  // SEC_CM: FIFO.CTR.REDUN
   711	  prim_fifo_sync #(
   712	    .Width(GencmdFifoWidth),
   713	    .Pass(0),
   714	    .Depth(GencmdFifoDepth),
   715	    .OutputZeroIfEmpty(0),
   716	    .Secure(1)
   717	  ) u_prim_fifo_sync_gencmd (
   718	    .clk_i    (clk_i),
   719	    .rst_ni   (rst_ni),
   720	    .clr_i    (sfifo_gencmd_clr),
   721	    .wvalid_i (sfifo_gencmd_push),
   722	    .wready_o (),
   723	    .wdata_i  (sfifo_gencmd_wdata),
   724	    .rvalid_o (sfifo_gencmd_not_empty),
   725	    .rready_i (sfifo_gencmd_pop),
   726	    .rdata_o  (sfifo_gencmd_rdata),
   727	    .full_o   (sfifo_gencmd_full),
   728	    .depth_o  (sfifo_gencmd_depth),
   729	    .err_o    (sfifo_gencmd_int_err)
   730	  );
   731	
   732	  // Gate gencmd FIFO operations in case of CSRNG backpressure.
   733	  assign send_gencmd_gated = (send_gencmd || capt_gencmd_fifo_cnt) && csrng_cmd_i.csrng_req_ready;
   734	
   735	  assign sfifo_gencmd_push =
   736	         gencmd_handshake ? 1'b1 :
   737	         generate_cmd_load;
   738	
   739	  assign sfifo_gencmd_wdata =
   740	         auto_req_mode_busy ? cs_cmd_req_out_q :
   741	         generate_cmd_bus;
   742	
   743	  assign sfifo_gencmd_pop = (gencmd_handshake && !cmd_sent) || capt_gencmd_fifo_cnt;
   744	
   745	  assign sfifo_gencmd_clr = (cmd_fifo_rst_fo[2] || main_sm_done_pulse);
   746	
   747	  assign sfifo_gencmd_err =
   748	         {(sfifo_gencmd_push && sfifo_gencmd_full),
   749	          (sfifo_gencmd_pop && !sfifo_gencmd_not_empty),
   750	          (sfifo_gencmd_full && !sfifo_gencmd_not_empty) || sfifo_gencmd_int_err};
   751	
   752	  // sm to process csrng commands
   753	  // SEC_CM: MAIN_SM.FSM.SPARSE
   754	  // SEC_CM: MAIN_SM.CTR.LOCAL_ESC
   755	  edn_main_sm u_edn_main_sm (
   756	    .clk_i                  (clk_i),
   757	    .rst_ni                 (rst_ni),
   758	    .edn_enable_i           (edn_enable_fo[MainFsmEn]),
   759	    .boot_req_mode_i        (boot_req_mode_fo[1]),
   760	    .auto_req_mode_i        (auto_req_mode_pfe),
   761	    .sw_cmd_req_load_i      (sw_cmd_req_load),
   762	    .sw_cmd_mode_o          (sw_cmd_mode),
   763	    .boot_wr_ins_cmd_o      (boot_wr_ins_cmd),
   764	    .boot_send_ins_cmd_o    (boot_send_ins_cmd),
   765	    .boot_wr_gen_cmd_o      (boot_wr_gen_cmd),
   766	    .boot_wr_uni_cmd_o      (boot_wr_uni_cmd),
   767	    .accept_sw_cmds_pulse_o (accept_sw_cmds_pulse),
   768	    .main_sm_done_pulse_o   (main_sm_done_pulse),
   769	    .csrng_cmd_ack_i        (csrng_cmd_i.csrng_rsp_ack),
   770	    .capt_gencmd_fifo_cnt_o (capt_gencmd_fifo_cnt),
   771	    .send_gencmd_o          (send_gencmd),
   772	    .max_reqs_cnt_zero_i    (max_reqs_cnt_zero),
   773	    .capt_rescmd_fifo_cnt_o (capt_rescmd_fifo_cnt),
   774	    .send_rescmd_o          (send_rescmd),
   775	    .cmd_sent_i             (cmd_sent),
   776	    .auto_req_mode_busy_o   (auto_req_mode_busy),
   777	    .main_sm_state_o        (edn_main_sm_state),
   778	    .csrng_ack_err_i        (csrng_ack_err),
   779	    .reject_csrng_entropy_o (reject_csrng_entropy),
   780	    .local_escalate_i       (fatal_loc_events),
   781	    .main_sm_err_o          (edn_main_sm_err)
   782	  );
   783	
   784	
   785	  // Maximum requests counter for a generate command
   786	
   787	  // SEC_CM: CTR.REDUN
   788	  prim_count #(
   789	    .Width(RegWidth),
   790	    .ResetValue(edn_reg_pkg::MaxNumReqsBetweenReseedsResval)
   791	  ) u_prim_count_max_reqs_cntr (
   792	    .clk_i,
   793	    .rst_ni,
   794	    .clr_i(1'b0),
   795	    .set_i(max_reqs_cnt_load),
   796	    .set_cnt_i(max_reqs_between_reseed_bus),
   797	    .incr_en_i(1'b0),
   798	    .decr_en_i(send_gencmd && cmd_sent), // count down
   799	    .step_i(RegWidth'(1)),
   800	    .commit_i(1'b1),
   801	    .cnt_o(max_reqs_cnt),
   802	    .cnt_after_commit_o(),
   803	    .err_o(max_reqs_cnt_err)
   804	  );
   805	
   806	
   807	  assign max_reqs_cnt_load = (max_reqs_between_reseed_load || // sw initial load
   808	                              send_rescmd && cmd_sent ||      // runtime decrement
   809	                              main_sm_done_pulse);            // restore when auto mode done
   810	
   811	  assign max_reqs_cnt_zero = (max_reqs_cnt == '0);
   812	
   813	
   814	  assign cmd_fifo_cnt_d =
   815	         (!edn_enable_fo[CmdFifoCnt]) ? '0 :
   816	         (cmd_fifo_rst_fo[3] || main_sm_done_pulse) ? '0 :
   817	         capt_gencmd_fifo_cnt ? sfifo_gencmd_depth :
   818	         capt_rescmd_fifo_cnt ? sfifo_rescmd_depth :
   819	         (sfifo_gencmd_pop || sfifo_rescmd_pop) ? (cmd_fifo_cnt_q-1) :
   820	         cmd_fifo_cnt_q;
   821	
   822	  // Consider a reseed command as sent if all values have been popped from the queue once
   823	  // and the handshake with CSRNG happend for the last word.
   824	  assign cmd_sent = (cmd_fifo_cnt_q == RescmdFifoIdxWidth'(1)) &&
   825	                    (gencmd_handshake || rescmd_handshake);
   826	
   827	  // Track whether we're currently sending the command header of a hardware Reseed or Generate
   828	  // command.
   829	  assign cmd_hdr_busy_d =
   830	      capt_gencmd_fifo_cnt || capt_rescmd_fifo_cnt ? 1'b1 :
   831	      cs_hw_cmd_handshake                          ? 1'b0 : cmd_hdr_busy_q;
   832	
   833	  // SEC_CM: CONFIG.MUBI
   834	  mubi4_t mubi_boot_req_mode;
   835	  assign mubi_boot_req_mode = mubi4_t'(reg2hw.ctrl.boot_req_mode.q);
   836	  assign boot_req_mode_pfa = mubi4_test_invalid(mubi_boot_req_mode_fanout[0]);
   837	  assign hw2reg.recov_alert_sts.boot_req_mode_field_alert.de = boot_req_mode_pfa;
   838	  assign hw2reg.recov_alert_sts.boot_req_mode_field_alert.d  = boot_req_mode_pfa;
   839	
   840	  for (genvar i = 1; i < BootReqCopies; i = i+1) begin : gen_mubi_boot_copies
   841	    assign boot_req_mode_fo[i] = mubi4_test_true_strict(mubi_boot_req_mode_fanout[i]);
   842	  end : gen_mubi_boot_copies
   843	
   844	  prim_mubi4_sync #(
   845	    .NumCopies(BootReqCopies),
   846	    .AsyncOn(0)
   847	  ) u_prim_mubi4_sync_boot_req_mode (
   848	    .clk_i,
   849	    .rst_ni,
   850	    .mubi_i(mubi_boot_req_mode),
   851	    .mubi_o(mubi_boot_req_mode_fanout)
   852	  );
   853	
   854	
   855	  //--------------------------------------------
   856	  // packer arbitration
   857	  //--------------------------------------------
   858	
   859	  prim_arbiter_ppc #(
   860	    .EnDataPort(0),    // Ignore data port
   861	    .N(NumEndPoints),  // Number of request ports
   862	    .DW(1)  // Data width
   863	  ) u_prim_arbiter_ppc_packer_arb (
   864	    .clk_i(clk_i),
   865	    .rst_ni(rst_ni),
   866	    .req_chk_i(1'b1),
   867	    .req_i(packer_arb_req), // N number of reqs
   868	    .data_i('{default: 1'b0}),
   869	    .gnt_o(packer_arb_gnt), // N number of gnts
   870	    .idx_o(), //NC
   871	    .valid_o(packer_arb_valid),
   872	    .data_o(), // NC
   873	    .ready_i(packer_arb_ready)
   874	  );
   875	
   876	  for (genvar i = 0; i < NumEndPoints; i=i+1) begin : gen_arb
   877	    assign packer_arb_req[i] = !packer_ep_rvalid[i] && edn_i[i].edn_req;
   878	  end
   879	
   880	  //--------------------------------------------
   881	  // csrng interface packer
   882	  //--------------------------------------------
   883	
   884	  prim_packer_fifo #(
   885	     .InW(CSGenBitsWidth),
   886	     .OutW(CSGenBitsWidth),
   887	     .ClearOnRead(1'b0)
   888	  ) u_prim_packer_fifo_cs (
   889	    .clk_i      (clk_i),
   890	    .rst_ni     (rst_ni),
   891	    .clr_i      (packer_cs_clr),
   892	    .wvalid_i   (packer_cs_push),
   893	    .wdata_i    (packer_cs_wdata),
   894	    .wready_o   (packer_cs_wready),
   895	    .rvalid_o   (packer_cs_rvalid),
   896	    .rdata_o    (packer_cs_rdata),
   897	    .rready_i   (packer_cs_rready),
   898	    .depth_o    ()
   899	  );
   900	
   901	  assign packer_cs_clr = !edn_enable_fo[CsrngPackerClr];
   902	  assign packer_cs_push = csrng_cmd_i.genbits_valid && !reject_csrng_entropy &&
   903	                          !((csrng_cmd_i.csrng_rsp_sts != csrng_pkg::CMD_STS_SUCCESS) &&
   904	                              csrng_cmd_i.csrng_rsp_ack);
   905	  assign packer_cs_wdata = csrng_cmd_i.genbits_bus;
   906	  assign csrng_cmd_o.genbits_ready = packer_cs_wready && !reject_csrng_entropy;
   907	  assign packer_cs_rready = packer_arb_valid;
   908	  assign packer_arb_ready = packer_cs_rvalid;
   909	
   910	  assign csrng_fips_d =
   911	         !edn_enable_fo[CsrngFipsEn] ? 1'b0 :
   912	         (packer_cs_push && packer_cs_wready) ? csrng_cmd_i.genbits_fips :
   913	         csrng_fips_q;
   914	
   915	  //--------------------------------------------
   916	  // data path integrity check
   917	  // - a counter measure to software genbits bus tampering
   918	  // - checks to make sure repeated data sets off
   919	  //   an alert for sw to handle
   920	  //--------------------------------------------
   921	
   922	  // SEC_CM: CS_RDATA.BUS.CONSISTENCY
   923	
   924	  // capture a copy of the entropy data
   925	  assign cs_rdata_capt_vld = (packer_cs_rvalid && packer_cs_rready);
   926	
   927	  assign cs_rdata_capt_d = cs_rdata_capt_vld ? packer_cs_rdata[63:0] : cs_rdata_capt_q;
   928	
   929	  assign cs_rdata_capt_vld_d =
   930	         !edn_enable_fo[CsrngDataVld] ? 1'b0 :
   931	         cs_rdata_capt_vld ? 1'b1 :
   932	         cs_rdata_capt_vld_q;
   933	
   934	  // continuous compare of the entropy data
   935	  assign edn_bus_cmp_alert = cs_rdata_capt_vld && cs_rdata_capt_vld_q &&
   936	         (cs_rdata_capt_q == packer_cs_rdata[63:0]);
   937	
   938	  assign hw2reg.recov_alert_sts.edn_bus_cmp_alert.de = edn_bus_cmp_alert;
   939	  assign hw2reg.recov_alert_sts.edn_bus_cmp_alert.d  = edn_bus_cmp_alert;
   940	
   941	  //--------------------------------------------
   942	  // end point interface packers generation
   943	  //--------------------------------------------
   944	
   945	  for (genvar i = 0; i < NumEndPoints; i=i+1) begin : gen_ep_blk
   946	    prim_packer_fifo #(
   947	      .InW(CSGenBitsWidth),
   948	      .OutW(EndPointBusWidth),
   949	      .ClearOnRead(1'b0)
   950	    ) u_prim_packer_fifo_ep (
   951	      .clk_i      (clk_i),
   952	      .rst_ni     (rst_ni),
   953	      .clr_i      (packer_ep_clr[i]),
   954	      .wvalid_i   (packer_ep_push[i]),
   955	      .wdata_i    (packer_ep_wdata[i]),
   956	      .wready_o   (packer_ep_wready[i]),
   957	      .rvalid_o   (packer_ep_rvalid[i]),
   958	      .rdata_o    (packer_ep_rdata[i]),
   959	      .rready_i   (packer_ep_rready[i]),
   960	      .depth_o    ()
   961	    );
   962	
   963	    assign packer_ep_push[i] = packer_arb_valid && packer_ep_wready[i] && packer_arb_gnt[i];
   964	    assign packer_ep_wdata[i] = packer_cs_rdata;
   965	
   966	    // fips indication
   967	    assign edn_fips_d[i] = packer_ep_clr[i] ? 1'b0 :
   968	           (packer_ep_push[i] && packer_ep_wready[i]) ?  csrng_fips_q :
   969	           edn_fips_q[i];
   970	    assign edn_o[i].edn_fips = edn_fips_q[i];
   971	
   972	    // gate returned data
   973	    assign edn_o[i].edn_ack = packer_ep_ack[i];
   974	    assign edn_o[i].edn_bus = packer_ep_rdata[i];
   975	
   976	  // SEC_CM: ACK_SM.FSM.SPARSE
   977	    edn_ack_sm u_edn_ack_sm_ep (
   978	      .clk_i            (clk_i),
   979	      .rst_ni           (rst_ni),
   980	      .enable_i         (edn_enable_fo[AckFsmEn]),
   981	      .req_i            (edn_i[i].edn_req),
   982	      .ack_o            (packer_ep_ack[i]),
   983	      .fifo_not_empty_i (packer_ep_rvalid[i]),
   984	      .fifo_pop_o       (packer_ep_rready[i]),
   985	      .fifo_clr_o       (packer_ep_clr[i]),
   986	      .local_escalate_i (fatal_loc_events),
   987	      .ack_sm_err_o     (edn_ack_sm_err[i])
   988	    );
   989	
   990	  end
   991	
   992	  // state machine status
   993	  assign hw2reg.main_sm_state.de = 1'b1;
   994	  assign hw2reg.main_sm_state.d = edn_main_sm_state;
   995	
   996	  //--------------------------------------------
   997	  // Assertions
   998	  //--------------------------------------------
   999	  // Do not accept new genbits into the CSRNG interface genbits FIFO if we are in the alert state
  1000	  // due to a CSRNG status error response.
  1001	  `ASSERT(CsErrAcceptNoEntropy_A, reject_csrng_entropy |-> packer_cs_push == 0)
  1002	  // Do not issue new commands to the CSRNG if we are in the alert state due to a CSRNG status
  1003	  // error response. The only exception is if we need to hold the valid to complete a started
  1004	  // handshake.
  1005	  `ASSERT(CsErrIssueNoCommands_A, reject_csrng_entropy |->
  1006	      csrng_cmd_o.csrng_req_valid == 0 || cs_cmd_req_vld_hold_q == 1'b1)
  1007	
  1008	  //--------------------------------------------
  1009	  // unused signals
  1010	  //--------------------------------------------
  1011	
  1012	  assign unused_err_code_test_bit = (|err_code_test_bit[19:2]) || (|err_code_test_bit[27:22]);
  1013	
  1014	
  1015	endmodule

--- hw/ip/edn/rtl/edn_reg_top.sv ---
1d38ba2df49870e882102ece23b60222cfd8565e93912ef6a072d854e2ec7b27  /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv
     1	// Copyright lowRISC contributors (OpenTitan project).
     2	// Licensed under the Apache License, Version 2.0, see LICENSE for details.
     3	// SPDX-License-Identifier: Apache-2.0
     4	//
     5	// Register Top module auto-generated by `reggen`
     6	
     7	`include "prim_assert.sv"
     8	
     9	module edn_reg_top (
    10	  input clk_i,
    11	  input rst_ni,
    12	  input  tlul_pkg::tl_h2d_t tl_i,
    13	  output tlul_pkg::tl_d2h_t tl_o,
    14	  // To HW
    15	  output edn_reg_pkg::edn_reg2hw_t reg2hw, // Write
    16	  input  edn_reg_pkg::edn_hw2reg_t hw2reg, // Read
    17	
    18	  // Integrity check errors
    19	  output logic intg_err_o
    20	);
    21	
    22	  import edn_reg_pkg::* ;
    23	
    24	  localparam int AW = 7;
    25	  localparam int DW = 32;
    26	  localparam int DBW = DW/8;                    // Byte Width
    27	
    28	  // register signals
    29	  logic           reg_we;
    30	  logic           reg_re;
    31	  logic [AW-1:0]  reg_addr;
    32	  logic [DW-1:0]  reg_wdata;
    33	  logic [DBW-1:0] reg_be;
    34	  logic [DW-1:0]  reg_rdata;
    35	  logic           reg_error;
    36	
    37	  logic          addrmiss, wr_err;
    38	
    39	  logic [DW-1:0] reg_rdata_next;
    40	  logic reg_busy;
    41	
    42	  tlul_pkg::tl_h2d_t tl_reg_h2d;
    43	  tlul_pkg::tl_d2h_t tl_reg_d2h;
    44	
    45	
    46	  // incoming payload check
    47	  logic intg_err;
    48	  tlul_cmd_intg_chk u_chk (
    49	    .tl_i(tl_i),
    50	    .err_o(intg_err)
    51	  );
    52	
    53	  // also check for spurious write enables
    54	  logic reg_we_err;
    55	  logic [17:0] reg_we_check;
    56	  prim_reg_we_check #(
    57	    .OneHotWidth(18)
    58	  ) u_prim_reg_we_check (
    59	    .clk_i(clk_i),
    60	    .rst_ni(rst_ni),
    61	    .oh_i  (reg_we_check),
    62	    .en_i  (reg_we && !addrmiss),
    63	    .err_o (reg_we_err)
    64	  );
    65	
    66	  logic err_q;
    67	  always_ff @(posedge clk_i or negedge rst_ni) begin
    68	    if (!rst_ni) begin
    69	      err_q <= '0;
    70	    end else if (intg_err || reg_we_err) begin
    71	      err_q <= 1'b1;
    72	    end
    73	  end
    74	
    75	  // integrity error output is permanent and should be used for alert generation
    76	  // register errors are transactional
    77	  assign intg_err_o = err_q | intg_err | reg_we_err;
    78	
    79	  // outgoing integrity generation
    80	  tlul_pkg::tl_d2h_t tl_o_pre;
    81	  tlul_rsp_intg_gen #(
    82	    .EnableRspIntgGen(1),
    83	    .EnableDataIntgGen(1)
    84	  ) u_rsp_intg_gen (
    85	    .tl_i(tl_o_pre),
    86	    .tl_o(tl_o)
    87	  );
    88	
    89	  assign tl_reg_h2d = tl_i;
    90	  assign tl_o_pre   = tl_reg_d2h;
    91	
    92	  tlul_adapter_reg #(
    93	    .RegAw(AW),
    94	    .RegDw(DW),
    95	    .EnableDataIntgGen(0)
    96	  ) u_reg_if (
    97	    .clk_i  (clk_i),
    98	    .rst_ni (rst_ni),
    99	
   100	    .tl_i (tl_reg_h2d),
   101	    .tl_o (tl_reg_d2h),
   102	
   103	    .en_ifetch_i(prim_mubi_pkg::MuBi4False),
   104	    .intg_error_o(),
   105	
   106	    .we_o    (reg_we),
   107	    .re_o    (reg_re),
   108	    .addr_o  (reg_addr),
   109	    .wdata_o (reg_wdata),
   110	    .be_o    (reg_be),
   111	    .busy_i  (reg_busy),
   112	    .rdata_i (reg_rdata),
   113	    .error_i (reg_error)
   114	  );
   115	
   116	  // cdc oversampling signals
   117	
   118	  assign reg_rdata = reg_rdata_next ;
   119	  assign reg_error = addrmiss | wr_err | intg_err;
   120	
   121	  // Define SW related signals
   122	  // Format: <reg>_<field>_{wd|we|qs}
   123	  //        or <reg>_{wd|we|qs} if field == 1 or 0
   124	  logic intr_state_we;
   125	  logic intr_state_edn_cmd_req_done_qs;
   126	  logic intr_state_edn_cmd_req_done_wd;
   127	  logic intr_state_edn_fatal_err_qs;
   128	  logic intr_state_edn_fatal_err_wd;
   129	  logic intr_enable_we;
   130	  logic intr_enable_edn_cmd_req_done_qs;
   131	  logic intr_enable_edn_cmd_req_done_wd;
   132	  logic intr_enable_edn_fatal_err_qs;
   133	  logic intr_enable_edn_fatal_err_wd;
   134	  logic intr_test_we;
   135	  logic intr_test_edn_cmd_req_done_wd;
   136	  logic intr_test_edn_fatal_err_wd;
   137	  logic alert_test_we;
   138	  logic alert_test_recov_alert_wd;
   139	  logic alert_test_fatal_alert_wd;
   140	  logic regwen_we;
   141	  logic regwen_qs;
   142	  logic regwen_wd;
   143	  logic ctrl_we;
   144	  logic [3:0] ctrl_edn_enable_qs;
   145	  logic [3:0] ctrl_edn_enable_wd;
   146	  logic [3:0] ctrl_boot_req_mode_qs;
   147	  logic [3:0] ctrl_boot_req_mode_wd;
   148	  logic [3:0] ctrl_auto_req_mode_qs;
   149	  logic [3:0] ctrl_auto_req_mode_wd;
   150	  logic [3:0] ctrl_cmd_fifo_rst_qs;
   151	  logic [3:0] ctrl_cmd_fifo_rst_wd;
   152	  logic boot_ins_cmd_we;
   153	  logic [31:0] boot_ins_cmd_qs;
   154	  logic [31:0] boot_ins_cmd_wd;
   155	  logic boot_gen_cmd_we;
   156	  logic [31:0] boot_gen_cmd_qs;
   157	  logic [31:0] boot_gen_cmd_wd;
   158	  logic sw_cmd_req_we;
   159	  logic [31:0] sw_cmd_req_wd;
   160	  logic sw_cmd_sts_cmd_reg_rdy_qs;
   161	  logic sw_cmd_sts_cmd_rdy_qs;
   162	  logic sw_cmd_sts_cmd_ack_qs;
   163	  logic [2:0] sw_cmd_sts_cmd_sts_qs;
   164	  logic hw_cmd_sts_boot_mode_qs;
   165	  logic hw_cmd_sts_auto_mode_qs;
   166	  logic [3:0] hw_cmd_sts_cmd_type_qs;
   167	  logic hw_cmd_sts_cmd_ack_qs;
   168	  logic [2:0] hw_cmd_sts_cmd_sts_qs;
   169	  logic reseed_cmd_we;
   170	  logic [31:0] reseed_cmd_wd;
   171	  logic generate_cmd_we;
   172	  logic [31:0] generate_cmd_wd;
   173	  logic max_num_reqs_between_reseeds_we;
   174	  logic [31:0] max_num_reqs_between_reseeds_qs;
   175	  logic [31:0] max_num_reqs_between_reseeds_wd;
   176	  logic recov_alert_sts_we;
   177	  logic recov_alert_sts_edn_enable_field_alert_qs;
   178	  logic recov_alert_sts_edn_enable_field_alert_wd;
   179	  logic recov_alert_sts_boot_req_mode_field_alert_qs;
   180	  logic recov_alert_sts_boot_req_mode_field_alert_wd;
   181	  logic recov_alert_sts_auto_req_mode_field_alert_qs;
   182	  logic recov_alert_sts_auto_req_mode_field_alert_wd;
   183	  logic recov_alert_sts_cmd_fifo_rst_field_alert_qs;
   184	  logic recov_alert_sts_cmd_fifo_rst_field_alert_wd;
   185	  logic recov_alert_sts_edn_bus_cmp_alert_qs;
   186	  logic recov_alert_sts_edn_bus_cmp_alert_wd;
   187	  logic recov_alert_sts_csrng_ack_err_qs;
   188	  logic recov_alert_sts_csrng_ack_err_wd;
   189	  logic err_code_sfifo_rescmd_err_qs;
   190	  logic err_code_sfifo_gencmd_err_qs;
   191	  logic err_code_edn_ack_sm_err_qs;
   192	  logic err_code_edn_main_sm_err_qs;
   193	  logic err_code_edn_cntr_err_qs;
   194	  logic err_code_fifo_write_err_qs;
   195	  logic err_code_fifo_read_err_qs;
   196	  logic err_code_fifo_state_err_qs;
   197	  logic err_code_test_we;
   198	  logic [4:0] err_code_test_qs;
   199	  logic [4:0] err_code_test_wd;
   200	  logic [8:0] main_sm_state_qs;
   201	
   202	  // Register instances
   203	  // R[intr_state]: V(False)
   204	  //   F[edn_cmd_req_done]: 0:0
   205	  prim_subreg #(
   206	    .DW      (1),
   207	    .SwAccess(prim_subreg_pkg::SwAccessW1C),
   208	    .RESVAL  (1'h0),
   209	    .Mubi    (1'b0)
   210	  ) u_intr_state_edn_cmd_req_done (
   211	    .clk_i   (clk_i),
   212	    .rst_ni  (rst_ni),
   213	
   214	    // from register interface
   215	    .we     (intr_state_we),
   216	    .wd     (intr_state_edn_cmd_req_done_wd),
   217	
   218	    // from internal hardware
   219	    .de     (hw2reg.intr_state.edn_cmd_req_done.de),
   220	    .d      (hw2reg.intr_state.edn_cmd_req_done.d),
   221	
   222	    // to internal hardware
   223	    .qe     (),
   224	    .q      (reg2hw.intr_state.edn_cmd_req_done.q),
   225	    .ds     (),
   226	
   227	    // to register interface (read)
   228	    .qs     (intr_state_edn_cmd_req_done_qs)
   229	  );
   230	
   231	  //   F[edn_fatal_err]: 1:1
   232	  prim_subreg #(
   233	    .DW      (1),
   234	    .SwAccess(prim_subreg_pkg::SwAccessW1C),
   235	    .RESVAL  (1'h0),
   236	    .Mubi    (1'b0)
   237	  ) u_intr_state_edn_fatal_err (
   238	    .clk_i   (clk_i),
   239	    .rst_ni  (rst_ni),
   240	
   241	    // from register interface
   242	    .we     (intr_state_we),
   243	    .wd     (intr_state_edn_fatal_err_wd),
   244	
   245	    // from internal hardware
   246	    .de     (hw2reg.intr_state.edn_fatal_err.de),
   247	    .d      (hw2reg.intr_state.edn_fatal_err.d),
   248	
   249	    // to internal hardware
   250	    .qe     (),
   251	    .q      (reg2hw.intr_state.edn_fatal_err.q),
   252	    .ds     (),
   253	
   254	    // to register interface (read)
   255	    .qs     (intr_state_edn_fatal_err_qs)
   256	  );
   257	
   258	
   259	  // R[intr_enable]: V(False)
   260	  //   F[edn_cmd_req_done]: 0:0
   261	  prim_subreg #(
   262	    .DW      (1),
   263	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   264	    .RESVAL  (1'h0),
   265	    .Mubi    (1'b0)
   266	  ) u_intr_enable_edn_cmd_req_done (
   267	    .clk_i   (clk_i),
   268	    .rst_ni  (rst_ni),
   269	
   270	    // from register interface
   271	    .we     (intr_enable_we),
   272	    .wd     (intr_enable_edn_cmd_req_done_wd),
   273	
   274	    // from internal hardware
   275	    .de     (1'b0),
   276	    .d      ('0),
   277	
   278	    // to internal hardware
   279	    .qe     (),
   280	    .q      (reg2hw.intr_enable.edn_cmd_req_done.q),
   281	    .ds     (),
   282	
   283	    // to register interface (read)
   284	    .qs     (intr_enable_edn_cmd_req_done_qs)
   285	  );
   286	
   287	  //   F[edn_fatal_err]: 1:1
   288	  prim_subreg #(
   289	    .DW      (1),
   290	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   291	    .RESVAL  (1'h0),
   292	    .Mubi    (1'b0)
   293	  ) u_intr_enable_edn_fatal_err (
   294	    .clk_i   (clk_i),
   295	    .rst_ni  (rst_ni),
   296	
   297	    // from register interface
   298	    .we     (intr_enable_we),
   299	    .wd     (intr_enable_edn_fatal_err_wd),
   300	
   301	    // from internal hardware
   302	    .de     (1'b0),
   303	    .d      ('0),
   304	
   305	    // to internal hardware
   306	    .qe     (),
   307	    .q      (reg2hw.intr_enable.edn_fatal_err.q),
   308	    .ds     (),
   309	
   310	    // to register interface (read)
   311	    .qs     (intr_enable_edn_fatal_err_qs)
   312	  );
   313	
   314	
   315	  // R[intr_test]: V(True)
   316	  logic intr_test_qe;
   317	  logic [1:0] intr_test_flds_we;
   318	  assign intr_test_qe = &intr_test_flds_we;
   319	  //   F[edn_cmd_req_done]: 0:0
   320	  prim_subreg_ext #(
   321	    .DW    (1)
   322	  ) u_intr_test_edn_cmd_req_done (
   323	    .re     (1'b0),
   324	    .we     (intr_test_we),
   325	    .wd     (intr_test_edn_cmd_req_done_wd),
   326	    .d      ('0),
   327	    .qre    (),
   328	    .qe     (intr_test_flds_we[0]),
   329	    .q      (reg2hw.intr_test.edn_cmd_req_done.q),
   330	    .ds     (),
   331	    .qs     ()
   332	  );
   333	  assign reg2hw.intr_test.edn_cmd_req_done.qe = intr_test_qe;
   334	
   335	  //   F[edn_fatal_err]: 1:1
   336	  prim_subreg_ext #(
   337	    .DW    (1)
   338	  ) u_intr_test_edn_fatal_err (
   339	    .re     (1'b0),
   340	    .we     (intr_test_we),
   341	    .wd     (intr_test_edn_fatal_err_wd),
   342	    .d      ('0),
   343	    .qre    (),
   344	    .qe     (intr_test_flds_we[1]),
   345	    .q      (reg2hw.intr_test.edn_fatal_err.q),
   346	    .ds     (),
   347	    .qs     ()
   348	  );
   349	  assign reg2hw.intr_test.edn_fatal_err.qe = intr_test_qe;
   350	
   351	
   352	  // R[alert_test]: V(True)
   353	  logic alert_test_qe;
   354	  logic [1:0] alert_test_flds_we;
   355	  assign alert_test_qe = &alert_test_flds_we;
   356	  //   F[recov_alert]: 0:0
   357	  prim_subreg_ext #(
   358	    .DW    (1)
   359	  ) u_alert_test_recov_alert (
   360	    .re     (1'b0),
   361	    .we     (alert_test_we),
   362	    .wd     (alert_test_recov_alert_wd),
   363	    .d      ('0),
   364	    .qre    (),
   365	    .qe     (alert_test_flds_we[0]),
   366	    .q      (reg2hw.alert_test.recov_alert.q),
   367	    .ds     (),
   368	    .qs     ()
   369	  );
   370	  assign reg2hw.alert_test.recov_alert.qe = alert_test_qe;
   371	
   372	  //   F[fatal_alert]: 1:1
   373	  prim_subreg_ext #(
   374	    .DW    (1)
   375	  ) u_alert_test_fatal_alert (
   376	    .re     (1'b0),
   377	    .we     (alert_test_we),
   378	    .wd     (alert_test_fatal_alert_wd),
   379	    .d      ('0),
   380	    .qre    (),
   381	    .qe     (alert_test_flds_we[1]),
   382	    .q      (reg2hw.alert_test.fatal_alert.q),
   383	    .ds     (),
   384	    .qs     ()
   385	  );
   386	  assign reg2hw.alert_test.fatal_alert.qe = alert_test_qe;
   387	
   388	
   389	  // R[regwen]: V(False)
   390	  prim_subreg #(
   391	    .DW      (1),
   392	    .SwAccess(prim_subreg_pkg::SwAccessW0C),
   393	    .RESVAL  (1'h1),
   394	    .Mubi    (1'b0)
   395	  ) u_regwen (
   396	    .clk_i   (clk_i),
   397	    .rst_ni  (rst_ni),
   398	
   399	    // from register interface
   400	    .we     (regwen_we),
   401	    .wd     (regwen_wd),
   402	
   403	    // from internal hardware
   404	    .de     (1'b0),
   405	    .d      ('0),
   406	
   407	    // to internal hardware
   408	    .qe     (),
   409	    .q      (),
   410	    .ds     (),
   411	
   412	    // to register interface (read)
   413	    .qs     (regwen_qs)
   414	  );
   415	
   416	
   417	  // R[ctrl]: V(False)
   418	  // Create REGWEN-gated WE signal
   419	  logic ctrl_gated_we;
   420	  assign ctrl_gated_we = ctrl_we & regwen_qs;
   421	  //   F[edn_enable]: 3:0
   422	  prim_subreg #(
   423	    .DW      (4),
   424	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   425	    .RESVAL  (4'h9),
   426	    .Mubi    (1'b1)
   427	  ) u_ctrl_edn_enable (
   428	    .clk_i   (clk_i),
   429	    .rst_ni  (rst_ni),
   430	
   431	    // from register interface
   432	    .we     (ctrl_gated_we),
   433	    .wd     (ctrl_edn_enable_wd),
   434	
   435	    // from internal hardware
   436	    .de     (1'b0),
   437	    .d      ('0),
   438	
   439	    // to internal hardware
   440	    .qe     (),
   441	    .q      (reg2hw.ctrl.edn_enable.q),
   442	    .ds     (),
   443	
   444	    // to register interface (read)
   445	    .qs     (ctrl_edn_enable_qs)
   446	  );
   447	
   448	  //   F[boot_req_mode]: 7:4
   449	  prim_subreg #(
   450	    .DW      (4),
   451	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   452	    .RESVAL  (4'h9),
   453	    .Mubi    (1'b1)
   454	  ) u_ctrl_boot_req_mode (
   455	    .clk_i   (clk_i),
   456	    .rst_ni  (rst_ni),
   457	
   458	    // from register interface
   459	    .we     (ctrl_gated_we),
   460	    .wd     (ctrl_boot_req_mode_wd),
   461	
   462	    // from internal hardware
   463	    .de     (1'b0),
   464	    .d      ('0),
   465	
   466	    // to internal hardware
   467	    .qe     (),
   468	    .q      (reg2hw.ctrl.boot_req_mode.q),
   469	    .ds     (),
   470	
   471	    // to register interface (read)
   472	    .qs     (ctrl_boot_req_mode_qs)
   473	  );
   474	
   475	  //   F[auto_req_mode]: 11:8
   476	  prim_subreg #(
   477	    .DW      (4),
   478	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   479	    .RESVAL  (4'h9),
   480	    .Mubi    (1'b1)
   481	  ) u_ctrl_auto_req_mode (
   482	    .clk_i   (clk_i),
   483	    .rst_ni  (rst_ni),
   484	
   485	    // from register interface
   486	    .we     (ctrl_gated_we),
   487	    .wd     (ctrl_auto_req_mode_wd),
   488	
   489	    // from internal hardware
   490	    .de     (1'b0),
   491	    .d      ('0),
   492	
   493	    // to internal hardware
   494	    .qe     (),
   495	    .q      (reg2hw.ctrl.auto_req_mode.q),
   496	    .ds     (),
   497	
   498	    // to register interface (read)
   499	    .qs     (ctrl_auto_req_mode_qs)
   500	  );
   501	
   502	  //   F[cmd_fifo_rst]: 15:12
   503	  prim_subreg #(
   504	    .DW      (4),
   505	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   506	    .RESVAL  (4'h9),
   507	    .Mubi    (1'b1)
   508	  ) u_ctrl_cmd_fifo_rst (
   509	    .clk_i   (clk_i),
   510	    .rst_ni  (rst_ni),
   511	
   512	    // from register interface
   513	    .we     (ctrl_gated_we),
   514	    .wd     (ctrl_cmd_fifo_rst_wd),
   515	
   516	    // from internal hardware
   517	    .de     (1'b0),
   518	    .d      ('0),
   519	
   520	    // to internal hardware
   521	    .qe     (),
   522	    .q      (reg2hw.ctrl.cmd_fifo_rst.q),
   523	    .ds     (),
   524	
   525	    // to register interface (read)
   526	    .qs     (ctrl_cmd_fifo_rst_qs)
   527	  );
   528	
   529	
   530	  // R[boot_ins_cmd]: V(False)
   531	  prim_subreg #(
   532	    .DW      (32),
   533	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   534	    .RESVAL  (32'h901),
   535	    .Mubi    (1'b0)
   536	  ) u_boot_ins_cmd (
   537	    .clk_i   (clk_i),
   538	    .rst_ni  (rst_ni),
   539	
   540	    // from register interface
   541	    .we     (boot_ins_cmd_we),
   542	    .wd     (boot_ins_cmd_wd),
   543	
   544	    // from internal hardware
   545	    .de     (1'b0),
   546	    .d      ('0),
   547	
   548	    // to internal hardware
   549	    .qe     (),
   550	    .q      (reg2hw.boot_ins_cmd.q),
   551	    .ds     (),
   552	
   553	    // to register interface (read)
   554	    .qs     (boot_ins_cmd_qs)
   555	  );
   556	
   557	
   558	  // R[boot_gen_cmd]: V(False)
   559	  prim_subreg #(
   560	    .DW      (32),
   561	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   562	    .RESVAL  (32'hfff003),
   563	    .Mubi    (1'b0)
   564	  ) u_boot_gen_cmd (
   565	    .clk_i   (clk_i),
   566	    .rst_ni  (rst_ni),
   567	
   568	    // from register interface
   569	    .we     (boot_gen_cmd_we),
   570	    .wd     (boot_gen_cmd_wd),
   571	
   572	    // from internal hardware
   573	    .de     (1'b0),
   574	    .d      ('0),
   575	
   576	    // to internal hardware
   577	    .qe     (),
   578	    .q      (reg2hw.boot_gen_cmd.q),
   579	    .ds     (),
   580	
   581	    // to register interface (read)
   582	    .qs     (boot_gen_cmd_qs)
   583	  );
   584	
   585	
   586	  // R[sw_cmd_req]: V(True)
   587	  logic sw_cmd_req_qe;
   588	  logic [0:0] sw_cmd_req_flds_we;
   589	  assign sw_cmd_req_qe = &sw_cmd_req_flds_we;
   590	  prim_subreg_ext #(
   591	    .DW    (32)
   592	  ) u_sw_cmd_req (
   593	    .re     (1'b0),
   594	    .we     (sw_cmd_req_we),
   595	    .wd     (sw_cmd_req_wd),
   596	    .d      ('0),
   597	    .qre    (),
   598	    .qe     (sw_cmd_req_flds_we[0]),
   599	    .q      (reg2hw.sw_cmd_req.q),
   600	    .ds     (),
   601	    .qs     ()
   602	  );
   603	  assign reg2hw.sw_cmd_req.qe = sw_cmd_req_qe;
   604	
   605	
   606	  // R[sw_cmd_sts]: V(False)
   607	  //   F[cmd_reg_rdy]: 0:0
   608	  prim_subreg #(
   609	    .DW      (1),
   610	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   611	    .RESVAL  (1'h0),
   612	    .Mubi    (1'b0)
   613	  ) u_sw_cmd_sts_cmd_reg_rdy (
   614	    .clk_i   (clk_i),
   615	    .rst_ni  (rst_ni),
   616	
   617	    // from register interface
   618	    .we     (1'b0),
   619	    .wd     ('0),
   620	
   621	    // from internal hardware
   622	    .de     (hw2reg.sw_cmd_sts.cmd_reg_rdy.de),
   623	    .d      (hw2reg.sw_cmd_sts.cmd_reg_rdy.d),
   624	
   625	    // to internal hardware
   626	    .qe     (),
   627	    .q      (),
   628	    .ds     (),
   629	
   630	    // to register interface (read)
   631	    .qs     (sw_cmd_sts_cmd_reg_rdy_qs)
   632	  );
   633	
   634	  //   F[cmd_rdy]: 1:1
   635	  prim_subreg #(
   636	    .DW      (1),
   637	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   638	    .RESVAL  (1'h0),
   639	    .Mubi    (1'b0)
   640	  ) u_sw_cmd_sts_cmd_rdy (
   641	    .clk_i   (clk_i),
   642	    .rst_ni  (rst_ni),
   643	
   644	    // from register interface
   645	    .we     (1'b0),
   646	    .wd     ('0),
   647	
   648	    // from internal hardware
   649	    .de     (hw2reg.sw_cmd_sts.cmd_rdy.de),
   650	    .d      (hw2reg.sw_cmd_sts.cmd_rdy.d),
   651	
   652	    // to internal hardware
   653	    .qe     (),
   654	    .q      (),
   655	    .ds     (),
   656	
   657	    // to register interface (read)
   658	    .qs     (sw_cmd_sts_cmd_rdy_qs)
   659	  );
   660	
   661	  //   F[cmd_ack]: 2:2
   662	  prim_subreg #(
   663	    .DW      (1),
   664	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   665	    .RESVAL  (1'h0),
   666	    .Mubi    (1'b0)
   667	  ) u_sw_cmd_sts_cmd_ack (
   668	    .clk_i   (clk_i),
   669	    .rst_ni  (rst_ni),
   670	
   671	    // from register interface
   672	    .we     (1'b0),
   673	    .wd     ('0),
   674	
   675	    // from internal hardware
   676	    .de     (hw2reg.sw_cmd_sts.cmd_ack.de),
   677	    .d      (hw2reg.sw_cmd_sts.cmd_ack.d),
   678	
   679	    // to internal hardware
   680	    .qe     (),
   681	    .q      (),
   682	    .ds     (),
   683	
   684	    // to register interface (read)
   685	    .qs     (sw_cmd_sts_cmd_ack_qs)
   686	  );
   687	
   688	  //   F[cmd_sts]: 5:3
   689	  prim_subreg #(
   690	    .DW      (3),
   691	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   692	    .RESVAL  (3'h0),
   693	    .Mubi    (1'b0)
   694	  ) u_sw_cmd_sts_cmd_sts (
   695	    .clk_i   (clk_i),
   696	    .rst_ni  (rst_ni),
   697	
   698	    // from register interface
   699	    .we     (1'b0),
   700	    .wd     ('0),
   701	
   702	    // from internal hardware
   703	    .de     (hw2reg.sw_cmd_sts.cmd_sts.de),
   704	    .d      (hw2reg.sw_cmd_sts.cmd_sts.d),
   705	
   706	    // to internal hardware
   707	    .qe     (),
   708	    .q      (),
   709	    .ds     (),
   710	
   711	    // to register interface (read)
   712	    .qs     (sw_cmd_sts_cmd_sts_qs)
   713	  );
   714	
   715	
   716	  // R[hw_cmd_sts]: V(False)
   717	  //   F[boot_mode]: 0:0
   718	  prim_subreg #(
   719	    .DW      (1),
   720	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   721	    .RESVAL  (1'h0),
   722	    .Mubi    (1'b0)
   723	  ) u_hw_cmd_sts_boot_mode (
   724	    .clk_i   (clk_i),
   725	    .rst_ni  (rst_ni),
   726	
   727	    // from register interface
   728	    .we     (1'b0),
   729	    .wd     ('0),
   730	
   731	    // from internal hardware
   732	    .de     (hw2reg.hw_cmd_sts.boot_mode.de),
   733	    .d      (hw2reg.hw_cmd_sts.boot_mode.d),
   734	
   735	    // to internal hardware
   736	    .qe     (),
   737	    .q      (),
   738	    .ds     (),
   739	
   740	    // to register interface (read)
   741	    .qs     (hw_cmd_sts_boot_mode_qs)
   742	  );
   743	
   744	  //   F[auto_mode]: 1:1
   745	  prim_subreg #(
   746	    .DW      (1),
   747	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   748	    .RESVAL  (1'h0),
   749	    .Mubi    (1'b0)
   750	  ) u_hw_cmd_sts_auto_mode (
   751	    .clk_i   (clk_i),
   752	    .rst_ni  (rst_ni),
   753	
   754	    // from register interface
   755	    .we     (1'b0),
   756	    .wd     ('0),
   757	
   758	    // from internal hardware
   759	    .de     (hw2reg.hw_cmd_sts.auto_mode.de),
   760	    .d      (hw2reg.hw_cmd_sts.auto_mode.d),
   761	
   762	    // to internal hardware
   763	    .qe     (),
   764	    .q      (),
   765	    .ds     (),
   766	
   767	    // to register interface (read)
   768	    .qs     (hw_cmd_sts_auto_mode_qs)
   769	  );
   770	
   771	  //   F[cmd_type]: 5:2
   772	  prim_subreg #(
   773	    .DW      (4),
   774	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   775	    .RESVAL  (4'h0),
   776	    .Mubi    (1'b0)
   777	  ) u_hw_cmd_sts_cmd_type (
   778	    .clk_i   (clk_i),
   779	    .rst_ni  (rst_ni),
   780	
   781	    // from register interface
   782	    .we     (1'b0),
   783	    .wd     ('0),
   784	
   785	    // from internal hardware
   786	    .de     (hw2reg.hw_cmd_sts.cmd_type.de),
   787	    .d      (hw2reg.hw_cmd_sts.cmd_type.d),
   788	
   789	    // to internal hardware
   790	    .qe     (),
   791	    .q      (),
   792	    .ds     (),
   793	
   794	    // to register interface (read)
   795	    .qs     (hw_cmd_sts_cmd_type_qs)
   796	  );
   797	
   798	  //   F[cmd_ack]: 6:6
   799	  prim_subreg #(
   800	    .DW      (1),
   801	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   802	    .RESVAL  (1'h0),
   803	    .Mubi    (1'b0)
   804	  ) u_hw_cmd_sts_cmd_ack (
   805	    .clk_i   (clk_i),
   806	    .rst_ni  (rst_ni),
   807	
   808	    // from register interface
   809	    .we     (1'b0),
   810	    .wd     ('0),
   811	
   812	    // from internal hardware
   813	    .de     (hw2reg.hw_cmd_sts.cmd_ack.de),
   814	    .d      (hw2reg.hw_cmd_sts.cmd_ack.d),
   815	
   816	    // to internal hardware
   817	    .qe     (),
   818	    .q      (),
   819	    .ds     (),
   820	
   821	    // to register interface (read)
   822	    .qs     (hw_cmd_sts_cmd_ack_qs)
   823	  );
   824	
   825	  //   F[cmd_sts]: 9:7
   826	  prim_subreg #(
   827	    .DW      (3),
   828	    .SwAccess(prim_subreg_pkg::SwAccessRO),
   829	    .RESVAL  (3'h0),
   830	    .Mubi    (1'b0)
   831	  ) u_hw_cmd_sts_cmd_sts (
   832	    .clk_i   (clk_i),
   833	    .rst_ni  (rst_ni),
   834	
   835	    // from register interface
   836	    .we     (1'b0),
   837	    .wd     ('0),
   838	
   839	    // from internal hardware
   840	    .de     (hw2reg.hw_cmd_sts.cmd_sts.de),
   841	    .d      (hw2reg.hw_cmd_sts.cmd_sts.d),
   842	
   843	    // to internal hardware
   844	    .qe     (),
   845	    .q      (),
   846	    .ds     (),
   847	
   848	    // to register interface (read)
   849	    .qs     (hw_cmd_sts_cmd_sts_qs)
   850	  );
   851	
   852	
   853	  // R[reseed_cmd]: V(True)
   854	  logic reseed_cmd_qe;
   855	  logic [0:0] reseed_cmd_flds_we;
   856	  assign reseed_cmd_qe = &reseed_cmd_flds_we;
   857	  prim_subreg_ext #(
   858	    .DW    (32)
   859	  ) u_reseed_cmd (
   860	    .re     (1'b0),
   861	    .we     (reseed_cmd_we),
   862	    .wd     (reseed_cmd_wd),
   863	    .d      ('0),
   864	    .qre    (),
   865	    .qe     (reseed_cmd_flds_we[0]),
   866	    .q      (reg2hw.reseed_cmd.q),
   867	    .ds     (),
   868	    .qs     ()
   869	  );
   870	  assign reg2hw.reseed_cmd.qe = reseed_cmd_qe;
   871	
   872	
   873	  // R[generate_cmd]: V(True)
   874	  logic generate_cmd_qe;
   875	  logic [0:0] generate_cmd_flds_we;
   876	  assign generate_cmd_qe = &generate_cmd_flds_we;
   877	  prim_subreg_ext #(
   878	    .DW    (32)
   879	  ) u_generate_cmd (
   880	    .re     (1'b0),
   881	    .we     (generate_cmd_we),
   882	    .wd     (generate_cmd_wd),
   883	    .d      ('0),
   884	    .qre    (),
   885	    .qe     (generate_cmd_flds_we[0]),
   886	    .q      (reg2hw.generate_cmd.q),
   887	    .ds     (),
   888	    .qs     ()
   889	  );
   890	  assign reg2hw.generate_cmd.qe = generate_cmd_qe;
   891	
   892	
   893	  // R[max_num_reqs_between_reseeds]: V(False)
   894	  logic max_num_reqs_between_reseeds_qe;
   895	  logic [0:0] max_num_reqs_between_reseeds_flds_we;
   896	  prim_flop #(
   897	    .Width(1),
   898	    .ResetValue(0)
   899	  ) u_max_num_reqs_between_reseeds0_qe (
   900	    .clk_i(clk_i),
   901	    .rst_ni(rst_ni),
   902	    .d_i(&max_num_reqs_between_reseeds_flds_we),
   903	    .q_o(max_num_reqs_between_reseeds_qe)
   904	  );
   905	  prim_subreg #(
   906	    .DW      (32),
   907	    .SwAccess(prim_subreg_pkg::SwAccessRW),
   908	    .RESVAL  (32'h0),
   909	    .Mubi    (1'b0)
   910	  ) u_max_num_reqs_between_reseeds (
   911	    .clk_i   (clk_i),
   912	    .rst_ni  (rst_ni),
   913	
   914	    // from register interface
   915	    .we     (max_num_reqs_between_reseeds_we),
   916	    .wd     (max_num_reqs_between_reseeds_wd),
   917	
   918	    // from internal hardware
   919	    .de     (1'b0),
   920	    .d      ('0),
   921	
   922	    // to internal hardware
   923	    .qe     (max_num_reqs_between_reseeds_flds_we[0]),
   924	    .q      (reg2hw.max_num_reqs_between_reseeds.q),
   925	    .ds     (),
   926	
   927	    // to register interface (read)
   928	    .qs     (max_num_reqs_between_reseeds_qs)
   929	  );
   930	  assign reg2hw.max_num_reqs_between_reseeds.qe = max_num_reqs_between_reseeds_qe;
   931	
   932	
   933	  // R[recov_alert_sts]: V(False)
   934	  //   F[edn_enable_field_alert]: 0:0
   935	  prim_subreg #(
   936	    .DW      (1),
   937	    .SwAccess(prim_subreg_pkg::SwAccessW0C),
   938	    .RESVAL  (1'h0),
   939	    .Mubi    (1'b0)
   940	  ) u_recov_alert_sts_edn_enable_field_alert (
   941	    .clk_i   (clk_i),
   942	    .rst_ni  (rst_ni),
   943	
   944	    // from register interface
   945	    .we     (recov_alert_sts_we),
   946	    .wd     (recov_alert_sts_edn_enable_field_alert_wd),
   947	
   948	    // from internal hardware
   949	    .de     (hw2reg.recov_alert_sts.edn_enable_field_alert.de),
   950	    .d      (hw2reg.recov_alert_sts.edn_enable_field_alert.d),
   951	
   952	    // to internal hardware
   953	    .qe     (),
   954	    .q      (),
   955	    .ds     (),
   956	
   957	    // to register interface (read)
   958	    .qs     (recov_alert_sts_edn_enable_field_alert_qs)
   959	  );
   960	
   961	  //   F[boot_req_mode_field_alert]: 1:1
   962	  prim_subreg #(
   963	    .DW      (1),
   964	    .SwAccess(prim_subreg_pkg::SwAccessW0C),
   965	    .RESVAL  (1'h0),
   966	    .Mubi    (1'b0)
   967	  ) u_recov_alert_sts_boot_req_mode_field_alert (
   968	    .clk_i   (clk_i),
   969	    .rst_ni  (rst_ni),
   970	
   971	    // from register interface
   972	    .we     (recov_alert_sts_we),
   973	    .wd     (recov_alert_sts_boot_req_mode_field_alert_wd),
   974	
   975	    // from internal hardware
   976	    .de     (hw2reg.recov_alert_sts.boot_req_mode_field_alert.de),
   977	    .d      (hw2reg.recov_alert_sts.boot_req_mode_field_alert.d),
   978	
   979	    // to internal hardware
   980	    .qe     (),
   981	    .q      (),
   982	    .ds     (),
   983	
   984	    // to register interface (read)
   985	    .qs     (recov_alert_sts_boot_req_mode_field_alert_qs)
   986	  );
   987	
   988	  //   F[auto_req_mode_field_alert]: 2:2
   989	  prim_subreg #(
   990	    .DW      (1),
   991	    .SwAccess(prim_subreg_pkg::SwAccessW0C),
   992	    .RESVAL  (1'h0),
   993	    .Mubi    (1'b0)
   994	  ) u_recov_alert_sts_auto_req_mode_field_alert (
   995	    .clk_i   (clk_i),
   996	    .rst_ni  (rst_ni),
   997	
   998	    // from register interface
   999	    .we     (recov_alert_sts_we),
  1000	    .wd     (recov_alert_sts_auto_req_mode_field_alert_wd),
  1001	
  1002	    // from internal hardware
  1003	    .de     (hw2reg.recov_alert_sts.auto_req_mode_field_alert.de),
  1004	    .d      (hw2reg.recov_alert_sts.auto_req_mode_field_alert.d),
  1005	
  1006	    // to internal hardware
  1007	    .qe     (),
  1008	    .q      (),
  1009	    .ds     (),
  1010	
  1011	    // to register interface (read)
  1012	    .qs     (recov_alert_sts_auto_req_mode_field_alert_qs)
  1013	  );
  1014	
  1015	  //   F[cmd_fifo_rst_field_alert]: 3:3
  1016	  prim_subreg #(
  1017	    .DW      (1),
  1018	    .SwAccess(prim_subreg_pkg::SwAccessW0C),
  1019	    .RESVAL  (1'h0),
  1020	    .Mubi    (1'b0)
  1021	  ) u_recov_alert_sts_cmd_fifo_rst_field_alert (
  1022	    .clk_i   (clk_i),
  1023	    .rst_ni  (rst_ni),
  1024	
  1025	    // from register interface
  1026	    .we     (recov_alert_sts_we),
  1027	    .wd     (recov_alert_sts_cmd_fifo_rst_field_alert_wd),
  1028	
  1029	    // from internal hardware
  1030	    .de     (hw2reg.recov_alert_sts.cmd_fifo_rst_field_alert.de),
  1031	    .d      (hw2reg.recov_alert_sts.cmd_fifo_rst_field_alert.d),
  1032	
  1033	    // to internal hardware
  1034	    .qe     (),
  1035	    .q      (),
  1036	    .ds     (),
  1037	
  1038	    // to register interface (read)
  1039	    .qs     (recov_alert_sts_cmd_fifo_rst_field_alert_qs)
  1040	  );
  1041	
  1042	  //   F[edn_bus_cmp_alert]: 12:12
  1043	  prim_subreg #(
  1044	    .DW      (1),
  1045	    .SwAccess(prim_subreg_pkg::SwAccessW0C),
  1046	    .RESVAL  (1'h0),
  1047	    .Mubi    (1'b0)
  1048	  ) u_recov_alert_sts_edn_bus_cmp_alert (
  1049	    .clk_i   (clk_i),
  1050	    .rst_ni  (rst_ni),
  1051	
  1052	    // from register interface
  1053	    .we     (recov_alert_sts_we),
  1054	    .wd     (recov_alert_sts_edn_bus_cmp_alert_wd),
  1055	
  1056	    // from internal hardware
  1057	    .de     (hw2reg.recov_alert_sts.edn_bus_cmp_alert.de),
  1058	    .d      (hw2reg.recov_alert_sts.edn_bus_cmp_alert.d),
  1059	
  1060	    // to internal hardware
  1061	    .qe     (),
  1062	    .q      (),
  1063	    .ds     (),
  1064	
  1065	    // to register interface (read)
  1066	    .qs     (recov_alert_sts_edn_bus_cmp_alert_qs)
  1067	  );
  1068	
  1069	  //   F[csrng_ack_err]: 13:13
  1070	  prim_subreg #(
  1071	    .DW      (1),
  1072	    .SwAccess(prim_subreg_pkg::SwAccessW0C),
  1073	    .RESVAL  (1'h0),
  1074	    .Mubi    (1'b0)
  1075	  ) u_recov_alert_sts_csrng_ack_err (
  1076	    .clk_i   (clk_i),
  1077	    .rst_ni  (rst_ni),
  1078	
  1079	    // from register interface
  1080	    .we     (recov_alert_sts_we),
  1081	    .wd     (recov_alert_sts_csrng_ack_err_wd),
  1082	
  1083	    // from internal hardware
  1084	    .de     (hw2reg.recov_alert_sts.csrng_ack_err.de),
  1085	    .d      (hw2reg.recov_alert_sts.csrng_ack_err.d),
  1086	
  1087	    // to internal hardware
  1088	    .qe     (),
  1089	    .q      (),
  1090	    .ds     (),
  1091	
  1092	    // to register interface (read)
  1093	    .qs     (recov_alert_sts_csrng_ack_err_qs)
  1094	  );
  1095	
  1096	
  1097	  // R[err_code]: V(False)
  1098	  //   F[sfifo_rescmd_err]: 0:0
  1099	  prim_subreg #(
  1100	    .DW      (1),
  1101	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1102	    .RESVAL  (1'h0),
  1103	    .Mubi    (1'b0)
  1104	  ) u_err_code_sfifo_rescmd_err (
  1105	    .clk_i   (clk_i),
  1106	    .rst_ni  (rst_ni),
  1107	
  1108	    // from register interface
  1109	    .we     (1'b0),
  1110	    .wd     ('0),
  1111	
  1112	    // from internal hardware
  1113	    .de     (hw2reg.err_code.sfifo_rescmd_err.de),
  1114	    .d      (hw2reg.err_code.sfifo_rescmd_err.d),
  1115	
  1116	    // to internal hardware
  1117	    .qe     (),
  1118	    .q      (),
  1119	    .ds     (),
  1120	
  1121	    // to register interface (read)
  1122	    .qs     (err_code_sfifo_rescmd_err_qs)
  1123	  );
  1124	
  1125	  //   F[sfifo_gencmd_err]: 1:1
  1126	  prim_subreg #(
  1127	    .DW      (1),
  1128	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1129	    .RESVAL  (1'h0),
  1130	    .Mubi    (1'b0)
  1131	  ) u_err_code_sfifo_gencmd_err (
  1132	    .clk_i   (clk_i),
  1133	    .rst_ni  (rst_ni),
  1134	
  1135	    // from register interface
  1136	    .we     (1'b0),
  1137	    .wd     ('0),
  1138	
  1139	    // from internal hardware
  1140	    .de     (hw2reg.err_code.sfifo_gencmd_err.de),
  1141	    .d      (hw2reg.err_code.sfifo_gencmd_err.d),
  1142	
  1143	    // to internal hardware
  1144	    .qe     (),
  1145	    .q      (),
  1146	    .ds     (),
  1147	
  1148	    // to register interface (read)
  1149	    .qs     (err_code_sfifo_gencmd_err_qs)
  1150	  );
  1151	
  1152	  //   F[edn_ack_sm_err]: 20:20
  1153	  prim_subreg #(
  1154	    .DW      (1),
  1155	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1156	    .RESVAL  (1'h0),
  1157	    .Mubi    (1'b0)
  1158	  ) u_err_code_edn_ack_sm_err (
  1159	    .clk_i   (clk_i),
  1160	    .rst_ni  (rst_ni),
  1161	
  1162	    // from register interface
  1163	    .we     (1'b0),
  1164	    .wd     ('0),
  1165	
  1166	    // from internal hardware
  1167	    .de     (hw2reg.err_code.edn_ack_sm_err.de),
  1168	    .d      (hw2reg.err_code.edn_ack_sm_err.d),
  1169	
  1170	    // to internal hardware
  1171	    .qe     (),
  1172	    .q      (),
  1173	    .ds     (),
  1174	
  1175	    // to register interface (read)
  1176	    .qs     (err_code_edn_ack_sm_err_qs)
  1177	  );
  1178	
  1179	  //   F[edn_main_sm_err]: 21:21
  1180	  prim_subreg #(
  1181	    .DW      (1),
  1182	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1183	    .RESVAL  (1'h0),
  1184	    .Mubi    (1'b0)
  1185	  ) u_err_code_edn_main_sm_err (
  1186	    .clk_i   (clk_i),
  1187	    .rst_ni  (rst_ni),
  1188	
  1189	    // from register interface
  1190	    .we     (1'b0),
  1191	    .wd     ('0),
  1192	
  1193	    // from internal hardware
  1194	    .de     (hw2reg.err_code.edn_main_sm_err.de),
  1195	    .d      (hw2reg.err_code.edn_main_sm_err.d),
  1196	
  1197	    // to internal hardware
  1198	    .qe     (),
  1199	    .q      (),
  1200	    .ds     (),
  1201	
  1202	    // to register interface (read)
  1203	    .qs     (err_code_edn_main_sm_err_qs)
  1204	  );
  1205	
  1206	  //   F[edn_cntr_err]: 22:22
  1207	  prim_subreg #(
  1208	    .DW      (1),
  1209	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1210	    .RESVAL  (1'h0),
  1211	    .Mubi    (1'b0)
  1212	  ) u_err_code_edn_cntr_err (
  1213	    .clk_i   (clk_i),
  1214	    .rst_ni  (rst_ni),
  1215	
  1216	    // from register interface
  1217	    .we     (1'b0),
  1218	    .wd     ('0),
  1219	
  1220	    // from internal hardware
  1221	    .de     (hw2reg.err_code.edn_cntr_err.de),
  1222	    .d      (hw2reg.err_code.edn_cntr_err.d),
  1223	
  1224	    // to internal hardware
  1225	    .qe     (),
  1226	    .q      (),
  1227	    .ds     (),
  1228	
  1229	    // to register interface (read)
  1230	    .qs     (err_code_edn_cntr_err_qs)
  1231	  );
  1232	
  1233	  //   F[fifo_write_err]: 28:28
  1234	  prim_subreg #(
  1235	    .DW      (1),
  1236	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1237	    .RESVAL  (1'h0),
  1238	    .Mubi    (1'b0)
  1239	  ) u_err_code_fifo_write_err (
  1240	    .clk_i   (clk_i),
  1241	    .rst_ni  (rst_ni),
  1242	
  1243	    // from register interface
  1244	    .we     (1'b0),
  1245	    .wd     ('0),
  1246	
  1247	    // from internal hardware
  1248	    .de     (hw2reg.err_code.fifo_write_err.de),
  1249	    .d      (hw2reg.err_code.fifo_write_err.d),
  1250	
  1251	    // to internal hardware
  1252	    .qe     (),
  1253	    .q      (),
  1254	    .ds     (),
  1255	
  1256	    // to register interface (read)
  1257	    .qs     (err_code_fifo_write_err_qs)
  1258	  );
  1259	
  1260	  //   F[fifo_read_err]: 29:29
  1261	  prim_subreg #(
  1262	    .DW      (1),
  1263	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1264	    .RESVAL  (1'h0),
  1265	    .Mubi    (1'b0)
  1266	  ) u_err_code_fifo_read_err (
  1267	    .clk_i   (clk_i),
  1268	    .rst_ni  (rst_ni),
  1269	
  1270	    // from register interface
  1271	    .we     (1'b0),
  1272	    .wd     ('0),
  1273	
  1274	    // from internal hardware
  1275	    .de     (hw2reg.err_code.fifo_read_err.de),
  1276	    .d      (hw2reg.err_code.fifo_read_err.d),
  1277	
  1278	    // to internal hardware
  1279	    .qe     (),
  1280	    .q      (),
  1281	    .ds     (),
  1282	
  1283	    // to register interface (read)
  1284	    .qs     (err_code_fifo_read_err_qs)
  1285	  );
  1286	
  1287	  //   F[fifo_state_err]: 30:30
  1288	  prim_subreg #(
  1289	    .DW      (1),
  1290	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1291	    .RESVAL  (1'h0),
  1292	    .Mubi    (1'b0)
  1293	  ) u_err_code_fifo_state_err (
  1294	    .clk_i   (clk_i),
  1295	    .rst_ni  (rst_ni),
  1296	
  1297	    // from register interface
  1298	    .we     (1'b0),
  1299	    .wd     ('0),
  1300	
  1301	    // from internal hardware
  1302	    .de     (hw2reg.err_code.fifo_state_err.de),
  1303	    .d      (hw2reg.err_code.fifo_state_err.d),
  1304	
  1305	    // to internal hardware
  1306	    .qe     (),
  1307	    .q      (),
  1308	    .ds     (),
  1309	
  1310	    // to register interface (read)
  1311	    .qs     (err_code_fifo_state_err_qs)
  1312	  );
  1313	
  1314	
  1315	  // R[err_code_test]: V(False)
  1316	  logic err_code_test_qe;
  1317	  logic [0:0] err_code_test_flds_we;
  1318	  prim_flop #(
  1319	    .Width(1),
  1320	    .ResetValue(0)
  1321	  ) u_err_code_test0_qe (
  1322	    .clk_i(clk_i),
  1323	    .rst_ni(rst_ni),
  1324	    .d_i(&err_code_test_flds_we),
  1325	    .q_o(err_code_test_qe)
  1326	  );
  1327	  prim_subreg #(
  1328	    .DW      (5),
  1329	    .SwAccess(prim_subreg_pkg::SwAccessRW),
  1330	    .RESVAL  (5'h0),
  1331	    .Mubi    (1'b0)
  1332	  ) u_err_code_test (
  1333	    .clk_i   (clk_i),
  1334	    .rst_ni  (rst_ni),
  1335	
  1336	    // from register interface
  1337	    .we     (err_code_test_we),
  1338	    .wd     (err_code_test_wd),
  1339	
  1340	    // from internal hardware
  1341	    .de     (1'b0),
  1342	    .d      ('0),
  1343	
  1344	    // to internal hardware
  1345	    .qe     (err_code_test_flds_we[0]),
  1346	    .q      (reg2hw.err_code_test.q),
  1347	    .ds     (),
  1348	
  1349	    // to register interface (read)
  1350	    .qs     (err_code_test_qs)
  1351	  );
  1352	  assign reg2hw.err_code_test.qe = err_code_test_qe;
  1353	
  1354	
  1355	  // R[main_sm_state]: V(False)
  1356	  prim_subreg #(
  1357	    .DW      (9),
  1358	    .SwAccess(prim_subreg_pkg::SwAccessRO),
  1359	    .RESVAL  (9'hc1),
  1360	    .Mubi    (1'b0)
  1361	  ) u_main_sm_state (
  1362	    .clk_i   (clk_i),
  1363	    .rst_ni  (rst_ni),
  1364	
  1365	    // from register interface
  1366	    .we     (1'b0),
  1367	    .wd     ('0),
  1368	
  1369	    // from internal hardware
  1370	    .de     (hw2reg.main_sm_state.de),
  1371	    .d      (hw2reg.main_sm_state.d),
  1372	
  1373	    // to internal hardware
  1374	    .qe     (),
  1375	    .q      (),
  1376	    .ds     (),
  1377	
  1378	    // to register interface (read)
  1379	    .qs     (main_sm_state_qs)
  1380	  );
  1381	
  1382	
  1383	
  1384	  logic [17:0] addr_hit;
  1385	  always_comb begin
  1386	    addr_hit = '0;
  1387	    addr_hit[ 0] = (reg_addr == EDN_INTR_STATE_OFFSET);
  1388	    addr_hit[ 1] = (reg_addr == EDN_INTR_ENABLE_OFFSET);
  1389	    addr_hit[ 2] = (reg_addr == EDN_INTR_TEST_OFFSET);
  1390	    addr_hit[ 3] = (reg_addr == EDN_ALERT_TEST_OFFSET);
  1391	    addr_hit[ 4] = (reg_addr == EDN_REGWEN_OFFSET);
  1392	    addr_hit[ 5] = (reg_addr == EDN_CTRL_OFFSET);
  1393	    addr_hit[ 6] = (reg_addr == EDN_BOOT_INS_CMD_OFFSET);
  1394	    addr_hit[ 7] = (reg_addr == EDN_BOOT_GEN_CMD_OFFSET);
  1395	    addr_hit[ 8] = (reg_addr == EDN_SW_CMD_REQ_OFFSET);
  1396	    addr_hit[ 9] = (reg_addr == EDN_SW_CMD_STS_OFFSET);
  1397	    addr_hit[10] = (reg_addr == EDN_HW_CMD_STS_OFFSET);
  1398	    addr_hit[11] = (reg_addr == EDN_RESEED_CMD_OFFSET);
  1399	    addr_hit[12] = (reg_addr == EDN_GENERATE_CMD_OFFSET);
  1400	    addr_hit[13] = (reg_addr == EDN_MAX_NUM_REQS_BETWEEN_RESEEDS_OFFSET);
  1401	    addr_hit[14] = (reg_addr == EDN_RECOV_ALERT_STS_OFFSET);
  1402	    addr_hit[15] = (reg_addr == EDN_ERR_CODE_OFFSET);
  1403	    addr_hit[16] = (reg_addr == EDN_ERR_CODE_TEST_OFFSET);
  1404	    addr_hit[17] = (reg_addr == EDN_MAIN_SM_STATE_OFFSET);
  1405	  end
  1406	
  1407	  assign addrmiss = (reg_re || reg_we) ? ~|addr_hit : 1'b0 ;
  1408	
  1409	  // Check sub-word write is permitted
  1410	  always_comb begin
  1411	    wr_err = (reg_we &
  1412	              ((addr_hit[ 0] & (|(EDN_PERMIT[ 0] & ~reg_be))) |
  1413	               (addr_hit[ 1] & (|(EDN_PERMIT[ 1] & ~reg_be))) |
  1414	               (addr_hit[ 2] & (|(EDN_PERMIT[ 2] & ~reg_be))) |
  1415	               (addr_hit[ 3] & (|(EDN_PERMIT[ 3] & ~reg_be))) |
  1416	               (addr_hit[ 4] & (|(EDN_PERMIT[ 4] & ~reg_be))) |
  1417	               (addr_hit[ 5] & (|(EDN_PERMIT[ 5] & ~reg_be))) |
  1418	               (addr_hit[ 6] & (|(EDN_PERMIT[ 6] & ~reg_be))) |
  1419	               (addr_hit[ 7] & (|(EDN_PERMIT[ 7] & ~reg_be))) |
  1420	               (addr_hit[ 8] & (|(EDN_PERMIT[ 8] & ~reg_be))) |
  1421	               (addr_hit[ 9] & (|(EDN_PERMIT[ 9] & ~reg_be))) |
  1422	               (addr_hit[10] & (|(EDN_PERMIT[10] & ~reg_be))) |
  1423	               (addr_hit[11] & (|(EDN_PERMIT[11] & ~reg_be))) |
  1424	               (addr_hit[12] & (|(EDN_PERMIT[12] & ~reg_be))) |
  1425	               (addr_hit[13] & (|(EDN_PERMIT[13] & ~reg_be))) |
  1426	               (addr_hit[14] & (|(EDN_PERMIT[14] & ~reg_be))) |
  1427	               (addr_hit[15] & (|(EDN_PERMIT[15] & ~reg_be))) |
  1428	               (addr_hit[16] & (|(EDN_PERMIT[16] & ~reg_be))) |
  1429	               (addr_hit[17] & (|(EDN_PERMIT[17] & ~reg_be)))));
  1430	  end
  1431	
  1432	  // Generate write-enables
  1433	  assign intr_state_we = addr_hit[0] & reg_we & !reg_error;
  1434	
  1435	  assign intr_state_edn_cmd_req_done_wd = reg_wdata[0];
  1436	
  1437	  assign intr_state_edn_fatal_err_wd = reg_wdata[1];
  1438	  assign intr_enable_we = addr_hit[1] & reg_we & !reg_error;
  1439	
  1440	  assign intr_enable_edn_cmd_req_done_wd = reg_wdata[0];
  1441	
  1442	  assign intr_enable_edn_fatal_err_wd = reg_wdata[1];
  1443	  assign intr_test_we = addr_hit[2] & reg_we & !reg_error;
  1444	
  1445	  assign intr_test_edn_cmd_req_done_wd = reg_wdata[0];
  1446	
  1447	  assign intr_test_edn_fatal_err_wd = reg_wdata[1];
  1448	  assign alert_test_we = addr_hit[3] & reg_we & !reg_error;
  1449	
  1450	  assign alert_test_recov_alert_wd = reg_wdata[0];
  1451	
  1452	  assign alert_test_fatal_alert_wd = reg_wdata[1];
  1453	  assign regwen_we = addr_hit[4] & reg_we & !reg_error;
  1454	
  1455	  assign regwen_wd = reg_wdata[0];
  1456	  assign ctrl_we = addr_hit[5] & reg_we & !reg_error;
  1457	
  1458	  assign ctrl_edn_enable_wd = reg_wdata[3:0];
  1459	
  1460	  assign ctrl_boot_req_mode_wd = reg_wdata[7:4];
  1461	
  1462	  assign ctrl_auto_req_mode_wd = reg_wdata[11:8];
  1463	
  1464	  assign ctrl_cmd_fifo_rst_wd = reg_wdata[15:12];
  1465	  assign boot_ins_cmd_we = addr_hit[6] & reg_we & !reg_error;
  1466	
  1467	  assign boot_ins_cmd_wd = reg_wdata[31:0];
  1468	  assign boot_gen_cmd_we = addr_hit[7] & reg_we & !reg_error;
  1469	
  1470	  assign boot_gen_cmd_wd = reg_wdata[31:0];
  1471	  assign sw_cmd_req_we = addr_hit[8] & reg_we & !reg_error;
  1472	
  1473	  assign sw_cmd_req_wd = reg_wdata[31:0];
  1474	  assign reseed_cmd_we = addr_hit[11] & reg_we & !reg_error;
  1475	
  1476	  assign reseed_cmd_wd = reg_wdata[31:0];
  1477	  assign generate_cmd_we = addr_hit[12] & reg_we & !reg_error;
  1478	
  1479	  assign generate_cmd_wd = reg_wdata[31:0];
  1480	  assign max_num_reqs_between_reseeds_we = addr_hit[13] & reg_we & !reg_error;
  1481	
  1482	  assign max_num_reqs_between_reseeds_wd = reg_wdata[31:0];
  1483	  assign recov_alert_sts_we = addr_hit[14] & reg_we & !reg_error;
  1484	
  1485	  assign recov_alert_sts_edn_enable_field_alert_wd = reg_wdata[0];
  1486	
  1487	  assign recov_alert_sts_boot_req_mode_field_alert_wd = reg_wdata[1];
  1488	
  1489	  assign recov_alert_sts_auto_req_mode_field_alert_wd = reg_wdata[2];
  1490	
  1491	  assign recov_alert_sts_cmd_fifo_rst_field_alert_wd = reg_wdata[3];
  1492	
  1493	  assign recov_alert_sts_edn_bus_cmp_alert_wd = reg_wdata[12];
  1494	
  1495	  assign recov_alert_sts_csrng_ack_err_wd = reg_wdata[13];
  1496	  assign err_code_test_we = addr_hit[16] & reg_we & !reg_error;
  1497	
  1498	  assign err_code_test_wd = reg_wdata[4:0];
  1499	
  1500	  // Assign write-enables to checker logic vector.
  1501	  always_comb begin
  1502	    reg_we_check = '0;
  1503	    reg_we_check[0] = intr_state_we;
  1504	    reg_we_check[1] = intr_enable_we;
  1505	    reg_we_check[2] = intr_test_we;
  1506	    reg_we_check[3] = alert_test_we;
  1507	    reg_we_check[4] = regwen_we;
  1508	    reg_we_check[5] = ctrl_gated_we;
  1509	    reg_we_check[6] = boot_ins_cmd_we;
  1510	    reg_we_check[7] = boot_gen_cmd_we;
  1511	    reg_we_check[8] = sw_cmd_req_we;
  1512	    reg_we_check[9] = 1'b0;
  1513	    reg_we_check[10] = 1'b0;
  1514	    reg_we_check[11] = reseed_cmd_we;
  1515	    reg_we_check[12] = generate_cmd_we;
  1516	    reg_we_check[13] = max_num_reqs_between_reseeds_we;
  1517	    reg_we_check[14] = recov_alert_sts_we;
  1518	    reg_we_check[15] = 1'b0;
  1519	    reg_we_check[16] = err_code_test_we;
  1520	    reg_we_check[17] = 1'b0;
  1521	  end
  1522	
  1523	  // Read data return
  1524	  always_comb begin
  1525	    reg_rdata_next = '0;
  1526	    unique case (1'b1)
  1527	      addr_hit[0]: begin
  1528	        reg_rdata_next[0] = intr_state_edn_cmd_req_done_qs;
  1529	        reg_rdata_next[1] = intr_state_edn_fatal_err_qs;
  1530	      end
  1531	
  1532	      addr_hit[1]: begin
  1533	        reg_rdata_next[0] = intr_enable_edn_cmd_req_done_qs;
  1534	        reg_rdata_next[1] = intr_enable_edn_fatal_err_qs;
  1535	      end
  1536	
  1537	      addr_hit[2]: begin
  1538	        reg_rdata_next[0] = '0;
  1539	        reg_rdata_next[1] = '0;
  1540	      end
  1541	
  1542	      addr_hit[3]: begin
  1543	        reg_rdata_next[0] = '0;
  1544	        reg_rdata_next[1] = '0;
  1545	      end
  1546	
  1547	      addr_hit[4]: begin
  1548	        reg_rdata_next[0] = regwen_qs;
  1549	      end
  1550	
  1551	      addr_hit[5]: begin
  1552	        reg_rdata_next[3:0] = ctrl_edn_enable_qs;
  1553	        reg_rdata_next[7:4] = ctrl_boot_req_mode_qs;
  1554	        reg_rdata_next[11:8] = ctrl_auto_req_mode_qs;
  1555	        reg_rdata_next[15:12] = ctrl_cmd_fifo_rst_qs;
  1556	      end
  1557	
  1558	      addr_hit[6]: begin
  1559	        reg_rdata_next[31:0] = boot_ins_cmd_qs;
  1560	      end
  1561	
  1562	      addr_hit[7]: begin
  1563	        reg_rdata_next[31:0] = boot_gen_cmd_qs;
  1564	      end
  1565	
  1566	      addr_hit[8]: begin
  1567	        reg_rdata_next[31:0] = '0;
  1568	      end
  1569	
  1570	      addr_hit[9]: begin
  1571	        reg_rdata_next[0] = sw_cmd_sts_cmd_reg_rdy_qs;
  1572	        reg_rdata_next[1] = sw_cmd_sts_cmd_rdy_qs;
  1573	        reg_rdata_next[2] = sw_cmd_sts_cmd_ack_qs;
  1574	        reg_rdata_next[5:3] = sw_cmd_sts_cmd_sts_qs;
  1575	      end
  1576	
  1577	      addr_hit[10]: begin
  1578	        reg_rdata_next[0] = hw_cmd_sts_boot_mode_qs;
  1579	        reg_rdata_next[1] = hw_cmd_sts_auto_mode_qs;
  1580	        reg_rdata_next[5:2] = hw_cmd_sts_cmd_type_qs;
  1581	        reg_rdata_next[6] = hw_cmd_sts_cmd_ack_qs;
  1582	        reg_rdata_next[9:7] = hw_cmd_sts_cmd_sts_qs;
  1583	      end
  1584	
  1585	      addr_hit[11]: begin
  1586	        reg_rdata_next[31:0] = '0;
  1587	      end
  1588	
  1589	      addr_hit[12]: begin
  1590	        reg_rdata_next[31:0] = '0;
  1591	      end
  1592	
  1593	      addr_hit[13]: begin
  1594	        reg_rdata_next[31:0] = max_num_reqs_between_reseeds_qs;
  1595	      end
  1596	
  1597	      addr_hit[14]: begin
  1598	        reg_rdata_next[0] = recov_alert_sts_edn_enable_field_alert_qs;
  1599	        reg_rdata_next[1] = recov_alert_sts_boot_req_mode_field_alert_qs;
  1600	        reg_rdata_next[2] = recov_alert_sts_auto_req_mode_field_alert_qs;
  1601	        reg_rdata_next[3] = recov_alert_sts_cmd_fifo_rst_field_alert_qs;
  1602	        reg_rdata_next[12] = recov_alert_sts_edn_bus_cmp_alert_qs;
  1603	        reg_rdata_next[13] = recov_alert_sts_csrng_ack_err_qs;
  1604	      end
  1605	
  1606	      addr_hit[15]: begin
  1607	        reg_rdata_next[0] = err_code_sfifo_rescmd_err_qs;
  1608	        reg_rdata_next[1] = err_code_sfifo_gencmd_err_qs;
  1609	        reg_rdata_next[20] = err_code_edn_ack_sm_err_qs;
  1610	        reg_rdata_next[21] = err_code_edn_main_sm_err_qs;
  1611	        reg_rdata_next[22] = err_code_edn_cntr_err_qs;
  1612	        reg_rdata_next[28] = err_code_fifo_write_err_qs;
  1613	        reg_rdata_next[29] = err_code_fifo_read_err_qs;
  1614	        reg_rdata_next[30] = err_code_fifo_state_err_qs;
  1615	      end
  1616	
  1617	      addr_hit[16]: begin
  1618	        reg_rdata_next[4:0] = err_code_test_qs;
  1619	      end
  1620	
  1621	      addr_hit[17]: begin
  1622	        reg_rdata_next[8:0] = main_sm_state_qs;
  1623	      end
  1624	
  1625	      default: begin
  1626	        reg_rdata_next = '1;
  1627	      end
  1628	    endcase
  1629	  end
  1630	
  1631	  // shadow busy
  1632	  logic shadow_busy;
  1633	  assign shadow_busy = 1'b0;
  1634	
  1635	  // register busy
  1636	  assign reg_busy = shadow_busy;
  1637	
  1638	  // Unused signal tieoff
  1639	
  1640	  // wdata / byte enable are not always fully used
  1641	  // add a blanket unused statement to handle lint waivers
  1642	  logic unused_wdata;
  1643	  logic unused_be;
  1644	  assign unused_wdata = ^reg_wdata;
  1645	  assign unused_be = ^reg_be;
  1646	
  1647	  // Assertions for Register Interface
  1648	  `ASSERT_PULSE(wePulse, reg_we, clk_i, !rst_ni)
  1649	  `ASSERT_PULSE(rePulse, reg_re, clk_i, !rst_ni)
  1650	
  1651	  `ASSERT(reAfterRv, $rose(reg_re || reg_we) |=> tl_o_pre.d_valid, clk_i, !rst_ni)
  1652	
  1653	  `ASSERT(en2addrHit, (reg_we || reg_re) |-> $onehot0(addr_hit), clk_i, !rst_ni)
  1654	
  1655	  // this is formulated as an assumption such that the FPV testbenches do disprove this
  1656	  // property by mistake
  1657	  //`ASSUME(reqParity, tl_reg_h2d.a_valid |-> tl_reg_h2d.a_user.chk_en == tlul_pkg::CheckDis)
  1658	
  1659	endmodule

--- hw/ip/edn/rtl/edn_pkg.sv ---
06c6fdf4b850ca5c35b8cf35ebcd7c1baa30910bcff7b2b5903ec0691465f03d  /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv
     1	// Copyright lowRISC contributors (OpenTitan project).
     2	// Licensed under the Apache License, Version 2.0, see LICENSE for details.
     3	// SPDX-License-Identifier: Apache-2.0
     4	//
     5	
     6	
     7	package edn_pkg;
     8	  ///////////////////////////
     9	  // Peripheral Interfaces //
    10	  ///////////////////////////
    11	
    12	  parameter int unsigned   ENDPOINT_BUS_WIDTH = 32;
    13	  parameter int unsigned   FIPS_ENDPOINT_BUS_WIDTH = entropy_src_pkg::FIPS_BUS_WIDTH +
    14	                           ENDPOINT_BUS_WIDTH;
    15	
    16	  // EDN request interface
    17	  typedef struct packed {
    18	    logic                                 edn_req;
    19	  } edn_req_t;
    20	  typedef struct packed {
    21	    logic                                 edn_ack;
    22	    logic                                 edn_fips;
    23	    logic [ENDPOINT_BUS_WIDTH-1:0]        edn_bus;
    24	  } edn_rsp_t;
    25	
    26	  parameter edn_req_t EDN_REQ_DEFAULT = '0;
    27	  parameter edn_rsp_t EDN_RSP_DEFAULT = '0;
    28	  parameter csrng_pkg::csrng_cmd_t BOOT_UNINSTANTIATE = 32'h5;
    29	
    30	  // Encoding generated with:
    31	  // $ ./util/design/sparse-fsm-encode.py -d 3 -m 20 -n 9 \
    32	  //     -s 2596398066 --language=sv
    33	  //
    34	  // Hamming distance histogram:
    35	  //
    36	  //  0: --
    37	  //  1: --
    38	  //  2: --
    39	  //  3: |||||||||||||| (21.05%)
    40	  //  4: |||||||||||||||||||| (30.00%)
    41	  //  5: ||||||||||||||| (23.68%)
    42	  //  6: |||||||||| (15.26%)
    43	  //  7: |||| (7.37%)
    44	  //  8: | (2.63%)
    45	  //  9: --
    46	  //
    47	  // Minimum Hamming distance: 3
    48	  // Maximum Hamming distance: 8
    49	  // Minimum Hamming weight: 2
    50	  // Maximum Hamming weight: 7
    51	  //
    52	  localparam int StateWidth = 9;
    53	  typedef enum logic [StateWidth-1:0] {
    54	    Idle                = 9'b011000001, // idle
    55	    BootLoadIns         = 9'b111000111, // boot: load the instantiate command
    56	    BootInsAckWait      = 9'b001111001, // boot: wait for instantiate command ack
    57	    BootLoadGen         = 9'b000000011, // boot: load the generate command
    58	    BootGenAckWait      = 9'b001110111, // boot: wait for generate command ack
    59	    BootPulse           = 9'b010101001, // boot: signal a done pulse
    60	    BootDone            = 9'b011110000, // boot: stay in done state until leaving boot mode
    61	    BootLoadUni         = 9'b100110101, // boot: load the uninstantiate command
    62	    BootUniAckWait      = 9'b000101100, // boot: wait for uninstantiate command ack
    63	    AutoLoadIns         = 9'b110111100, // auto: load the instantiate command
    64	    AutoFirstAckWait    = 9'b110100011, // auto: wait for first instantiate command ack
    65	    AutoAckWait         = 9'b010010010, // auto: wait for instantiate command ack
    66	    AutoDispatch        = 9'b101100001, // auto: determine next command to be sent
    67	    AutoCaptGenCnt      = 9'b100001110, // auto: capture the gen fifo count
    68	    AutoSendGenCmd      = 9'b111011101, // auto: send the generate command
    69	    AutoCaptReseedCnt   = 9'b010111111, // auto: capture the reseed fifo count
    70	    AutoSendReseedCmd   = 9'b001101010, // auto: send the reseed command
    71	    SWPortMode          = 9'b010010101, // swport: no hw request mode
    72	    RejectCsrngEntropy  = 9'b000011000, // stop accepting entropy from CSRNG
    73	    Error               = 9'b101111110  // illegal state reached and hang
    74	  } state_e;
    75	
    76	endpackage : edn_pkg
