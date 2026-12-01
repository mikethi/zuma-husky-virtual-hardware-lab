# EDN INTERFACE AND CONNECTIONS

/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/edn.core:20:      - rtl/edn_ack_sm.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn_testplan.hjson:65:      tests: ["edn_intr"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn_sec_cm_testplan.hjson:59:            The auto-generated edn_sec_cm test verifies that if there is any mismatch in the redundant pointers inside the FIFOs, a fatal alert is triggered and that the DUT enters a terminal error state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:57:    { struct:  "edn",  // edn_req_t, edn_rsp_t
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:135:            In case two values match, a recoverable alert is signaled and the !!RECOV_ALERT_STS.EDN_BUS_CMP_ALERT bit is set.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:305:                Before any write operation to this register, firmware must read !!SW_CMD_STS to check whether EDN is ready to receive a new command or the next word of a previously started command.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:327:                0b0: The EDN is not ready to accept the next word yet.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:328:                0b1: The EDN is ready to accept the next word.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:335:                This bit indicates when the EDN is ready to accept the next command.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:337:                0b0: The EDN is not ready to accept commands or the last command hasn't been acked yet.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:338:                0b1: The EDN is ready to accept the next command.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:529:          name: "EDN_BUS_CMP_ALERT",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:571:          name: "EDN_ACK_SM_ERR",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:185:  logic recov_alert_sts_edn_bus_cmp_alert_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:186:  logic recov_alert_sts_edn_bus_cmp_alert_wd;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:191:  logic err_code_edn_ack_sm_err_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1042:  //   F[edn_bus_cmp_alert]: 12:12
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1048:  ) u_recov_alert_sts_edn_bus_cmp_alert (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1054:    .wd     (recov_alert_sts_edn_bus_cmp_alert_wd),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1057:    .de     (hw2reg.recov_alert_sts.edn_bus_cmp_alert.de),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1058:    .d      (hw2reg.recov_alert_sts.edn_bus_cmp_alert.d),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1066:    .qs     (recov_alert_sts_edn_bus_cmp_alert_qs)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1152:  //   F[edn_ack_sm_err]: 20:20
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1158:  ) u_err_code_edn_ack_sm_err (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1167:    .de     (hw2reg.err_code.edn_ack_sm_err.de),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1168:    .d      (hw2reg.err_code.edn_ack_sm_err.d),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1176:    .qs     (err_code_edn_ack_sm_err_qs)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1387:    addr_hit[ 0] = (reg_addr == EDN_INTR_STATE_OFFSET);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1388:    addr_hit[ 1] = (reg_addr == EDN_INTR_ENABLE_OFFSET);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1389:    addr_hit[ 2] = (reg_addr == EDN_INTR_TEST_OFFSET);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1493:  assign recov_alert_sts_edn_bus_cmp_alert_wd = reg_wdata[12];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1602:        reg_rdata_next[12] = recov_alert_sts_edn_bus_cmp_alert_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1609:        reg_rdata_next[20] = err_code_edn_ack_sm_err_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:18:    logic                                 edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:19:  } edn_req_t;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:21:    logic                                 edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:23:    logic [ENDPOINT_BUS_WIDTH-1:0]        edn_bus;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:26:  parameter edn_req_t EDN_REQ_DEFAULT = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv:8:module edn_ack_sm (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:24:  input  edn_req_t [NumEndPoints-1:0] edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:25:  output edn_rsp_t [NumEndPoints-1:0] edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:71:    .edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:72:    .edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:117:  for (genvar i = 0; i < NumEndPoints; i = i+1) begin : gen_edn_if_asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:118:    `ASSERT_KNOWN(EdnEndPointOut_A, edn_o[i])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:120:    // Check that EDN data stays stable from edn_ack until the next EDN request or until EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:123:        ($rose(edn_o[i].edn_ack) && $past(|u_edn_core.edn_enable_fo)) |=>
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:124:            $stable(edn_o[i].edn_bus) throughout
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:125:            (edn_i[i].edn_req || !(|u_edn_core.edn_enable_fo))[->1])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:129:        !(|u_edn_core.edn_enable_fo) |=> ##1 $stable(edn_o[i].edn_bus))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:131:    `ASSERT(EdnFatalAlertNoRsp_A, alert[1] |-> edn_o[i].edn_ack == 0)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:132:  end : gen_edn_if_asserts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:153:      u_edn_core.gen_ep_blk[i].u_edn_ack_sm_ep.u_state_regs,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:158:    u_edn_core.u_prim_fifo_sync_rescmd.gen_normal_fifo.u_fifo_cnt.gen_secure_ptrs.u_wptr,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:161:    u_edn_core.u_prim_fifo_sync_rescmd.gen_normal_fifo.u_fifo_cnt.gen_secure_ptrs.u_rptr,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:165:    u_edn_core.u_prim_fifo_sync_gencmd.gen_normal_fifo.u_fifo_cnt.gen_secure_ptrs.u_wptr,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:168:    u_edn_core.u_prim_fifo_sync_gencmd.gen_normal_fifo.u_fifo_cnt.gen_secure_ptrs.u_rptr,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:184:    } edn_bus_cmp_alert;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:203:    } edn_ack_sm_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:258:  parameter logic [BlockAw-1:0] EDN_INTR_STATE_OFFSET = 7'h 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:259:  parameter logic [BlockAw-1:0] EDN_INTR_ENABLE_OFFSET = 7'h 4;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:260:  parameter logic [BlockAw-1:0] EDN_INTR_TEST_OFFSET = 7'h 8;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:278:  parameter logic [1:0] EDN_INTR_TEST_RESVAL = 2'h 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:279:  parameter logic [0:0] EDN_INTR_TEST_EDN_CMD_REQ_DONE_RESVAL = 1'h 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:280:  parameter logic [0:0] EDN_INTR_TEST_EDN_FATAL_ERR_RESVAL = 1'h 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:290:    EDN_INTR_STATE,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:291:    EDN_INTR_ENABLE,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:292:    EDN_INTR_TEST,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:308:  } edn_id_e;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:312:    4'b 0001, // index[ 0] EDN_INTR_STATE
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:313:    4'b 0001, // index[ 1] EDN_INTR_ENABLE
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:314:    4'b 0001, // index[ 2] EDN_INTR_TEST
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:24:  input  edn_req_t [NumEndPoints-1:0] edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:25:  output edn_rsp_t [NumEndPoints-1:0] edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:139:  logic                      edn_ack_sm_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:140:  logic [NumEndPoints-1:0]   edn_ack_sm_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:179:  logic                               edn_bus_cmp_alert;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:311:                             edn_ack_sm_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:324:  assign edn_ack_sm_err_sum = (|edn_ack_sm_err) ||
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:347:  assign hw2reg.err_code.sfifo_rescmd_err.de = edn_enable_fo[ReseedCmdErr] && sfifo_rescmd_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:350:  assign hw2reg.err_code.sfifo_gencmd_err.de = edn_enable_fo[GenCmdErr] && sfifo_gencmd_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:352:  assign hw2reg.err_code.edn_ack_sm_err.d = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:353:  assign hw2reg.err_code.edn_ack_sm_err.de = edn_ack_sm_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:367:  assign hw2reg.err_code.fifo_write_err.de = edn_enable_fo[FifoWrErr] && fifo_write_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:370:  assign hw2reg.err_code.fifo_read_err.de = edn_enable_fo[FifoRdErr] && fifo_read_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:373:  assign hw2reg.err_code.fifo_state_err.de = edn_enable_fo[FifoStErr] && fifo_status_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:388:  assign event_edn_recov_err = edn_bus_cmp_alert || cmd_fifo_rst_pfa || auto_req_mode_pfa ||
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:407:  assign fatal_alert_o = event_edn_fatal_err || sfifo_rescmd_int_err || sfifo_gencmd_int_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:424:  assign edn_enable_pfa = mubi4_test_invalid(mubi_edn_enable_fanout[MuBiCheck]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:517:         (!edn_enable_fo[CsrngCmdReqValid]) ? '0 :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:544:         (!edn_enable_fo[CsrngCmdReqValidOut]) ? 1'b0 :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:548:  // cs_cmd_req_out. Unless EDN is disabled, the valid must not be dropped before seeing the
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:551:         (!edn_enable_fo[CsrngCmdReqValidOut]) ? '0 :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:815:         (!edn_enable_fo[CmdFifoCnt]) ? '0 :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:877:    assign packer_arb_req[i] = !packer_ep_rvalid[i] && edn_i[i].edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:935:  assign edn_bus_cmp_alert = cs_rdata_capt_vld && cs_rdata_capt_vld_q &&
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:938:  assign hw2reg.recov_alert_sts.edn_bus_cmp_alert.de = edn_bus_cmp_alert;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:939:  assign hw2reg.recov_alert_sts.edn_bus_cmp_alert.d  = edn_bus_cmp_alert;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:970:    assign edn_o[i].edn_fips = edn_fips_q[i];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:973:    assign edn_o[i].edn_ack = packer_ep_ack[i];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:974:    assign edn_o[i].edn_bus = packer_ep_rdata[i];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:977:    edn_ack_sm u_edn_ack_sm_ep (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:981:      .req_i            (edn_i[i].edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:987:      .ack_sm_err_o     (edn_ack_sm_err[i])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:17:    tb.dut.u_edn_core.u_prim_mubi4_sync_cmd_fifo_rst
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:21:    tb.dut.u_edn_core.gen_ep_blk[0].u_edn_ack_sm_ep
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:23:interface edn_assert_if(input clk, input rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:22:  edn_pkg::edn_req_t [MAX_NUM_ENDPOINTS - 1:0] endpoint_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:29:  csrng_if csrng_if(.clk(clk), .rst_n(edn_disable_o === 1 ? ~edn_disable_o : rst_n));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:32:  edn_if edn_if(.clk(clk), .rst_n(rst_n));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:33:  edn_assert_if edn_assert_if(.clk(clk), .rst_n(rst_n));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:36:  assign edn_disable_o = edn_if.edn_disable_o;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:46:    .edn_i                     (endpoint_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:47:    .edn_o                     (endpoint_rsp),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:60:    assign endpoint_req[i].edn_req = endpoint_if[i].req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:61:    assign endpoint_if[i].ack = endpoint_rsp[i].edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:62:    assign endpoint_if[i].d_data = {endpoint_rsp[i].edn_fips, endpoint_rsp[i].edn_bus};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:82:    uvm_config_db#(virtual edn_if)::set(null, "*.env", "edn_vif", edn_if);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:23:  virtual edn_if edn_vif;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:83:    edn_ack_sm_err  :/ 5,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:98:        invalid_edn_enable: enable = invalid_mubi_val;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:166:            edn_intr_e intr = edn_intr_e'(i);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:194:        edn_ctrl.cmd_fifo_rst.q = `gmv(ral.ctrl.cmd_fifo_rst);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:197:        if (write && (edn_ctrl.cmd_fifo_rst.q == MuBi4True ||
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:37:  } edn_intr_e;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:63:    edn_ack_sm_error      = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:71:    edn_ack_sm_err        = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:79:    edn_ack_sm_err_test   = 10,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:88:    EdnSfifoRescmdErrTest = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:89:    EdnSfifoGencmdErrTest = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:93:    EdnFifoWriteErrTest   = 28,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:94:    EdnFifoReadErrTest    = 29,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:95:    EdnFifoStateErrTest   = 30
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:103:    edn_bus_cmp_alert         = 12,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:14:  bit do_edn_init = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:41:    if (do_edn_init) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:44:      edn_init();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:60:  virtual task edn_init(string reset_kind = "HARD");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:120:    // Signal that the EDN has been enabled for the first time.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:138:          {EdnSfifoRescmdErrTest, EdnSfifoGencmdErrTest, EdnAckSmErrTest,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:139:           EdnMainSmErrTest, EdnCntrErrTest, EdnFifoWriteErrTest, EdnFifoReadErrTest,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:140:           EdnFifoStateErrTest});)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:15:    // The edn_init is done in dut_init. So adding this disablement in pre_start in order to hit
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:75:    bit [MAX_NUM_ENDPOINTS-1:0] edn_reqs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:80:    `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(edn_reqs, $countones(edn_reqs) == cfg.num_endpoints;)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:84:      if (edn_reqs[j]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:16:  bit [edn_pkg::ENDPOINT_BUS_WIDTH - 1:0]       edn_bus[MAX_NUM_ENDPOINTS];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:19:  // Await a randomly selected state of the edn_ack_sm at index `idx`.  If the state is not reached
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:26:    state_path = cfg.edn_vif.sm_err_path("edn_ack_sm", endpoint_port);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:192:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_rescmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:193:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_gencmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:258:    if ((cfg.which_err_code == edn_ack_sm_err) || ($urandom_range(10, 1) < 8)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:280:          fifo_forced_paths[i] = cfg.edn_vif.fifo_err_path(fifo_base_path, path_exts[i]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:289:      edn_ack_sm_err, edn_main_sm_err: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:314:        path1 = cfg.edn_vif.fifo_err_path(fifo_name, fifo_err_path[0][path_key]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:315:        path2 = cfg.edn_vif.fifo_err_path(fifo_name, fifo_err_path[1][path_key]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:324:      sfifo_rescmd_err_test, sfifo_gencmd_err_test, edn_ack_sm_err_test,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:325:      edn_main_sm_err_test, edn_cntr_err_test, fifo_write_err_test, fifo_read_err_test,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_vseq_list.sv:11:`include "edn_intr_vseq.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:14:    do_edn_init = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:23:  // For each round, randomly enable EDN to make sure the EDN won't provide valid response during
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:51:    end else if (!uvm_re_match("*.u_edn_ack_sm_ep*", if_proxy.path)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:52:      csr_rd_check(.ptr(ral.err_code.edn_ack_sm_err), .compare_value(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:89:    send_edn_requests_during_fatal_alerts();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:92:  virtual task send_edn_requests_during_fatal_alerts();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:96:    bit [MAX_NUM_ENDPOINTS-1:0] send_edn_reqs = $urandom();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:98:    `uvm_info(`gfn, $sformatf("Send %0h EDN reqs during fatal alert", send_edn_reqs), UVM_HIGH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:100:    foreach (send_edn_reqs[i]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:101:      if (send_edn_reqs[i]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:114:                  uvm_hdl_read($sformatf("%0s[%0d].edn_req", "tb.dut.u_edn_core.edn_i", index),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:131:  `define RESCMD_FIFO tb.dut.u_edn_core.u_prim_fifo_sync_rescmd
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:132:  `define GENCMD_FIFO tb.dut.u_edn_core.u_prim_fifo_sync_gencmd
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:5:// Test recoverable alerts with invalid mubi data type inputs and edn_bus_cmp_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:108:        if (!uvm_hdl_read("tb.dut.u_edn_core.cs_cmd_req_vld_out_d", valid_d)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:326:    `DV_SPINWAIT_EXIT(`DV_CHECK(uvm_hdl_force(cfg.edn_vif.genbits_valid_path(), 1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:328:                      `DV_CHECK(uvm_hdl_release(cfg.edn_vif.genbits_valid_path()));,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:409:  task test_edn_bus_cmp_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:462:    exp_recov_alert_sts[edn_bus_cmp_alert] = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:467:  endtask // edn_bus_cmp_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:521:    // Stop clearing the EDN FIFOs.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:537:    // Disable the EDN and clear the FIFOs.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:552:    // edn_bus_cmp_alert test, verify EDN.CS_RDATA.BUS.CONSISTENCY
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:553:    test_edn_bus_cmp_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:7:class edn_intr_vseq extends edn_base_vseq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:8:  `uvm_object_utils(edn_intr_vseq)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:50:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_rescmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:51:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_gencmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:65:          fifo_forced_paths[i] = cfg.edn_vif.fifo_err_path(fifo_base_path, path_exts[i]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:68:                            ral.intr_state.edn_fatal_err, 1'b1, cfg.which_fifo_err);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:70:      edn_ack_sm_error, edn_main_sm_error: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:98:endclass : edn_intr_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:12:  mailbox #(bit) mbox_kill_endpoint_reqs, mbox_kill_edn_init;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:83:    mbox_kill_edn_init = new();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:102:        mbox_kill_edn_init.put(1'b1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:110:        void'(mbox_kill_edn_init.try_get(unused));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:117:        edn_init();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:126:  virtual task edn_init(string reset_kind = "HARD");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:130:        super.edn_init();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:139:        mbox_kill_edn_init.get(unused);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:140:      , "Killed edn_init thread."
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:145:    bit [MAX_NUM_ENDPOINTS-1:0] edn_reqs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:150:    `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(edn_reqs, $countones(edn_reqs) == cfg.num_endpoints;)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:156:      if (edn_reqs[j]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:41:    if (!uvm_config_db#(virtual edn_if)::get(this, "", "edn_vif", cfg.edn_vif)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.core:16:      - edn_if.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.core:29:      - seq_lib/edn_intr_vseq.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:9:interface edn_if(input clk, input rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:22:      "edn_ack_sm": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:24:        return {core_path, ep_blk_path, ".u_edn_ack_sm_ep.state_q"};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:28:      default: `uvm_fatal("edn_if", "Invalid sm name!")
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:44:endinterface // edn_if
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:89:      name: edn_intr
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:90:      uvm_test: edn_intr_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:91:      uvm_test_seq: edn_intr_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_err_test.sv:5:class edn_err_test extends edn_intr_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test.core:17:      - edn_intr_test.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_intr_test.sv:5:class edn_intr_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_intr_test.sv:7:  `uvm_component_utils(edn_intr_test)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_intr_test.sv:19:endclass : edn_intr_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:24:  `include "edn_intr_test.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_bind.sv:10:    .ep_req   ({edn_i[6].edn_req, edn_i[5].edn_req, edn_i[4].edn_req, edn_i[3].edn_req,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_bind.sv:11:                edn_i[2].edn_req, edn_i[1].edn_req, edn_i[0].edn_req})
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_env_pkg.sv.tpl:70:  parameter uint NUM_SRAM_EDN_REQ = 12;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_env_pkg.sv.tpl:71:  parameter uint NUM_OTBN_EDN_REQ = 10;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:32:  bit [EDN_BUS_WIDTH-1:0]     edn_data_q[$];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:94:      process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:359:  virtual task process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:361:      push_pull_item#(.DeviceDataWidth(EDN_DATA_WIDTH)) edn_item;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:362:      edn_fifos[0].get(edn_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:363:      edn_data_q.push_back(edn_item.d_data[EDN_BUS_WIDTH-1:0]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:388:      if (edn_data_q.size() == NUM_OTBN_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:418:      end else if ((edn_data_q.size() - NUM_OTBN_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:495:          if (edn_data_q.size() == NUM_SRAM_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:520:          end else if ((edn_data_q.size() - NUM_SRAM_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl.hjson:54:    {clock: "clk_edn_i", reset: "rst_edn_ni"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl.hjson.tpl:64:    {clock: "clk_edn_i", reset: "rst_edn_ni"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:32:  output logic                                       edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:33:  input                                              edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:353:  logic edn_req_d, edn_req_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:354:  assign edn_req_o = edn_req_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:373:    edn_req_d = edn_req_q & ~edn_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:446:        edn_req_d = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:447:        if (edn_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:526:        edn_req_d = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:527:        if (edn_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:579:      edn_req_q     <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:583:      edn_req_q     <= edn_req_d;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:592:  `ASSERT_KNOWN(EdnReqKnown_A,             edn_req_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:29:  logic                                              clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:31:  output edn_pkg::edn_req_t                          edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:32:  input  edn_pkg::edn_rsp_t                          edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:637:  logic lfsr_edn_req, lfsr_edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:652:    .edn_req_o          ( lfsr_edn_req              ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:653:    .edn_ack_i          ( lfsr_edn_ack              ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:690:  logic edn_req, edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:691:  logic key_edn_req, key_edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:699:    .req_i     ( {lfsr_edn_req, key_edn_req} ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:701:    .gnt_o     ( {lfsr_edn_ack, key_edn_ack} ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:703:    .valid_o   ( edn_req                     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:705:    .ready_i   ( edn_ack                     )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:710:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:712:  ) u_prim_edn_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:716:    .req_i     ( edn_req             ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:717:    .ack_o     ( edn_ack             ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:721:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:723:    .edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:724:    .edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:1103:    .edn_req_o               ( key_edn_req             ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:1104:    .edn_ack_i               ( key_edn_ack             ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:41:  output logic                     edn_req_o,          // request to EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:42:  input                            edn_ack_i,          // ack from EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:73:                        (edn_req_o) ? reseed_cnt_q        :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:77:  assign edn_req_o = (reseed_cnt_q >= LfsrUsageThreshold);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:78:  assign reseed_en = edn_req_o & edn_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:391:  `ASSERT_KNOWN(EdnReqKnown_A,      edn_req_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl.core:23:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/tb.sv:70:  // edn_clk, edn_rst_n and edn_if are defined and driven in below macro
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/tb.sv:71:  `DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/tb.sv:95:    .clk_edn_i                  (edn_clk    ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/tb.sv:96:    .rst_edn_ni                 (edn_rst_n  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/tb.sv:97:    .edn_o                      (edn_if[0].req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/tb.sv:98:    .edn_i                      ({edn_if[0].ack, edn_if[0].d_data}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:20:  bit [EDN_BUS_WIDTH-1:0]     edn_data_q[$];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:82:      process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:354:  virtual task process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:356:      push_pull_item#(.DeviceDataWidth(EDN_DATA_WIDTH)) edn_item;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:357:      edn_fifos[0].get(edn_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:358:      edn_data_q.push_back(edn_item.d_data[EDN_BUS_WIDTH-1:0]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:383:      if (edn_data_q.size() == NUM_OTBN_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:413:      end else if ((edn_data_q.size() - NUM_OTBN_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:490:          if (edn_data_q.size() == NUM_SRAM_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:515:          end else if ((edn_data_q.size() - NUM_SRAM_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_env_pkg.sv:65:  parameter uint NUM_SRAM_EDN_REQ = 12;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_env_pkg.sv:66:  parameter uint NUM_OTBN_EDN_REQ = 10;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/keymgr.core:13:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/data/keymgr.hjson:34:    {clock: "clk_edn_i", reset: "rst_edn_ni"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr.sv:37:  input clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr.sv:68:  output edn_pkg::edn_req_t edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr.sv:69:  input edn_pkg::edn_rsp_t edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr.sv:194:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr.sv:200:    .edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr.sv:201:    .edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:13:  input clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:25:  output edn_pkg::edn_req_t edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:26:  input edn_pkg::edn_rsp_t edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:38:  logic edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:39:  logic edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:43:  assign edn_done = edn_req & edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:50:      edn_req <= '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:52:      edn_req <= '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:53:    end else if (!edn_req && (reseed_req_i || local_req)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:55:      edn_req <= 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:59:  assign seed_en_o = edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:60:  assign reseed_ack_o = reseed_req_i & edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:63:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:65:  ) u_edn_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:69:    .req_i(edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:70:    .ack_o(edn_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:74:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:76:    .edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:77:    .edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:33:  // edn_clk, edn_rst_n and edn_if are defined and driven in below macro
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:34:  `DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:36:  assign keymgr_if.edn_clk   = edn_if[0].clk;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:37:  assign keymgr_if.edn_rst_n = edn_if[0].rst_n;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:38:  assign keymgr_if.edn_req   = edn_if[0].req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:39:  assign keymgr_if.edn_ack   = edn_if[0].ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:51:    .clk_edn_i            (edn_clk       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:52:    .rst_edn_ni           (edn_rst_n     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:64:    .edn_o                (edn_if[0].req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:65:    .edn_i                ({edn_if[0].ack, edn_if[0].d_data}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_scoreboard.sv:567:                  `DV_CHECK_EQ(edn_fifos[0].is_empty(), 1)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_scoreboard.sv:689:              `DV_CHECK_EQ(edn_fifos[0].used(), 2)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_scoreboard.sv:698:          cfg.keymgr_vif.edn_interval = `gmv(ral.reseed_interval_shadowed.val);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:38:  wire edn_clk, edn_rst_n, edn_req, edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:73:  bit start_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:74:  // keymgr will request edn twice for 64 bit data each time, use this to indicate if it's first or
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:76:  bit edn_req_cnt;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:80:  int edn_interval;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:82:  bit edn_req_sync;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:83:  bit edn_req_ack_sync;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:84:  bit edn_req_ack_sync_done;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:85:  bit edn_req_ack_sync_done_qq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:144:    edn_interval  = 'h100;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:145:    start_edn_req = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:323:  function automatic void update_edn_tolerance_upd(int edn_clk, int main_clk);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:324:    if ((main_clk/edn_clk) * 10 > edn_tolerance_upd) edn_tolerance_upd = (main_clk/edn_clk) * 10;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:590:  always @(posedge edn_clk or negedge edn_rst_n) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:591:    if (!edn_rst_n) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:592:      edn_req_sync <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:593:      edn_req_ack_sync <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:594:    end else if (edn_req_ack_sync_done) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:595:      edn_req_sync <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:596:      edn_req_ack_sync <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:597:    end else if (edn_req && !edn_req_sync) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:598:      edn_req_sync <= 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:599:    end else if (edn_req & edn_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:600:      edn_req_ack_sync <= 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:604:  // use start_edn_req to skip checking 1st EDN req as it's triggered by advance cmd
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:607:      edn_req_ack_sync_done <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:608:      start_edn_req <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:609:    end else if (edn_req_ack_sync && !edn_req_ack_sync_done) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:610:      edn_req_ack_sync_done <= 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:611:      start_edn_req <= 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:612:    end else if (!edn_req_ack_sync) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:613:      edn_req_ack_sync_done <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:619:      edn_req_ack_sync_done_qq <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:621:      edn_req_ack_sync_done_qq <= edn_req_ack_sync_done;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:626:  assign edn_wait_cnt_incr = lfsr_en && (!edn_req_sync || (edn_req_sync && edn_req_ack_sync));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:629:  assign edn_wait_cnt_clr = edn_req_ack_sync_done & !edn_req_ack_sync_done_qq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:644:      edn_req_cnt <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:646:                          @(negedge edn_req_ack_sync_done);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:647:                          edn_req_cnt <= edn_req_cnt + 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:657:  `ASSERT(CheckEdn1stReq, $rose(edn_req_sync) && edn_req_cnt == 0 && start_edn_req |->
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:658:          (edn_wait_cnt >= edn_interval) && (edn_wait_cnt - edn_interval < edn_tolerance_upd),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:661:  `ASSERT(CheckEdn2ndReq, $rose(edn_req_sync) && edn_req_cnt == 1 |->
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/seq_lib/keymgr_base_vseq.sv:59:    cfg.keymgr_vif.update_edn_tolerance_upd(cfg.edn_clk_freq_mhz, cfg.clk_freq_mhz);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/data/rv_core_ibex.hjson:29:             {clock: "clk_edn_i", reset: "rst_edn_ni"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/data/rv_core_ibex.hjson:895:              Random bits taken from the EDN. !!RND_STATUS.RND_DATA_VALID
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:48:  input  logic        clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:101:  output edn_pkg::edn_req_t edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:102:  input edn_pkg::edn_rsp_t edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:786:  logic edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:788:  logic edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:800:    end else if (edn_req && edn_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:819:  assign edn_req = ~rnd_valid_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:821:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:823:  ) u_edn_if (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:827:    .req_i(edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:828:    .ack_o(edn_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:832:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:834:    .edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:835:    .edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rv_core_ibex.core:19:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/data/aes.hjson:32:    {clock: "clk_edn_i", reset: "rst_edn_ni", idle: "idle_o"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_pkg.sv:80:  SBoxImplCanrightMaskedNoreuse, // First-order masked Canright S-Box without mask reuse,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:50:  input  logic                                      clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:52:  output edn_pkg::edn_req_t                         edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:53:  input  edn_pkg::edn_rsp_t                         edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:76:  logic                      edn_req_int;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:77:  logic                      edn_req_hold_d, edn_req_hold_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:78:  logic                      edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:79:  logic                      edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:130:  assign edn_req_int          = entropy_clearing_req | entropy_masking_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:132:  assign entropy_clearing_ack =  entropy_clearing_req & edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:133:  assign entropy_masking_ack  = ~entropy_clearing_req & entropy_masking_req & edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:139:  assign edn_req        = edn_req_int | edn_req_hold_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:140:  assign edn_req_hold_d = (edn_req_hold_q | edn_req) & ~edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:141:  always_ff @(posedge clk_i or negedge rst_ni) begin : edn_req_reg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:143:      edn_req_hold_q <= '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:145:      edn_req_hold_q <= edn_req_hold_d;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:157:    .clk_dst_i  ( clk_edn_i     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:160:    .src_req_i  ( edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:161:    .src_ack_o  ( edn_ack       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:162:    .dst_req_o  ( edn_o.edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:163:    .dst_ack_i  ( edn_i.edn_ack ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:164:    .data_i     ( edn_i.edn_bus ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:168:  assign unused_edn_fips = edn_i.edn_fips;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:251:  `ASSERT_KNOWN(EdnReqKnown, edn_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:41:  logic edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:90:    .clk_edn_i       (clk_i),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:91:    .rst_edn_ni      (rst_ni),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:92:    .edn_o           (edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:93:    .edn_i           ({edn_req, 1'b1, 32'h12345678}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:18:  wire                                    edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:35:  // edn_clk, edn_rst_n and edn_if is defined and driven in below macro
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:36:  `DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:58:    .clk_edn_i        ( edn_clk                           ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:59:    .rst_edn_ni       ( edn_rst_n                         ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:60:    .edn_o            ( edn_if[0].req                     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:61:    .edn_i            ( {edn_if[0].ack, edn_if[0].d_data} ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:36:    {clock: "clk_edn_i", reset: "rst_edn_ni", idle: "idle_o"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:45:  input clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:63:  output edn_pkg::edn_req_t entropy_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:619:  //   processing a block or waiting for fresh entropy from EDN, it always empties the message FIFO
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1236:      .clk_dst_i (clk_edn_i),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1241:      .dst_req_o (entropy_o.edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1242:      .dst_ack_i (entropy_i.edn_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1243:      .data_i    (entropy_i.edn_bus),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:38:  //// SW sets ready bit when EDN is ready to accept requests through its app.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:127:    // RandEdnReq state can be transit from StRandReset or from StRandReady
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/kmac.core:23:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:42:  // edn_clk, edn_rst_n and edn_if is defined and driven in below macro
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:43:  `DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:86:    .clk_edn_i          (edn_clk                           ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:87:    .rst_edn_ni         (edn_rst_n                         ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:88:    .entropy_o          (edn_if[0].req                     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:89:    .entropy_i          ({edn_if[0].ack, edn_if[0].d_data} )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_scoreboard.sv:64:  // to indicate that we are now waiting on the EDN to return valid entropy
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_scoreboard.sv:225:    push_pull_agent_pkg::push_pull_item #(.DeviceDataWidth(cip_base_pkg::EDN_DATA_WIDTH)) edn_item;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_scoreboard.sv:232:          // Entropy interface is native 32 bits - prim_edn_req component internally
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_scoreboard.sv:236:            edn_fifos[0].get(edn_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_edn_timeout_error_vseq.sv:39:    $assertoff(0, "tb.edn_if[0].ReqHighUntilAck_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_edn_timeout_error_vseq.sv:40:    $assertoff(0, "tb.edn_if[0].AckAssertedOnlyWhenReqAsserted_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:270:          (cfg.edn_clk_freq_mhz / cfg.clk_freq_mhz + 1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:784:        cfg.edn_clk_rst_vif.wait_clks(2 * cfg.m_edn_pull_agent_cfgs[0].device_delay_max);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_common_vseq.sv:25:      $assertoff(0, "tb.edn_if[0].ReqHighUntilAck_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_common_vseq.sv:26:      $assertoff(0, "tb.edn_if[0].AckAssertedOnlyWhenReqAsserted_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_lc_escalation_vseq.sv:13:    $assertoff(0, "tb.edn_if[0].ReqHighUntilAck_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_lc_escalation_vseq.sv:14:    $assertoff(0, "tb.edn_if[0].AckAssertedOnlyWhenReqAsserted_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_edn_req.core:6:name: "lowrisc:prim:edn_req:0.1"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_edn_req.core:15:      - rtl/prim_edn_req.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:16:module prim_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:46:  input                       clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:48:  output edn_pkg::edn_req_t   edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:49:  input  edn_pkg::edn_rsp_t   edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:58:  localparam int SyncWidth = $bits({edn_i.edn_fips, edn_i.edn_bus});
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:67:    .clk_dst_i  ( clk_edn_i                       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:72:    .dst_req_o  ( edn_o.edn_req                   ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:73:    .dst_ack_i  ( edn_i.edn_ack                   ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:74:    .data_i     ( {edn_i.edn_fips, edn_i.edn_bus} ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:155:  // Check EDN data is valid: Not all zeros, all ones, or not the same as previous data.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:215:endmodule : prim_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:35:  csrng_if  csrng_if[NUM_HW_APPS](.clk(clk), .rst_n(edn_disable === 1'b1 ? 1'b0 : rst_n));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_cmds_vseq.sv:168:          cfg.clk_rst_vif.wait_clks(cfg.disable_edn_before_csrng_clks);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_cmds_vseq.sv:188:          cfg.clk_rst_vif.wait_clks(cfg.enable_csrng_before_edn_clks);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_alert_vseq.sv:100:    send_cmd_req(cfg.which_app_err_alert, cs_item, .edn_rst_as_ack(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_alert_vseq.sv:109:    send_cmd_req(cfg.which_app_err_alert, cs_item, .edn_rst_as_ack(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_alert_vseq.sv:121:      send_cmd_req(cfg.which_app_err_alert, cs_item, .edn_rst_as_ack(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:71:    csr_spinwait_or_edn_rst_n(.ptr(ral.intr_state.cs_cmd_req_done), .exp_data(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:79:    return cfg.m_edn_agent_cfg[0].vif.rst_n === 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:82:  // Wait for a CSR to contain an expected value or EDN to be reset, whichever happens first.  This
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:85:  task automatic csr_spinwait_or_edn_rst_n(input uvm_object ptr, input uvm_reg_data_t exp_data);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:98:  task send_cmd_req(uint app, csrng_item cs_item, bit await_response=1'b1, bit edn_rst_as_ack=1'b1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:121:        if (edn_rst_as_ack) cfg.m_edn_agent_cfg[app].vif.wait_cmd_ack_or_rst_n();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:129:      csr_spinwait_or_edn_rst_n(.ptr(ral.sw_cmd_sts.cmd_rdy), .exp_data(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:144:        csr_spinwait_or_edn_rst_n(.ptr(ral.sw_cmd_sts.cmd_rdy), .exp_data(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_base_vseq.sv:158:          csr_spinwait_or_edn_rst_n(.ptr(ral.genbits_vld.genbits_vld), .exp_data(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:34:       min_disable_edn_before_csrng_clks, max_disable_edn_before_csrng_clks,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:38:       min_enable_csrng_before_edn_clks, max_enable_csrng_before_edn_clks;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:168:  constraint edn_enable_clks_c {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:175:  rand uint disable_edn_before_csrng_clks;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:176:  constraint disable_edn_before_csrng_clks_c {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:177:    disable_edn_before_csrng_clks >= min_disable_edn_before_csrng_clks;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:178:    disable_edn_before_csrng_clks <= max_disable_edn_before_csrng_clks;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:205:  rand uint enable_csrng_before_edn_clks;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:206:  constraint enable_csrng_before_edn_clks_c {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:207:    enable_csrng_before_edn_clks >= min_enable_csrng_before_edn_clks;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:208:    enable_csrng_before_edn_clks <= max_enable_csrng_before_edn_clks;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:215:    `DV_CHECK_MEMBER_RANDOMIZE_FATAL(disable_edn_before_csrng_clks)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_cfg.sv:219:    `DV_CHECK_MEMBER_RANDOMIZE_FATAL(enable_csrng_before_edn_clks)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env.sv:80:        m_edn_agent[i].monitor.analysis_port.connect(scoreboard.csrng_cmd_fifo[i].analysis_export);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tests/csrng_cmds_test.sv:23:    cfg.min_disable_edn_before_csrng_clks = 10;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tests/csrng_cmds_test.sv:24:    cfg.max_disable_edn_before_csrng_clks = 200;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tests/csrng_cmds_test.sv:31:    cfg.min_enable_csrng_before_edn_clks = 10;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tests/csrng_cmds_test.sv:32:    cfg.max_enable_csrng_before_edn_clks = 200;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/data/otbn.hjson:46:    {clock: "clk_edn_i", reset: "rst_edn_ni", idle: "idle_o"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:57:  input                     clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:59:  output edn_pkg::edn_req_t edn_rnd_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:62:  output edn_pkg::edn_req_t edn_urnd_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1043:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1057:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1059:    .edn_o      ( edn_rnd_o ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1060:    .edn_i      ( edn_rnd_i )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1063:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1075:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1077:    .edn_o      ( edn_urnd_o    ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1078:    .edn_i      ( edn_urnd_i    )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1378:  `ASSERT_KNOWN(EdnRndOKnown_A, edn_rnd_o, clk_edn_i, !rst_edn_ni)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1379:  `ASSERT_KNOWN(EdnUrndOKnown_A, edn_urnd_o, clk_edn_i, !rst_edn_ni)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn_rnd.sv:88:  // RND becomes valid when EDN request completes and provides new bits. Valid is cleared when OTBN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn_rnd.sv:92:      edn_rnd_req_complete && !edn_rnd_data_ignore_q ? 1'b1 : rnd_valid_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn_rnd.sv:104:  assign edn_rnd_req_start = (rnd_prefetch_req_i | rnd_req_i | rnd_req_queued_q) & ~rnd_valid_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:21:  input  edn_req_t edn_req_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:25:  output             edn_ack_o
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:28:  assign edn_rsp_o.edn_ack  = edn_req_active && !edn_req_counter[0];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:32:      edn_rsp_o.edn_bus  = edn_req_counter[1] ? 32'hCCCC_CCCC : 32'hBBBB_BBBB;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:34:      edn_rsp_o.edn_bus  = edn_req_counter[1] ? 32'hAAAA_AAAA : 32'h9999_9999;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:40:  logic [DelayWidth-1:0] edn_req_counter;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:41:  logic                  edn_req_active;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:42:  logic                  edn_req_complete;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:44:  assign edn_req_complete = edn_req_counter == MaxDelay[DelayWidth-1:0];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:45:  assign edn_ack_o        = edn_req_complete;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:49:    if (edn_req_complete) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:58:      edn_req_counter <= '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:59:      edn_req_active  <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:63:      if (edn_req_active) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:64:        edn_req_counter <= edn_req_counter + 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:67:      if (edn_req_i.edn_req & ~edn_req_active) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:68:        edn_req_active <= 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:71:      if (edn_req_complete) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_mock_edn.sv:72:        edn_req_active <= 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:54:  logic                     edn_rnd_data_valid;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:55:  logic                     edn_urnd_data_valid;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:133:  edn_req_t rnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:136:  assign rnd_req.edn_req = edn_rnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:145:    .edn_req_i  ( rnd_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:149:    .edn_ack_o  ( edn_rnd_ack  )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:152:  assign edn_rnd_data_valid = edn_rnd_req & edn_rnd_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:154:  edn_req_t urnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:157:  assign urnd_req.edn_req = edn_urnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:166:    .edn_req_i  ( urnd_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:169:    .edn_ack_o  ( edn_urnd_ack  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:173:  assign edn_urnd_data_valid = edn_urnd_req & edn_urnd_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:368:    .clk_edn_i             ( IO_CLK ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:370:    .rst_edn_ni            ( IO_RST_N ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:382:    .edn_rnd_cdc_done_i    ( edn_rnd_data_valid ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:386:    .edn_urnd_cdc_done_i   ( edn_urnd_data_valid ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:83:  // edn_clk, edn_rst_n and edn_if is defined and driven in below macro
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:84:  `DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:113:    .clk_edn_i (edn_clk),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:114:    .rst_edn_ni(edn_rst_n),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:116:    .edn_rnd_o (edn_if[RndEdnIdx].req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:117:    .edn_rnd_i ({edn_if[RndEdnIdx].ack, edn_if[RndEdnIdx].d_data}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:119:    .edn_urnd_o(edn_if[UrndEdnIdx].req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:120:    .edn_urnd_i({edn_if[UrndEdnIdx].ack, edn_if[UrndEdnIdx].d_data}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:207:    .clk_edn_i (edn_clk),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:209:    .rst_edn_ni(edn_rst_n),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:219:    .edn_rnd_i         ({edn_if[RndEdnIdx].ack, edn_if[RndEdnIdx].d_data}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:223:    .edn_urnd_i         ({edn_if[UrndEdnIdx].ack, edn_if[UrndEdnIdx].d_data}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/tb.sv:290:  `ASSERT(MatchingReqRND_A, dut.u_otbn_core.edn_rnd_req_o == edn_rnd_req_model, clk, !rst_n)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/otbn_env_cfg.sv:125:    bit [cip_base_pkg::EDN_BUS_WIDTH-1:0] entropy;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/otbn_env_cfg.sv:133:  function logic poll_rnd_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/otbn_env_pkg.sv:96:  } edn_idx_e;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_base_vseq.sv:363:        wait(cfg.edn_clk_rst_vif.rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_base_vseq.sv:367:          repeat (32) @(cfg.edn_clk_rst_vif.cbn);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_base_vseq.sv:576:      if (cfg.poll_rnd_edn_req()) cfg.gen_rnd_edn_rsp();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_base_vseq.sv:898:  protected task wait_edn_beat(edn_idx_e iface_idx, int max_wait_before);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_base_vseq.sv:919:   protected task wait_edn_reseed(edn_idx_e iface_idx, int max_wait_before);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_urnd_err_vseq.sv:13:    // Inject error on signal after `prim_edn_req`, which may at some point implement its own
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_rnd_sec_cm_vseq.sv:26:      bit [cip_base_pkg::EDN_BUS_WIDTH-1:0] entropy;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_rnd_sec_cm_vseq.sv:29:      if(cfg.poll_rnd_edn_req() && ~cfg.rnd_vif.edn_rnd_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_rnd_sec_cm_vseq.sv:45:          repeat (otbn_pkg::EdnDataWidth/cip_base_pkg::EDN_BUS_WIDTH - 1)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:28:  input  logic               clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:42:  input  logic               edn_rnd_cdc_done_i, // RND from EDN is valid (DUT perspective)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:46:  input  logic               edn_urnd_cdc_done_i, // URND seed from EDN is valid (DUT perspective)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:262:  always_ff @(posedge clk_edn_i or negedge rst_edn_ni) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:268:      if (edn_rnd_i.edn_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:269:        failed_rnd_step <= (otbn_model_edn_rnd_step(model_handle, edn_rnd_i.edn_bus,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:272:      if (edn_urnd_i.edn_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:273:        failed_urnd_step <= (otbn_model_edn_urnd_step(model_handle, edn_urnd_i.edn_bus) != 0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/otbn.core:56:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/data/ascon.hjson:22:    {clock: "clk_edn_i", reset: "rst_edn_ni", idle: "idle_o"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:24:  input  logic              clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:26:  output edn_pkg::edn_req_t edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:27:  input  edn_pkg::edn_rsp_t edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:48:  logic                    edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:49:  logic                    edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:95:    .clk_dst_i  ( clk_edn_i     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:98:    .src_req_i  ( edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:99:    .src_ack_o  ( edn_ack       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:100:    .dst_req_o  ( edn_o.edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:101:    .dst_ack_i  ( edn_i.edn_ack ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:102:    .data_i     ( edn_i.edn_bus ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:107:  assign unused_edn_fips = edn_i.edn_fips;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:111:  logic                      unused_edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:113:  assign edn_req = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:114:  assign unused_edn_ack = edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/tb/alert_handler_ping_timer_bind_fpv.sv:13:    .edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/tb/alert_handler_ping_timer_bind_fpv.sv:14:    .edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:11:  output logic                   edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:12:  input                          edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:33:    .edn_req_o         ,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:34:    .edn_ack_i         ,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/vip/alert_handler_ping_timer_assert_fpv.sv:13:  input                   edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/fpv/vip/alert_handler_ping_timer_assert_fpv.sv:14:  input                   edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/data/alert_handler_testplan.hjson:268:      name: num_edn_reqs_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/data/alert_handler.hjson.tpl:26:    {clock: "clk_edn_i", reset: "rst_edn_ni"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler_ping_timer.sv:37:  output logic                     edn_req_o,          // request to EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler_ping_timer.sv:38:  input                            edn_ack_i,          // ack from EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler_ping_timer.sv:81:  assign edn_req_o = (reseed_timer_q == '0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler_ping_timer.sv:82:  assign reseed_en = edn_req_o & edn_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:21:  input                                    clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:38:  output edn_pkg::edn_req_t                edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:39:  input  edn_pkg::edn_rsp_t                edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:98:  logic edn_req, edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:101:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:103:  ) u_edn_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:108:    .req_i       ( edn_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:109:    .ack_o       ( edn_ack  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:114:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:116:    .edn_o       ( edn_o    ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:117:    .edn_i       ( edn_i    )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:126:    .edn_req_o          ( edn_req                        ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:127:    .edn_ack_i          ( edn_ack                        ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/rtl/alert_handler.sv:322:  `ASSERT_KNOWN(EdnKnownO_A,       edn_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/tb/tb.sv:70:  // edn_clk, edn_rst_n and edn_if are defined and driven in below macro
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/tb/tb.sv:71:  `DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/tb/tb.sv:78:    .clk_edn_i            ( edn_clk       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/tb/tb.sv:79:    .rst_edn_ni           ( edn_rst_n     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/tb/tb.sv:89:    .edn_o                ( edn_if[0].req    ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/tb/tb.sv:90:    .edn_i                ( {edn_if[0].ack, edn_if[0].d_data} ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_env_cov.sv:138:  covergroup num_edn_reqs_cg with function sample(int num_edn_reqs);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_env_cov.sv:139:    num_edn_reqs_cp: coverpoint num_edn_reqs {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_env_cov.sv:175:    num_edn_reqs_cg = new();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:75:      process_edn_fifos();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:161:  virtual task process_edn_fifos();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:163:      int num_edn_reqs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:168:             check_edn_request_cycles();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:169:             num_edn_reqs++;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:170:            if (cfg.en_cov) cov.num_edn_reqs_cg.sample(num_edn_reqs);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:174:            num_edn_reqs = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:182:  virtual task check_edn_request_cycles();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:188:            while (edn_wait_cycles < MAX_EDN_REQ_WAIT_CYCLES) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:195:            push_pull_item#(.DeviceDataWidth(EDN_DATA_WIDTH)) edn_item;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:196:            edn_fifos[0].get(edn_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_scoreboard.sv:247:          // add an extra cycle for synchronizers from clk_edn to clk
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/dv/env/alert_handler_env_pkg.sv:43:  parameter uint MAX_EDN_REQ_WAIT_CYCLES   = 600_000;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/alert_handler_component.core:16:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/doc/theory_of_operation.md.tpl:52:`edn_o`                  | `output`         | `otp_edn_req_t`           | Entropy request to the entropy distribution network for LFSR reseeding and ephemeral key derivation.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/doc/theory_of_operation.md.tpl:53:`edn_i`                  | `input`          | `otp_edn_rsp_t`           | Entropy acknowledgment to the entropy distribution network for LFSR reseeding and ephemeral key derivation.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/doc/theory_of_operation.md.tpl:65:Therefore, the alert handler is connected to the entropy distribution network via the `edn_i/o` signals.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:80:  output logic edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:81:  input edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:415:    edn_req_o = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:505:        edn_req_o = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:506:        if(edn_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/rtl/flash_ctrl.sv.tpl:474:    .edn_req_o(lfsr_seed_en),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/rtl/flash_ctrl.sv.tpl:475:    .edn_ack_i(1'b1),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/common_ifs/entropy_subsys_fifo_exception_if.sv:6:// entropy complex (entropy_src, CSRNG, EDN) fifos
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:43:  // EDN clk freq setting, if EDN is present.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:44:  rand uint edn_clk_freq_mhz;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:45:  rand clk_freq_diff_e tlul_and_edn_clk_freq_diff;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:47:  // Common interfaces - interrupts, alerts, edn clk.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:50:  virtual clk_rst_if  edn_clk_rst_vif;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:79:  constraint edn_clk_freq_mhz_c {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:80:    solve tlul_and_edn_clk_freq_diff before edn_clk_freq_mhz;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:82:    if (tlul_and_edn_clk_freq_diff == ClkFreqDiffNone) {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:83:      edn_clk_freq_mhz == clk_freq_mhz;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:84:    } else if (tlul_and_edn_clk_freq_diff == ClkFreqDiffSmall) {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:85:      edn_clk_freq_mhz != clk_freq_mhz;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:89:      // cast to `int`, as edn_clk_freq_mhz and clk_freq_mhz are unsigned.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:90:      int'(edn_clk_freq_mhz - clk_freq_mhz) inside {[-2 : 2]};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:91:    } else if (tlul_and_edn_clk_freq_diff == ClkFreqDiffBig) {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:93:      !(int'(edn_clk_freq_mhz - clk_freq_mhz) inside {[-70 : 70]});
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cfg.sv:96:    `DV_COMMON_CLK_CONSTRAINT(edn_clk_freq_mhz)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:19:  // EDN fifo
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:20:  uvm_tlm_analysis_fifo #(push_pull_item#(.DeviceDataWidth(EDN_DATA_WIDTH))) edn_fifos[];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:76:    edn_fifos = new[cfg.num_edn];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:78:      edn_fifos[i] = new($sformatf("edn_fifos[%0d]", i), this);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:647:    foreach (edn_fifos[i]) edn_fifos[i].flush();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:655:      wait(cfg.clk_rst_vif.rst_n && cfg.edn_clk_rst_vif.rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:657:        @(cfg.clk_rst_vif.rst_n or cfg.edn_clk_rst_vif.rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_scoreboard.sv:658:        cov.resets_cg.sample({cfg.clk_rst_vif.rst_n, cfg.edn_clk_rst_vif.rst_n});
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env_cov.sv:224:    if (cfg.num_edn) resets_cg = new("dut_and_edn_rsts");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env.sv:86:      if (!uvm_config_db#(virtual clk_rst_if)::get(this, "", "edn_clk_rst_vif",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env.sv:87:          cfg.edn_clk_rst_vif)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env.sv:88:        `uvm_fatal(get_full_name(), "failed to get edn_clk_rst_vif from uvm_config_db")
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env.sv:90:      cfg.edn_clk_rst_vif.set_freq_mhz(cfg.edn_clk_freq_mhz);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_env.sv:157:      m_edn_pull_agent[i].monitor.analysis_port.connect(scoreboard.edn_fifos[i].analysis_export);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/seq_lib/cip_base_vseq.sv:155:    if (cfg.num_edn && kind == "HARD") cfg.edn_clk_rst_vif.apply_reset();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/seq_lib/cip_base_vseq.sv:160:      cfg.edn_clk_rst_vif.drive_rst_pin(0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/seq_lib/cip_base_vseq.sv:161:      reset_duration_ps = max2(reset_duration_ps, cfg.edn_clk_rst_vif.clk_period_ps);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/seq_lib/cip_base_vseq.sv:164:    if (cfg.num_edn) cfg.edn_clk_rst_vif.drive_rst_pin(1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:26:// Declare edn clock, reset and push_pull_if. Connect them and set edn_clk_rst_if and edn_if for
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:29:`ifndef DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:30:`define DV_EDN_IF_CONNECT \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:31:  wire edn_rst_n; \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:32:  wire edn_clk; \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:33:  clk_rst_if edn_clk_rst_if(.clk(edn_clk), .rst_n(edn_rst_n)); \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:34:  push_pull_if #(.DeviceDataWidth(cip_base_pkg::EDN_DATA_WIDTH)) edn_if[NUM_EDN]( \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:35:  .clk(edn_clk), \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:36:  .rst_n(edn_rst_n)); \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:38:    edn_clk_rst_if.set_active(); \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:39:    uvm_config_db#(virtual clk_rst_if)::set(null, "*.env", "edn_clk_rst_vif", edn_clk_rst_if); \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_macros.svh:44:                           set(null, $sformatf("*env.m_edn_pull_agent[%0d]", i), "vif", edn_if[i]); \
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_pkg.sv:28:  parameter uint EDN_BUS_WIDTH = 32;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_base_pkg.sv:29:  parameter uint EDN_DATA_WIDTH = EDN_BUS_WIDTH + 1; // 32 bits bus data, 1 bit fips
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_englishbreakfast/data/top_englishbreakfast.hjson:382:      clock_srcs: {clk_i: "main", clk_edn_i: "main"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_englishbreakfast/data/top_englishbreakfast.hjson:454:                   clk_edn_i: "main",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_englishbreakfast/rtl/chip_englishbreakfast_verilator.sv:183:    .ast_edn_req_i                ( '0               ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_bind_fpv.sv:13:    .edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_bind_fpv.sv:14:    .edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:11:  output logic                   edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:12:  input                          edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:33:    .edn_req_o         ,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:34:    .edn_ack_i         ,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/vip/alert_handler_ping_timer_assert_fpv.sv:13:  input                   edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/vip/alert_handler_ping_timer_assert_fpv.sv:14:  input                   edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/data/alert_handler.hjson:23:    {clock: "clk_edn_i", reset: "rst_edn_ni"}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/data/alert_handler_testplan.hjson:268:      name: num_edn_reqs_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:37:  output logic                     edn_req_o,          // request to EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:38:  input                            edn_ack_i,          // ack from EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:81:  assign edn_req_o = (reseed_timer_q == '0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:82:  assign reseed_en = edn_req_o & edn_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:21:  input                                    clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:38:  output edn_pkg::edn_req_t                edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:39:  input  edn_pkg::edn_rsp_t                edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:98:  logic edn_req, edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:101:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:103:  ) u_edn_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:108:    .req_i       ( edn_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:109:    .ack_o       ( edn_ack  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:114:    .clk_edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:116:    .edn_o       ( edn_o    ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:117:    .edn_i       ( edn_i    )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:126:    .edn_req_o          ( edn_req                        ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:127:    .edn_ack_i          ( edn_ack                        ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:322:  `ASSERT_KNOWN(EdnKnownO_A,       edn_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/tb/tb.sv:70:  // edn_clk, edn_rst_n and edn_if are defined and driven in below macro
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/tb/tb.sv:71:  `DV_EDN_IF_CONNECT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/tb/tb.sv:78:    .clk_edn_i            ( edn_clk       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/tb/tb.sv:79:    .rst_edn_ni           ( edn_rst_n     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/tb/tb.sv:89:    .edn_o                ( edn_if[0].req    ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/tb/tb.sv:90:    .edn_i                ( {edn_if[0].ack, edn_if[0].d_data} ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_cov.sv:138:  covergroup num_edn_reqs_cg with function sample(int num_edn_reqs);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_cov.sv:139:    num_edn_reqs_cp: coverpoint num_edn_reqs {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_cov.sv:175:    num_edn_reqs_cg = new();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:75:      process_edn_fifos();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:161:  virtual task process_edn_fifos();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:163:      int num_edn_reqs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:168:             check_edn_request_cycles();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:169:             num_edn_reqs++;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:170:            if (cfg.en_cov) cov.num_edn_reqs_cg.sample(num_edn_reqs);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:174:            num_edn_reqs = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:182:  virtual task check_edn_request_cycles();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:188:            while (edn_wait_cycles < MAX_EDN_REQ_WAIT_CYCLES) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:195:            push_pull_item#(.DeviceDataWidth(EDN_DATA_WIDTH)) edn_item;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:196:            edn_fifos[0].get(edn_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:247:          // add an extra cycle for synchronizers from clk_edn to clk
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_pkg.sv:43:  parameter uint MAX_EDN_REQ_WAIT_CYCLES   = 600_000;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/alert_handler_component.core:16:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:80:  output logic edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:81:  input edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:415:    edn_req_o = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:505:        edn_req_o = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:506:        if(edn_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl.sv:475:    .edn_req_o(lfsr_seed_en),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl.sv:476:    .edn_ack_i(1'b1),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:24:  output edn_pkg::edn_req_t entropy_req_o          // Entropy Request
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:38:logic edn_ack, edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:39:logic [32-1:0] edn_bus;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:42:assign entropy_req_o.edn_req = edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:43:assign edn_ack = entropy_rsp_i.edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:44:assign edn_bus = entropy_rsp_i.edn_bus;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:48:    edn_req <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:54:          edn_req <= 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:57:          edn_req <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:63:        if ( edn_ack ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:64:          edn_req <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:67:          edn_req <= 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:74:          edn_req <= 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:77:          edn_req <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:83:        edn_req <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:90:assign dev0_ack = edn_ack && ((erq_sm == ERQ_REQ0) || (erq_sm == ERQ_ACK0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:110:  .dev_data_i ( edn_bus[32-1:0] ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/dev_entropy.sv:22:  input dev_ack_i,                          // Write Valid (EDN_ACK)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/dev_entropy.sv:23:  input [32-1:0] dev_data_i,                // Write Data (EDN_BUS)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/dev_entropy.sv:24:  output logic dev_wready_o,                // Write Ready (EDN_REQ)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast.sv:116:  output edn_pkg::edn_req_t entropy_req_o,    // Entropy Request
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/xbar_main/dv/autogen/tb__xbar_connect.sv:50:`CONNECT_TL_DEVICE_IF(edn0, dut, clk_main_i, rst_n)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/xbar_main/dv/autogen/tb__xbar_connect.sv:51:`CONNECT_TL_DEVICE_IF(edn1, dut, clk_main_i, rst_n)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_kmac_testplan.hjson:87:            KMAC should send EDN request after `entropy_ready` is set.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:24:      bazel: ["//sw/device/tests:entropy_src_edn_reqs_test",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:159:            - Verify that EDN0 triggers a recoverable alert and sets the RECOV_ALERT_STS.EDN_BUS_CMP_ALERT bit as more entropy is consumed via rv_core_ibex.RND_DATA and CSRNG continues to provide the same entropy bits to EDN0.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:295:      clock_srcs: {clk_i: "io_div4", clk_edn_i: "main"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:321:      clock_srcs: {clk_i: "io_div4", clk_edn_i: "main"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:642:      clock_srcs: {clk_i: "main", clk_edn_i: "main"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:663:      clock_srcs: {clk_i: "main", clk_edn_i: "main"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:675:        clk_edn_i: {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:685:      reset_connections: {rst_ni: "lc", rst_edn_ni: "lc", rst_otp_ni: "lc_io_div4"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:690:      clock_srcs: {clk_i: "main", clk_edn_i: "main"},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/top_earlgrey.hjson:793:        clk_edn_i: "main",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:414:            - rv_core_ibex clk_edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:423:              "clkmgr_infra_clk_rv_core_ibex_edn_clk",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:646:            - alert_handler's clk_edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:648:            - edn0 clk_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:649:            - edn1 clk_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:652:            - keymgr clk_edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:654:            - otbn clk_edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:655:            - otp_ctrl clk_edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:659:      tests: ["clkmgr_secure_clk_alert_handler_edn_clk",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:661:              "clkmgr_secure_clk_edn0_clk",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:662:              "clkmgr_secure_clk_edn1_clk",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:665:              "clkmgr_secure_clk_keymgr_edn_clk",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:667:              "clkmgr_secure_clk_otbn_edn_clk",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:668:              "clkmgr_secure_clk_otp_ctrl_edn_clk",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:715:            - aes clk_edn_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:732:      desc: '''Verify clkmgr's clk_main_kmac is connected to kmac's clk_i and clk_edn_i.'''
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:1261:            - edn0's rst_ni
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:1262:            - edn1's rst_ni
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:1285:              "rstmgr_sys_d0_edn0_rst_ni",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_conn_testplan.hjson:1286:              "rstmgr_sys_d0_edn1_rst_ni",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:1202:        clk_edn_i: main
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:1226:        clk_edn_i: clkmgr_aon_clocks.clk_main_secure
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:2227:        clk_edn_i: main
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:2247:        clk_edn_i: clkmgr_aon_clocks.clk_main_secure
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:5639:        clk_edn_i: main
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:5663:        clk_edn_i: clkmgr_aon_clocks.clk_main_aes
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:5927:        clk_edn_i: main
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:5946:        clk_edn_i: clkmgr_aon_clocks.clk_main_kmac
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:6152:        clk_edn_i:
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:6185:        clk_edn_i: clkmgr_aon_clocks.clk_main_secure
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:6404:        clk_edn_i: main
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:6423:        clk_edn_i: clkmgr_aon_clocks.clk_main_secure
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:7661:        clk_edn_i: main
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:7700:        clk_edn_i: clkmgr_aon_clocks.clk_main_infra
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21163:        struct: edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21164:        signame: ast_edn_req_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21171:        netname: edn0_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22297:        struct: edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22298:        signame: edn0_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22319:        struct: edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22320:        signame: edn1_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/chip_earlgrey_verilator.sv:298:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/chip_earlgrey_verilator.sv:443:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/chip_earlgrey_verilator.sv:532:    .ast_edn_req_i                ( ast_edn_edn_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw310.sv:762:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw310.sv:1005:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw310.sv:1115:    .ast_edn_req_i                ( ast_edn_edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw340.sv:753:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw340.sv:996:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw340.sv:1099:    .ast_edn_req_i                ( ast_edn_edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_asic.sv:807:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_asic.sv:1033:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_asic.sv:1195:    .ast_edn_req_i                ( ast_edn_edn_req            ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:146:  input  edn_pkg::edn_req_t       ast_edn_req_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:585:  edn_pkg::edn_req_t [7:0] edn0_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:587:  edn_pkg::edn_req_t [7:0] edn1_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:760:  assign edn0_edn_req[2] = ast_edn_req_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:789:  assign edn1_edn_req[1] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:790:  assign edn1_edn_req[2] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:791:  assign edn1_edn_req[3] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:792:  assign edn1_edn_req[4] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:793:  assign edn1_edn_req[5] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:794:  assign edn1_edn_req[6] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:795:  assign edn1_edn_req[7] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1437:      .edn_o(edn0_edn_req[1]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1438:      .edn_i(edn0_edn_rsp[1]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1472:      .clk_edn_i (clkmgr_aon_clocks.clk_main_secure),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1474:      .rst_edn_ni (rstmgr_aon_resets.rst_lc_n[rstmgr_pkg::Domain0Sel])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1558:      .edn_o(edn0_edn_req[4]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1559:      .edn_i(edn0_edn_rsp[4]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1574:      .clk_edn_i (clkmgr_aon_clocks.clk_main_secure),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1577:      .rst_edn_ni (rstmgr_aon_resets.rst_lc_n[rstmgr_pkg::Domain0Sel])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2248:      .edn_o(edn0_edn_req[5]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2249:      .edn_i(edn0_edn_rsp[5]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2256:      .clk_edn_i (clkmgr_aon_clocks.clk_main_aes),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2259:      .rst_edn_ni (rstmgr_aon_resets.rst_lc_n[rstmgr_pkg::Domain0Sel])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2307:      .entropy_o(edn0_edn_req[3]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2317:      .clk_edn_i (clkmgr_aon_clocks.clk_main_kmac),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2320:      .rst_edn_ni (rstmgr_aon_resets.rst_lc_n[rstmgr_pkg::Domain0Sel])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2343:      .edn_rnd_o(edn1_edn_req[0]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2345:      .edn_urnd_o(edn0_edn_req[6]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2358:      .clk_edn_i (clkmgr_aon_clocks.clk_main_secure),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2361:      .rst_edn_ni (rstmgr_aon_resets.rst_lc_n[rstmgr_pkg::Domain0Sel]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2392:      .edn_o(edn0_edn_req[0]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2393:      .edn_i(edn0_edn_rsp[0]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2411:      .clk_edn_i (clkmgr_aon_clocks.clk_main_secure),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2414:      .rst_edn_ni (rstmgr_aon_resets.rst_lc_n[rstmgr_pkg::Domain0Sel])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2500:      .edn_i(edn0_edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2501:      .edn_o(edn0_edn_rsp),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2524:      .edn_i(edn1_edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2525:      .edn_o(edn1_edn_rsp),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2643:      .edn_o(edn0_edn_req[7]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2644:      .edn_i(edn0_edn_rsp[7]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2659:      .clk_edn_i (clkmgr_aon_clocks.clk_main_infra),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2663:      .rst_edn_ni (rstmgr_aon_resets.rst_lc_n[rstmgr_pkg::Domain0Sel]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/env/seq_lib/chip_sw_rom_e2e_asm_init_vseq.sv:80:    csr_rd_check(.ptr(ral.edn0.ctrl.cmd_fifo_rst),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/env/seq_lib/chip_sw_base_vseq.sv:1274:    void'($value$plusargs("disable_assert_edn_output_diff_from_prev=%0d", disable_assertion));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/env/seq_lib/chip_sw_base_vseq.sv:1276:      $assertoff(0, "tb.dut.top_earlgrey.u_rv_core_ibex.u_edn_if.DataOutputDiffFromPrev_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/autogen/tb__xbar_connect.sv:59:tl_if edn0_tl_if(clk_main, rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/autogen/tb__xbar_connect.sv:60:tl_if edn1_tl_if(clk_main, rst_n);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1472:                 "+disable_assert_edn_output_diff_from_prev=1"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1533:      sw_images: ["//sw/device/tests:entropy_src_edn_reqs_test:1:new_rules"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1541:      sw_images: ["//sw/device/tests:entropy_src_edn_reqs_test:1:new_rules"]
