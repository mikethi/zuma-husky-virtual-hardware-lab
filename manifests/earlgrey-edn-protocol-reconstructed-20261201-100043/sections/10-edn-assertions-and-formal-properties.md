# EDN ASSERTIONS AND FORMAL PROPERTIES

/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/edn.core:14:      - lowrisc:prim:assert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:7:`include "prim_assert.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1647:  // Assertions for Register Interface
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1648:  `ASSERT_PULSE(wePulse, reg_we, clk_i, !rst_ni)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1649:  `ASSERT_PULSE(rePulse, reg_re, clk_i, !rst_ni)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1651:  `ASSERT(reAfterRv, $rose(reg_re || reg_we) |=> tl_o_pre.d_valid, clk_i, !rst_ni)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1653:  `ASSERT(en2addrHit, (reg_we || reg_re) |-> $onehot0(addr_hit), clk_i, !rst_ni)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv:116:  // The following assertion ensures the Error state is stable until reset.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv:117:  // With `FpvSecCm` prefix, this assertion will added to weekly FPV sec_cm regression.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv:118:  `ASSERT(FpvSecCmErrorStEscalate_A, state_q == Error |-> local_escalate_i)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv:120:  // This assertion does not have `FpvSecCm` prefix because the sec_cm FPV environment will
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv:122:  `ASSERT(AckSmErrorStStable_A,   state_q == Error |=> $stable(state_q))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:7:`include "prim_assert.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:111:  // Assertions
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:113:  `ASSERT_KNOWN(TlDValidKnownO_A, tl_o.d_valid)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:114:  `ASSERT_KNOWN(TlAReadyKnownO_A, tl_o.a_ready)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:116:  // Endpoint Asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:117:  for (genvar i = 0; i < NumEndPoints; i = i+1) begin : gen_edn_if_asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:118:    `ASSERT_KNOWN(EdnEndPointOut_A, edn_o[i])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:122:    `ASSERT(EdnDataStable_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:128:    `ASSERT(EdnDataStableDisable_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:131:    `ASSERT(EdnFatalAlertNoRsp_A, alert[1] |-> edn_o[i].edn_ack == 0)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:132:  end : gen_edn_if_asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:134:  // CSRNG Asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:135:  `ASSERT_KNOWN(CsrngAppIfOut_A, csrng_cmd_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:138:  `ASSERT_KNOWN(AlertTxKnownO_A, alert_tx_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:140:  // Interrupt Asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:141:  `ASSERT_KNOWN(IntrEdnCmdReqDoneKnownO_A, intr_edn_cmd_req_done_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:143:  `ASSERT_PRIM_COUNT_ERROR_TRIGGER_ALERT(CntAlertCheck_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:147:  `ASSERT_PRIM_FSM_ERROR_TRIGGER_ALERT(MainFsmCheck_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:151:  for (genvar i = 0; i < NumEndPoints; i = i+1) begin : gen_edn_fsm_asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:152:    `ASSERT_PRIM_FSM_ERROR_TRIGGER_ALERT(AckFsmCheck_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:157:  `ASSERT_PRIM_COUNT_ERROR_TRIGGER_ALERT(ResCmdFifoWptrCheck_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:160:  `ASSERT_PRIM_COUNT_ERROR_TRIGGER_ALERT(ResCmdFifoRptrCheck_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:164:  `ASSERT_PRIM_COUNT_ERROR_TRIGGER_ALERT(GenCmdFifoWptrCheck_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:167:  `ASSERT_PRIM_COUNT_ERROR_TRIGGER_ALERT(GenCmdFifoRptrCheck_A,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:171:  // Alert assertions for reg_we onehot check
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:172:  `ASSERT_PRIM_REG_WE_ONEHOT_ERROR_TRIGGER_ALERT(RegWeOnehotCheck_A, u_reg, alert_tx_o[1])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv:230:  // The following assertion ensures the Error state is stable until reset.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv:231:  // With `FpvSecCm` prefix, this assertion will added to weekly FPV sec_cm regression.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv:232:  `ASSERT(FpvSecCmErrorStEscalate_A, state_q == Error |-> local_escalate_i)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv:234:  // This assertion does not have `FpvSecCm` prefix because the sec_cm FPV environment will
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_main_sm.sv:236:  `ASSERT(ErrorStStable_A, state_q == Error |=> $stable(state_q))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:11:`include "prim_assert.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:387:  // Combine all recoverable alert signals into one singular signal.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:997:  // Assertions
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:1001:  `ASSERT(CsErrAcceptNoEntropy_A, reject_csrng_entropy |-> packer_cs_push == 0)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:1005:  `ASSERT(CsErrIssueNoCommands_A, reject_csrng_entropy |->
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:5:// Interface: edn_assert_if
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:6:// Description: Asserts interface to turn off assertions that have long paths
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:23:interface edn_assert_if(input clk, input rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:25:  task automatic assert_off ();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:26:    $assertoff(0, `PATH1.CntErrReported_A);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:27:    $assertoff(0, `PATH6.u_state_regs_A);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:28:    $assertoff(0, `PATH7.u_state_regs_A);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:29:  endtask // assert_off
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:31:  task automatic assert_on ();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:32:    $asserton(0, `PATH1.CntErrReported_A);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:33:    $asserton(0, `PATH6.u_state_regs_A);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:34:    $asserton(0, `PATH7.u_state_regs_A);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:35:  endtask // assert_on
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:37:  task automatic assert_off_alert ();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:39:  endtask // assert_off_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:41:  task automatic assert_on_alert ();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:43:  endtask // assert_on_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_bind.sv:7:  bind edn tlul_assert #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_bind.sv:9:  ) tlul_assert_device (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_bind.sv:16:  bind edn edn_csr_assert_fpv edn_csr_assert (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:6:description: "EDN assertion modules and bind file."
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:11:      - lowrisc:fpv:csr_assert_gen
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:14:      - edn_assert_if.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:17:  files_formal:
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:22:  csr_assert_gen:
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:23:    generator: csr_assert_gen
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:32:      - csr_assert_gen
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:34:  formal:
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:37:      - files_formal
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:33:  edn_assert_if edn_assert_if(.clk(clk), .rst_n(rst_n));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:81:    uvm_config_db#(virtual edn_assert_if)::set(null, "*.env", "edn_assert_vif", edn_assert_if);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:20:  // handle to edn assert interface
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:21:  virtual edn_assert_if edn_assert_vif;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:82:    // Certain error codes are more interesting for coverage, so give each of them a higher weight.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:125:    // get edn assert interface handle
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:126:    if (!uvm_config_db#(virtual edn_assert_if)::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:127:        get(null, "*.env" , "edn_assert_vif", edn_assert_vif)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:128:      `uvm_fatal(`gfn, $sformatf("FAILED TO GET HANDLE TO ASSERT IF"))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:65:      // Turn off DUT assertions so that the corresponding alert can fire
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:66:      cfg.edn_assert_vif.assert_off_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:255:    // This assertion has to be disabled, since FIFO clear on edn_disable leads
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:257:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:261:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:22:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:23:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:5:// Test ERR_CODE fields asserted as expected, as well as the ERR_CODE_TEST register
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:191:    // Turn off assertions
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:192:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_rescmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:193:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_gencmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:194:    cfg.edn_assert_vif.assert_off();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:215:    // The corresponding assertions can be disabled shortly since CSRNG must be disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:218:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:219:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:240:    // Reenable assertions since the EDN is now enabled again.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:241:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:242:    $asserton(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:269:    // The corresponding assertions can be disabled shortly since CSRNG must be disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:272:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:273:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:353:    // Turn assertions back on
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:354:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:355:    $asserton(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:356:    cfg.edn_assert_vif.assert_on();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:108:        // Assertion in design will check EDN should not respond during fatal alert.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:137:    $assertoff(0, `HIER_PATH(`RESCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:138:    $assertoff(0, `HIER_PATH(`GENCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:139:    $assertoff(0, `HIER_PATH(`RESCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:140:    $assertoff(0, `HIER_PATH(`GENCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:144:    $asserton(0, `HIER_PATH(`RESCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:145:    $asserton(0, `HIER_PATH(`GENCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:146:    $asserton(0, `HIER_PATH(`RESCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:147:    $asserton(0, `HIER_PATH(`GENCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:5:// Test recoverable alerts with invalid mubi data type inputs and edn_bus_cmp_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:179:    // Read the hw_cmd_sts for coverage.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:181:    // If coverage is enabled, record the values of the hw_cmd_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:290:    // If coverage is enabled, record the values of the hw_cmd_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:477:      // Turn off DUT assertions so that the corresponding alert can fire
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:478:      cfg.edn_assert_vif.assert_off_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:510:    // The corresponding assertions can be disabled shortly since CSRNG must be disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:513:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:514:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:523:    // Turn the assertions back on.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:524:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:525:    $asserton(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:562:    // Turn assertions back on
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:563:    cfg.edn_assert_vif.assert_on_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:49:    // Turn off assertions
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:50:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_rescmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:51:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_gencmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:52:    cfg.edn_assert_vif.assert_off();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:83:    // Turn assertions back on
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:84:    cfg.edn_assert_vif.assert_on();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:98:        reset_asserted();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:112:        reset_deasserted();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:129:        // requests between reseeds to 1 (to maximize coverage over time).
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cov.sv:6: * Covergoups that are dependent on run-time parameters that may be available
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cov.sv:8: * Covergroups may also be wrapped inside helper classes if needed.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cov.sv:17:  // covergroups
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cov.sv:18:  // [add covergroups here]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cov.sv:22:    // [instantiate covergroups here]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cov.sv:27:    // [or instantiate covergroups here]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_bind.sv:5:// Binds edn functional coverage interface to the top-level edn module.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_bind.sv:8:  bind edn edn_cov_if u_edn_cov_if (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov.core:6:description: "edn functional coverage interface & bind"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:5:// Implements functional coverage for edn.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:30:  covergroup edn_cfg_cg with function sample(bit [2:0] num_endpoints,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:37:    cp_num_endpoints: coverpoint num_endpoints {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:40:    cp_num_boot_reqs: coverpoint num_boot_reqs {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:45:    cp_mode: coverpoint {boot_req_mode, auto_req_mode} {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:55:  covergroup edn_endpoints_cg @(ep_requests);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:59:    cp_ep_requests: coverpoint ep_requests {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:66:  covergroup edn_cs_cmds_cg with function sample(bit[3:0]                   clen,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:76:    cp_acmd: coverpoint acmd {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:81:    cp_clen: coverpoint clen {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:86:    cp_flags: coverpoint flags {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:91:    cp_glen: coverpoint glen {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:97:    cp_mode: coverpoint mode {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:103:    cp_cmd_src: coverpoint cmd_src {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:216:  covergroup edn_error_cg with function sample(err_code_test_e err_test);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:220:    cp_error_test: coverpoint err_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:223:  covergroup edn_alert_cg with function sample(recov_alert_bit_e recov_alert);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:227:    cp_recov_alert_cg: coverpoint recov_alert;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:230:  covergroup edn_cs_cmd_response_cg with function sample(csrng_pkg::csrng_cmd_sts_e csrng_rsp_sts);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:234:    cp_csrng_rsp_sts_cg: coverpoint csrng_rsp_sts;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:237:  covergroup edn_sw_cmd_sts_cg with function sample(bit cmd_rdy, bit cmd_reg_rdy,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:243:    cp_cmd_rdy_cg: coverpoint cmd_rdy {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:248:    cp_cmd_reg_rdy_cg: coverpoint cmd_reg_rdy {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:253:    cp_cmd_sts_cg: coverpoint cmd_sts;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:255:    cp_cmd_ack_cg: coverpoint cmd_ack {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:261:  covergroup edn_hw_cmd_sts_cg with function sample(bit boot_mode, bit auto_mode,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:267:    cp_boot_mode: coverpoint boot_mode {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:272:    cp_auto_mode: coverpoint auto_mode {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:277:    cp_cmd_sts: coverpoint cmd_sts;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:279:    cp_cmd_ack: coverpoint cmd_ack {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:284:    cp_acmd: coverpoint acmd {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:305:  covergroup edn_endpoint_err_req_cg with function sample(uint endpoint);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:310:    endpoint_cg: coverpoint endpoint {
