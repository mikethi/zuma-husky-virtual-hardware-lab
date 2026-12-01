# EDN DV TESTS AND CHECKERS

/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:5:// Interface: edn_assert_if
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:6:// Description: Asserts interface to turn off assertions that have long paths
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:11:    tb.dut.u_edn_core.u_prim_mubi4_sync_edn_enable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:17:    tb.dut.u_edn_core.u_prim_mubi4_sync_cmd_fifo_rst
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:21:    tb.dut.u_edn_core.gen_ep_blk[0].u_edn_ack_sm_ep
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
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:22:  csr_assert_gen:
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:23:    generator: csr_assert_gen
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_sva.core:32:      - csr_assert_gen
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:6:  // dep packages
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:19:  // This is used to notify the csrng_agent that the EDN is disabled, and will drop the current
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:20:  // CSRNG request.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:21:  wire   edn_disable_o;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:29:  csrng_if csrng_if(.clk(clk), .rst_n(edn_disable_o === 1 ? ~edn_disable_o : rst_n));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:33:  edn_assert_if edn_assert_if(.clk(clk), .rst_n(rst_n));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:35:  `DV_ALERT_IF_CONNECT()
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:36:  assign edn_disable_o = edn_if.edn_disable_o;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:52:    .alert_rx_i                (alert_rx),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:53:    .alert_tx_o                (alert_tx),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:61:    assign endpoint_if[i].ack = endpoint_rsp[i].edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:71:  assign interrupts[FifoErr]    = intr_edn_fatal_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:81:    uvm_config_db#(virtual edn_assert_if)::set(null, "*.env", "edn_assert_vif", edn_assert_if);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:20:  // handle to edn assert interface
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:21:  virtual edn_assert_if edn_assert_vif;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:26:  uint   reseed_cnt, generate_cnt, generate_between_reseeds_cnt;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:29:  bit backdoor_disable = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:30:  bit base_vseq_edn_enabled = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:32:  int min_auto_reseeds = 2;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:35:  uint   enable_pct, boot_req_mode_pct, auto_req_mode_pct, cmd_fifo_rst_pct,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:36:         force_disable_pct,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:44:  rand mubi4_t   enable, boot_req_mode, auto_req_mode, cmd_fifo_rst;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:46:  rand bit       force_disable;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:51:  rand which_fifo_e                   which_fifo;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:52:  rand which_fifo_err_e               which_fifo_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:61:  constraint force_disable_c {force_disable dist {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:62:    1 :/ force_disable_pct,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:63:    0 :/ (100 - force_disable_pct) };}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:64:  constraint enable_c {enable dist {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:65:    MuBi4True  :/ enable_pct,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:66:    MuBi4False :/ (100 - enable_pct) };}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:67:  constraint cmd_fifo_rst_c {cmd_fifo_rst dist {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:68:    MuBi4True  :/ cmd_fifo_rst_pct,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:69:    MuBi4False :/ (100 - cmd_fifo_rst_pct) };}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:82:    // Certain error codes are more interesting for coverage, so give each of them a higher weight.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:83:    edn_ack_sm_err  :/ 5,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:86:    // All other error codes will implicitly get a weight of 1.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:89:  // CMD_STS_SUCCESS is not an error so ignore it.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:98:        invalid_edn_enable: enable = invalid_mubi_val;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:101:        invalid_cmd_fifo_rst: cmd_fifo_rst = invalid_mubi_val;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:108:    list_of_alerts = edn_env_pkg::LIST_OF_ALERTS;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:109:    tl_intg_alert_name = "fatal_alert";
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:110:    sec_cm_alert_name = "fatal_alert";
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:122:    // set num_interrupts & num_alerts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:125:    // get edn assert interface handle
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:126:    if (!uvm_config_db#(virtual edn_assert_if)::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:127:        get(null, "*.env" , "edn_assert_vif", edn_assert_vif)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:128:      `uvm_fatal(`gfn, $sformatf("FAILED TO GET HANDLE TO ASSERT IF"))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:139:    str = {str,  $sformatf("\n\t |***** enable                       : %10s *****| \t",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:140:        enable.name())};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:149:    str = {str,  $sformatf("\n\t |***** force_disable                : %10d *****| \t",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:150:        force_disable)};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:152:    str = {str,  $sformatf("\n\t |***** enable_pct                   : %10d *****| \t",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:153:        enable_pct)};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:164:    str = {str,  $sformatf("\n\t |***** force_disable_pct            : %10d *****| \t",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:165:        force_disable_pct)};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_virtual_sequencer.sv:5:class edn_virtual_sequencer extends cip_base_virtual_sequencer #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_virtual_sequencer.sv:9:  `uvm_component_utils(edn_virtual_sequencer)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_virtual_sequencer.sv:11:  push_pull_sequencer#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_virtual_sequencer.sv:12:       endpoint_sequencer_h[MAX_NUM_ENDPOINTS];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_virtual_sequencer.sv:14:  csrng_sequencer   csrng_sequencer_h;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:5:class edn_scoreboard extends cip_base_scoreboard #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:10:  `uvm_component_utils(edn_scoreboard)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:19:  // TLM agent fifos
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:20:  uvm_tlm_analysis_fifo#(cs_cmd_item_t) cs_cmd_fifo;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:21:  uvm_tlm_analysis_fifo#(genbits_item_t) genbits_fifo;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:22:  uvm_tlm_analysis_fifo#(endpoint_item_t) endpoint_fifo[MAX_NUM_ENDPOINTS];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:23:  uvm_tlm_analysis_fifo#(csrng_pkg::csrng_rsp_t) rsp_sts_fifo;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:25:  // local queues to hold incoming packets pending comparison
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:30:  csrng_pkg::csrng_cmd_t reseed_cmd_q[$];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:36:  csrng_pkg::csrng_cmd_t reseed_cmd_comp = edn_reg_pkg::EDN_RESEED_CMD_RESVAL;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:39:  // indicator bit, 1'b1 if the EDN was reset.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:40:  bit reset_happened = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:47:  // indicator bit, 1'b1 if EDN instantiate was not acked yet
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:48:  bit inst_ack_outstanding = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:51:  // Indicator bit that equals 1'b1 if a backdoor disable has happened and
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:52:  // the cmd FIFOs have been cleared.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:53:  bit backdoor_disable_fifo_clr = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:54:  // counter to keep track of additional data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:60:  // Due tue the high volatility and constant polling requests to the sw_cmd_sts register,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:65:  // MAX_NUM_REQS_BETWEEN_RESEEDS state and ctr
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:66:  bit [31:0] max_num_reqs_between_reseeds = edn_reg_pkg::MaxNumReqsBetweenReseedsResval;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:67:  bit [31:0] reqs_between_reseeds_ctr     = edn_reg_pkg::MaxNumReqsBetweenReseedsResval;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:77:    genbits_fifo = new("genbits_fifo", this);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:78:    cs_cmd_fifo  = new("cs_cmd_fifo", this);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:79:    rsp_sts_fifo = new("cs_rsp_sts_fifo", this);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:82:      endpoint_fifo[i] = new($sformatf("endpoint_fifo[%0d]", i), this);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:94:  function void check_fifo_clr_needed();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:95:    // Check if a backdoor disable has happened and the FIFOs haven't been cleared yet.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:96:    if (cfg.backdoor_disable && !backdoor_disable_fifo_clr) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:97:      backdoor_disable_fifo_clr = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:98:      reseed_cmd_q.delete();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:107:      process_cs_cmd_fifo();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:108:      process_genbits_fifo();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:109:      process_rsp_sts_fifo();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:116:          process_endpoint_fifo(j);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:133:    // bools to determine whether sm is done and FIFOs need to be reset
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:157:    // for write, update local variable and fifo at address phase
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:164:          bit [NumEdnIntr-1:0] intr_en = `gmv(ral.intr_enable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:177:      "intr_enable": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:182:          bit [NumEdnIntr-1:0] intr_en  = `gmv(ral.intr_enable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:191:        edn_ctrl.edn_enable.q = `gmv(ral.ctrl.edn_enable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:194:        edn_ctrl.cmd_fifo_rst.q = `gmv(ral.ctrl.cmd_fifo_rst);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:196:        // Reset fifos if cmd_fifo_rst is true or if EDN is being disabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:197:        if (write && (edn_ctrl.cmd_fifo_rst.q == MuBi4True ||
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:198:                      (edn_ctrl.edn_enable.q == MuBi4False &&
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:199:                       edn_ctrl_pre.edn_enable.q == MuBi4True))) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:200:          reseed_cmd_q.delete();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:203:        // Set all sw_cmd_sts fields to 0 if the EDN is being disabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:204:        if (write && (edn_ctrl.edn_enable.q == MuBi4False &&
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:205:                      edn_ctrl_pre.edn_enable.q == MuBi4True)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:209:        if (write && (edn_ctrl.edn_enable.q == MuBi4True)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:221:          // If EDN was disabled/reset and is now enabled, set the initial state
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:222:          if ((edn_ctrl_pre.edn_enable.q != MuBi4True) || cfg.backdoor_disable ||
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:223:              reset_happened) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:225:            reqs_between_reseeds_ctr = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:230:            // Clear the auto mode FIFOs if Main_SM enters SW_Port_Mode or if the EDN has been
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:231:            // disabled via backdoor and the FIFOs haven't been cleared yet.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:233:                (cfg.backdoor_disable && !backdoor_disable_fifo_clr)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:234:              reseed_cmd_q.delete();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:237:            // We can reset the indicator bits since the backdoor disable is now accounted for.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:238:            cfg.backdoor_disable = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:239:            backdoor_disable_fifo_clr = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:240:            reset_happened = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:241:            sw_cmd_sts[sw_cmd_ack] = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:246:          // If boot mode is being disabled, wait for SM to enter the Idle state
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:253:                  csr_spinwait(.ptr(ral.main_sm_state), .exp_data(edn_pkg::Idle), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:254:                  csr_spinwait(.ptr(ral.main_sm_state), .exp_data(edn_pkg::Idle), .backdoor(1'b1), .compare_op(CompareOpNe));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:260:                  wait (cfg.backdoor_disable || reset_happened);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:264:          // If auto mode is being disabled wait for SM to go through the Idle state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:269:                  csr_spinwait(.ptr(ral.main_sm_state), .exp_data(edn_pkg::Idle), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:270:                  // Clear the FIFOs since we left the auto mode.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:271:                  reseed_cmd_q.delete();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:287:                  wait (cfg.backdoor_disable || reset_happened);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:299:          // If a SW command is issued, reset the SW_CMD_STS register (apart from the cmd_sts field).
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:300:          sw_cmd_sts[sw_cmd_ack] = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:303:          sw_cmd_req_q.push_back(item.a_data);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:309:          // If the EDN was disabled via back door, the SW_CMD_STS prediction needs to be reset.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:310:          if (cfg.backdoor_disable) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:312:            // Do a backdoor read check, since item.d_data could still return the old value.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:313:            // This could happen if the read was from before the disablement of EDN.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:314:            csr_rd_check(.ptr(ral.sw_cmd_sts), .compare_value(sw_cmd_sts), .backdoor(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:316:          if (!cfg.backdoor_disable) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:323:                item.d_data[sw_cmd_ack]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:341:          check_fifo_clr_needed();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:342:          generate_cmd_q.push_back(item.a_data);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:345:      "reseed_cmd": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:347:          check_fifo_clr_needed();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:348:          reseed_cmd_q.push_back(item.a_data);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:351:      "max_num_reqs_between_reseeds": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:353:          max_num_reqs_between_reseeds = item.a_data;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:354:          reqs_between_reseeds_ctr = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:357:      "recov_alert_sts": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:359:      "alert_test", "err_code", "err_code_test", "regwen": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:380:  task process_cs_cmd_fifo();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:388:    reqs_between_reseeds_ctr = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:391:      cs_cmd_fifo.get(cs_cmd_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:395:      // Check if EDN is disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:396:      `DV_CHECK_FATAL((edn_ctrl.edn_enable.q == MuBi4True) && !cfg.backdoor_disable,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:397:                      $sformatf("No commands can be issued if EDN is disabled. cmd: 0x%h", cs_cmd))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:406:          inst_ack_outstanding = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:413:        // Determine which fifo to compare the additional data with
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:414:        // If the EDN is in boot_req_mode and boot sequence is not done
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:422:        // determine whether the additional data comes from a reseed or a generate cmd.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:433:              reseed_cmd_comp = reseed_cmd_q.pop_front();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:434:              reseed_cmd_q.push_back(reseed_cmd_comp);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:435:              `DV_CHECK_FATAL(cs_cmd == reseed_cmd_comp,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:437:                                         " the value from reseed fifo 0x%h."},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:438:                                        cs_cmd, reseed_cmd_comp))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:442:              generate_cmd_q.push_back(generate_cmd_comp);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:445:                                         " the value from generate fifo 0x%h."},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:449:              `uvm_error(`gfn, $sformatf({"Only additional data for reseed and generate accepted",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:460:                                     " the value from sw fifo 0x%h."},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:478:                                       " CSRNG instance. the value from generate fifo 0x%h."},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:481:            // Instantiate not allowed if EDN is in boot_req_mode and boot sequence is done.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:484:                                       " boot sequence is done. cmd: 0x%h"}, cs_cmd))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:490:              inst_ack_outstanding = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:497:            // If EDN is in boot_req_mode and boot sequence is not done
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:524:                            $sformatf({"Reseed command not allowed without instantiated",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:527:            // Reseed not allowed if EDN is in boot_req_mode.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:529:                            $sformatf({"Reseed command not allowed in boot_req_mode.",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:534:              reseed_cmd_comp = reseed_cmd_q.pop_front();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:535:              reseed_cmd_q.push_back(reseed_cmd_comp);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:536:              reqs_between_reseeds_ctr = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:537:              `DV_CHECK_FATAL(cs_cmd == reseed_cmd_comp,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:538:                              $sformatf({"Reseed command 0x%h in auto_req_mode",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:539:                                         " has to match the value in reseed fifo 0x%h."},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:540:                                        cs_cmd, reseed_cmd_comp))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:546:                              $sformatf({"Reseed command 0x%h in sw mode",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:557:            // If EDN is in boot_req_mode and boot sequence is not done
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:563:              // Once the MAIN_SM enters the boot done state, the FIFOs have to be cleared
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:565:              reseed_cmd_q.delete();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:571:              generate_cmd_q.push_back(generate_cmd_comp);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:575:                                         " has to match the value in generate fifo 0x%h."},
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:578:              `DV_CHECK_FATAL(reqs_between_reseeds_ctr < max_num_reqs_between_reseeds,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:579:                              $sformatf({"Maximum number of request between reseeds",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:581:                                        max_num_reqs_between_reseeds))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:583:              reqs_between_reseeds_ctr++;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:657:            `uvm_error(`gfn, $sformatf("Invalid application command. cmd: 0x%h", cs_cmd))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:661:        // the ack and command type need to be set.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:664:          hw_cmd_sts[hw_cmd_ack] = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:672:      if ((!auto_mode || (!instantiated && clen_cntr) || (instantiated && inst_ack_outstanding))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:680:  task process_genbits_fifo();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:686:      genbits_fifo.get(genbits_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:690:        endpoint_data_q.push_back({fips, endpoint_data});
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:695:  task process_rsp_sts_fifo();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:699:      rsp_sts_fifo.get(rsp_sts);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:701:        cov_vif.cg_cs_cmd_response_sample(rsp_sts.csrng_rsp_sts, rsp_sts.csrng_rsp_ack);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:705:      if (!boot_mode && (!auto_mode || inst_ack_outstanding)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:706:        // Wait until the ack has propagated through the EDN to the register
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:710:              csr_spinwait(.ptr(ral.sw_cmd_sts.cmd_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:711:                           .exp_data(rsp_sts.csrng_rsp_ack), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:712:              sw_cmd_sts[sw_cmd_ack] = rsp_sts.csrng_rsp_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:716:              wait (cfg.backdoor_disable || reset_happened);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:719:        inst_ack_outstanding = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:722:        hw_cmd_sts[hw_cmd_ack] = rsp_sts.csrng_rsp_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:729:  task process_endpoint_fifo(uint endpoint);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:735:      endpoint_fifo[endpoint].get(endpoint_item);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:755:  virtual function void reset(string kind = "HARD");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:756:    super.reset(kind);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:757:    // reset local fifos queues and variables
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:758:    reset_happened = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:759:    // Reset the prediction for the SW_CMD_STS register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:770:    // TODO(#18857): Uncomment the following line once items from `cs_cmd_fifo` get processed.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:771:    // `DV_EOT_PRINT_TLM_FIFO_CONTENTS(cs_cmd_item_t, cs_cmd_fifo)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:773:    `DV_EOT_PRINT_TLM_FIFO_CONTENTS(genbits_item_t, genbits_fifo)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:775:    `DV_EOT_PRINT_TLM_FIFO_ARR_CONTENTS(endpoint_item_t, endpoint_fifo)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:777:    // `DV_EOT_PRINT_TLM_FIFO_CONTENTS` does not work for items of type `bit`, which don't have a
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:779:    while (!rsp_sts_fifo.is_empty()) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:781:      void'(rsp_sts_fifo.try_get(item));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:782:      `dv_error($sformatf("rsp_sts_fifo item uncompared: %0b", item), `gfn)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_scoreboard.sv:787:    // to endpoints, but if endpoints don't request *all* entropy generated by CSRNG, some flits
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:5:package edn_env_pkg;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:6:  // dep packages
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:27:  parameter string   LIST_OF_ALERTS[]  = {"recov_alert","fatal_alert"};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:28:  parameter uint     NUM_ALERTS        = 2;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:35:    FifoErr     = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:54:    invalid_edn_enable    = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:57:    invalid_cmd_fifo_rst  = 3
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:61:    sfifo_rescmd_error    = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:62:    sfifo_gencmd_error    = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:63:    edn_ack_sm_error      = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:64:    edn_main_sm_error     = 3,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:65:    edn_cntr_error        = 4
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:69:    sfifo_rescmd_err      = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:70:    sfifo_gencmd_err      = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:71:    edn_ack_sm_err        = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:74:    fifo_write_err        = 5,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:75:    fifo_read_err         = 6,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:76:    fifo_state_err        = 7,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:77:    sfifo_rescmd_err_test = 8,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:78:    sfifo_gencmd_err_test = 9,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:79:    edn_ack_sm_err_test   = 10,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:82:    fifo_write_err_test   = 13,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:83:    fifo_read_err_test    = 14,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:84:    fifo_state_err_test   = 15
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:88:    EdnSfifoRescmdErrTest = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:89:    EdnSfifoGencmdErrTest = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:90:    EdnAckSmErrTest       = 20,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:93:    EdnFifoWriteErrTest   = 28,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:94:    EdnFifoReadErrTest    = 29,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:95:    EdnFifoStateErrTest   = 30
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:99:    edn_enable_field_alert    = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:100:    boot_req_mode_field_alert = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:101:    auto_req_mode_field_alert = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:102:    cmd_fifo_rst_field_alert  = 3,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:103:    edn_bus_cmp_alert         = 12,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:104:    csrng_ack_err             = 13
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:105:  } recov_alert_bit_e;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:108:    sfifo_rescmd = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:109:    sfifo_gencmd = 1
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:110:  } which_fifo_e;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:113:    fifo_write_error = 0,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:114:    fifo_read_error  = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:115:    fifo_state_error = 2
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:116:  } which_fifo_err_e;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:119:    Disabled      = 9'b100110010, // Disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:121:    AckIdle       = 9'b001011100, // idle
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:123:    AckPls        = 9'b000100101, // signal ack to endpoint
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:124:    AckError      = 9'b111010001  // illegal state reached and hang
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:125:  } state_ack_e;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:130:    sw_cmd_ack     = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:138:    hw_cmd_ack       = 6,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:142:  // package sources
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:145:  `include "edn_virtual_sequencer.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:146:  `include "edn_scoreboard.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:150:endpackage
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:12:  uint   num_requesters, extra_requester, num_boot_reqs, num_auto_reqs,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:13:         num_ep_reqs, num_reqs_between_reseeds, endpoint_q[$];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:22:    // Determine which endpoints are requesting
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:24:      endpoint_q.push_back(i);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:28:    `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(num_requesters,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:29:                                       num_requesters inside { [1:cfg.num_endpoints] };)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:30:    endpoint_q = endpoint_q[0:num_requesters - 1];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:33:    `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(extra_requester,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:34:                                       extra_requester inside
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:35:                                       { [0:num_requesters - 1] };)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:37:    for (int i = 0; i < num_requesters; i++) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:42:      // Add additional requests for the generated bits from auto mode or the boot sequence
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:43:      if (i == extra_requester) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:49:          num_ep_reqs += (cfg.min_auto_reseeds + 1) * cfg.glen_auto_mode
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:53:      // set total_glen to track the total number of generated words from the CSRNG
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:65:    // Start endpoint_pull sequences
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:66:    for (int i = 0; i < num_requesters; i++) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:71:              (p_sequencer.endpoint_sequencer_h[endpoint_q[j]]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:76:    // set generate length and num_reqs_between_reseeds depending on the operational mode
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:79:      // Disable boot mode to enter sw mode which enables sw commands.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:84:      csr_spinwait(.ptr(ral.main_sm_state), .exp_data(edn_pkg::Idle), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:90:      `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(num_reqs_between_reseeds,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:91:                                          num_reqs_between_reseeds inside
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:93:                                               /(cfg.min_auto_reseeds + 1)] };)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:94:      csr_wr(.ptr(ral.max_num_reqs_between_reseeds), .value(num_reqs_between_reseeds));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:156:      if (num_reqs_between_reseeds) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:159:                                                             AutoSendGenCmd, AutoCaptReseedCnt,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:160:                                                             AutoSendReseedCmd, AutoAckWait};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:161:      // If num_reqs_between_reseeds is 0 we will never enter the auto generate states
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:164:                                           exp_state inside {AutoDispatch, AutoCaptReseedCnt,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:165:                                                             AutoSendReseedCmd, AutoAckWait};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:172:      csr_spinwait(.ptr(ral.main_sm_state), .exp_data(exp_state), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:187:      // Disable auto_req_mode after the minimum number of expected reseeds
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:188:      wait (cfg.m_csrng_agent_cfg.reseed_cnt >= cfg.min_auto_reseeds)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:193:      csr_spinwait(.ptr(ral.main_sm_state), .exp_data(edn_pkg::SWPortMode), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:194:      `DV_CHECK_EQ(cfg.m_csrng_agent_cfg.generate_between_reseeds_cnt, num_reqs_between_reseeds)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:9:    .VIRTUAL_SEQUENCER_T (edn_virtual_sequencer)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:34:  virtual task dut_init(string reset_kind = "HARD");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:35:    super.dut_init(reset_kind);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:42:      // Initialize DUT and start device sequence
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:51:    // Let CSRNG agent know that EDN interface is no longer disabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:52:    cfg.edn_vif.drive_edn_disable(0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:56:      m_dev_seq.start(p_sequencer.csrng_sequencer_h);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:60:  virtual task edn_init(string reset_kind = "HARD");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:65:      // Turn off DUT assertions so that the corresponding alert can fire
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:66:      cfg.edn_assert_vif.assert_off_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:75:      if (cfg.force_disable) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:86:      // Verify CMD_FIFO_RST bit
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:91:      csr_wr(.ptr(ral.ctrl.cmd_fifo_rst), .value(MuBi4True));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:92:      csr_wr(.ptr(ral.ctrl.cmd_fifo_rst), .value(MuBi4False));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:115:    // Enable edn, set modes
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:116:    ral.ctrl.edn_enable.set(cfg.enable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:120:    // Signal that the EDN has been enabled for the first time.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:121:    cfg.base_vseq_edn_enabled = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:138:          {EdnSfifoRescmdErrTest, EdnSfifoGencmdErrTest, EdnAckSmErrTest,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:139:           EdnMainSmErrTest, EdnCntrErrTest, EdnFifoWriteErrTest, EdnFifoReadErrTest,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:140:           EdnFifoStateErrTest});)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:160:                      edn_env_pkg::hw_req_mode_e mode, bit wait_for_ack = 1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:183:          csr_wr(.ptr(ral.reseed_cmd), .value(cmd_data));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:187:          csr_wr(.ptr(ral.reseed_cmd), .value({glen, flags, clen, 1'b0, acmd}));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:193:          // Use a spinwait delay that is high enough to leave room for other requests in between polling
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:194:          // requests to the sw_cmd_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:208:          // Use a spinwait delay that is high enough to leave room for other requests in between polling
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:209:          // requests to the sw_cmd_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:222:        if (!additional_data && !cfg.abort_sw_cmd && wait_for_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:235:    // Read the sw_cmd_sts reg such that the scoreboard can check if the values are correct.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:239:  task force_fifo_err(string path1, string path2, bit value1, bit value2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:253:    // Clear interrupt_enable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:254:    csr_wr(.ptr(ral.intr_enable), .value(32'd0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:255:    // This assertion has to be disabled, since FIFO clear on edn_disable leads
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:256:    // to unstable h_data (when FIFO write error introduced unaccounted values in FIFO)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:257:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:258:    ral.ctrl.edn_enable.set(prim_mubi_pkg::MuBi4False);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:259:    ral.ctrl.cmd_fifo_rst.set(prim_mubi_pkg::MuBi4True);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:261:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:263:    check_interrupts(.interrupts((1 << FifoErr)), .check_set(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:266:  endtask // force_fifo_err
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:268:  task force_all_fifo_errs(string paths [4], bit values [4], string path_exts [4],
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:274:      fifo_write_error: begin // fifo write err
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:281:        force_fifo_err(path_push, path_full, 1'b1, 1'b1, reg_field, exp_data);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:283:      fifo_read_error: begin // fifo read err
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:290:        force_fifo_err(path_pop, path_not_empty, 1'b1, 1'b0, reg_field, exp_data);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:292:      fifo_state_error: begin // fifo state err
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:299:        force_fifo_err(path_full, path_not_empty, 1'b1, 1'b0, reg_field, exp_data);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:305:  endtask // force_all_fifo_errs
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:318:      // Clear interrupt_enable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:319:      csr_wr(.ptr(ral.intr_enable), .value(32'd0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:320:      ral.ctrl.edn_enable.set(prim_mubi_pkg::MuBi4False);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:321:      ral.ctrl.cmd_fifo_rst.set(prim_mubi_pkg::MuBi4True);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_base_vseq.sv:324:      check_interrupts(.interrupts((1 << FifoErr)), .check_set(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:5:class edn_disable_vseq extends edn_base_vseq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:6:  `uvm_object_utils(edn_disable_vseq)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:12:  uint   num_ep_reqs, num_cs_reqs, wait_disable;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:15:    // The edn_init is done in dut_init. So adding this disablement in pre_start in order to hit
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:18:    state_e boot_sts[$] = {BootLoadIns, BootInsAckWait, BootLoadGen,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:19:                           BootGenAckWait, BootPulse, BootDone};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:21:    // CSRNG requests will drop if disablement is sent.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:22:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:23:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:27:        // Wait until reset and clock are ready.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:31:        // Random delay, disable edn
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:33:          `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(wait_disable,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:34:                                             wait_disable inside
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:36:           cfg.clk_rst_vif.wait_n_clks(wait_disable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:37:           `uvm_info(`gfn, $sformatf("Wait %0d clk cycles then issue edn disablement",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:38:                     wait_disable), UVM_HIGH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:42:          `uvm_info(`gfn, $sformatf("Wait until %0s state then issue edn disablement",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:52:        // Disable EDN through a backdoor write, which prevents collisions with simultaneous
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:53:        // frontdoor writes that could delay this disable and thereby impede the disablement in the
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:55:        // If directly writing to ral.ctrl.edn_enable, sometimes it will override the
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:61:        csr_wr(.ptr(ral.ctrl), .value(ctrl_val), .backdoor(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:62:        cfg.backdoor_disable = 1'b1; // Notify scoreboard of backdoor disable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:63:        cfg.edn_vif.drive_edn_disable(1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:65:        // Enable edn
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:67:        cfg.edn_vif.drive_edn_disable(0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:68:        csr_wr(.ptr(ral.ctrl.edn_enable), .value(MuBi4True));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:91:          // Start endpoint_pull sequences
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:93:              (p_sequencer.endpoint_sequencer_h[j]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_smoke_vseq.sv:15:    // Create single endpoint sequence
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_smoke_vseq.sv:23:    // Request data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_smoke_vseq.sv:28:      m_endpoint_pull_seq[0].start(p_sequencer.endpoint_sequencer_h[0]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:5:// Test ERR_CODE fields asserted as expected, as well as the ERR_CODE_TEST register
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:19:  // Await a randomly selected state of the edn_ack_sm at index `idx`.  If the state is not reached
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:22:  task await_random_ack_sm_state(int timeout_clks = 1_000, int await_pct = 90,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:25:    state_ack_e exp_state;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:26:    state_path = cfg.edn_vif.sm_err_path("edn_ack_sm", endpoint_port);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:35:                                                                    AckPls};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:37:    `uvm_info(`gfn, $sformatf("Waiting for ack_sm[%0d] to reach state %09b",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:39:    start_transition_to_ack_state(exp_state, mode);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:43:        state_ack_e act_state;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:46:        act_state = state_ack_e'(val);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:52:      `uvm_info(`gfn, $sformatf("Timed out waiting for ack_sm state %09b", exp_state), UVM_HIGH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:73:                                         exp_state inside {BootLoadIns, BootInsAckWait, BootLoadGen,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:74:                                                           BootGenAckWait, BootPulse, BootDone,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:75:                                                           BootLoadUni, BootUniAckWait};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:79:                                         exp_state inside {AutoLoadIns, AutoFirstAckWait,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:80:                                                           AutoAckWait, AutoDispatch,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:82:                                                           AutoCaptReseedCnt, AutoSendReseedCmd};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:109:  task start_transition_to_ack_state(state_ack_e exp_state, hw_req_mode_e mode);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:110:    // Create background thread that transitions the ack sm to the expected state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:122:            // Send GEN cmd with GLEN = 1 (request single genbits).
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:132:    // Create background thread that transitions the main sm to the expected state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:140:          // Set wait_cmd_req_done to 0 since we don't want to wait for the ack.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:142:                 .flags(MuBi4False), .glen(0), .mode(mode), .wait_for_ack(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:144:            (exp_state == BootLoadUni || exp_state == BootUniAckWait)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:151:          // Make sure the next CSRNG acknowledgement returns an error status.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:153:          // Trigger a CSRNG acknowledgement. For boot and auto mode, we should eventually get
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:154:          // a CSRNG command acknowledgement anyway. In SW mode, we could trigger any command.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:157:                   .flags(MuBi4False), .glen(0), .mode(mode), .wait_for_ack(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:169:    string                     fifo_name;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:171:    string                     fifo_base_path;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:173:    string                     fifo_forced_paths [4];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:174:    bit                        fifo_forced_values [4] = {1'b1, 1'b1, 1'b1, 1'b0};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:175:    string                     fifo_err_path [2][string];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:176:    bit                        fifo_err_value [2][string];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:181:    bit [31:0]                 backdoor_err_code_val;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:183:    fifo_err_path[0] = '{"write": "push", "read": "pop", "state": "full"};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:184:    fifo_err_path[1] = '{"write": "full", "read": "not_empty", "state": "not_empty"};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:185:    fifo_err_value[0] = '{"write": 1'b1, "read": 1'b1, "state": 1'b1};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:186:    fifo_err_value[1] = '{"write": 1'b1, "read": 1'b0, "state": 1'b0};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:188:    // Turn off fatal alert check
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:189:    expect_fatal_alerts = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:191:    // Turn off assertions
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:192:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_rescmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:193:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_gencmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:194:    cfg.edn_assert_vif.assert_off();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:212:    // Disable the EDN.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:214:    // CSRNG requests will drop if disablement is sent.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:215:    // The corresponding assertions can be disabled shortly since CSRNG must be disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:216:    // any time the EDN is disabled according to specification.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:218:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:219:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:220:    ral.ctrl.edn_enable.set(prim_mubi_pkg::MuBi4False);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:222:    // Notify the driver that the EDN was disabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:223:    cfg.edn_vif.drive_edn_disable(1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:224:    // In Auto mode, minimize number of requests between reseeds and set the reseed command.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:226:      csr_wr(.ptr(ral.max_num_reqs_between_reseeds), .value(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:230:    // Write auto mode commands to the FIFOs that minimize the time it takes to reach the desired state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:235:    // Enable the EDN.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:236:    ral.ctrl.edn_enable.set(prim_mubi_pkg::MuBi4True);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:238:    // Notify the driver that the EDN was enabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:239:    cfg.edn_vif.drive_edn_disable(0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:240:    // Reenable assertions since the EDN is now enabled again.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:241:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:242:    $asserton(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:251:    // Create background thread that does endpoint requests.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:255:      m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:258:    if ((cfg.which_err_code == edn_ack_sm_err) || ($urandom_range(10, 1) < 8)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:259:      // Errors in ack_sm can be used to trigger transitions to the Error state in main_sm.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:262:      // Errors in main_sm can be used to trigger transitions to the Error state in ack_sm.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:263:      await_random_ack_sm_state(.mode(mode));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:266:    // Insert the selected error.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:268:    // CSRNG requests can drop if the SM reaches an error state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:269:    // The corresponding assertions can be disabled shortly since CSRNG must be disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:270:    // any time the EDN is disabled according to specification.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:272:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:273:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:275:      sfifo_rescmd_err, sfifo_gencmd_err: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:277:        fifo_base_path = fld_name.substr(0, last_index-1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:280:          fifo_forced_paths[i] = cfg.edn_vif.fifo_err_path(fifo_base_path, path_exts[i]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:282:        force_all_fifo_errs(fifo_forced_paths, fifo_forced_values, path_exts, fld,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:283:                            1'b1, cfg.which_fifo_err);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:285:          csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:286:          cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:289:      edn_ack_sm_err, edn_main_sm_err: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:294:          csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:295:          cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:305:          csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:306:          cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:309:      fifo_write_err, fifo_read_err, fifo_state_err: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:311:        fifo_name = cfg.which_fifo.name();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:314:        path1 = cfg.edn_vif.fifo_err_path(fifo_name, fifo_err_path[0][path_key]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:315:        path2 = cfg.edn_vif.fifo_err_path(fifo_name, fifo_err_path[1][path_key]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:316:        value1 = fifo_err_value[0][path_key];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:317:        value2 = fifo_err_value[1][path_key];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:318:        force_fifo_err(path1, path2, value1, value2, fld, 1'b1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:320:          csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:321:          cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:324:      sfifo_rescmd_err_test, sfifo_gencmd_err_test, edn_ack_sm_err_test,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:325:      edn_main_sm_err_test, edn_cntr_err_test, fifo_write_err_test, fifo_read_err_test,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:326:      fifo_state_err_test: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:336:            csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:337:            cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:339:          // Clear interrupt_enable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:340:          csr_wr(.ptr(ral.intr_enable), .value(32'd0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:341:          ral.ctrl.edn_enable.set(prim_mubi_pkg::MuBi4False);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:342:          ral.ctrl.cmd_fifo_rst.set(prim_mubi_pkg::MuBi4True);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:345:          check_interrupts(.interrupts((1 << FifoErr)), .check_set(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:353:    // Turn assertions back on
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:354:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:355:    $asserton(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:356:    cfg.edn_assert_vif.assert_on();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_vseq_list.sv:12:`include "edn_alert_vseq.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_vseq_list.sv:14:`include "edn_disable_vseq.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_vseq_list.sv:15:`include "edn_disable_auto_req_mode_vseq.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:23:  // For each round, randomly enable EDN to make sure the EDN won't provide valid response during
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:24:  // fatal alerts.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:26:    if ($urandom_range(0, 4) == 4) csr_wr(.ptr(ral.ctrl.edn_enable), .value(MuBi4True));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:31:    bit [31:0] backdoor_err_code_val;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:32:    bit [3:0] edn_enable;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:33:    bit exp_fifo_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:34:    // The error output of the prim_count primitive is flopped, leading to a total delay of 2 clock
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:35:    // cycles until error become visible via CSRs.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:37:        !uvm_re_match("*.u_fifo_cnt.gen_secure_ptrs*", if_proxy.path)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:41:    // FIFO errors are only signaled via the ERR_CODE CSR while EDN is enabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:42:    csr_rd(.ptr(ral.ctrl.edn_enable), .value(edn_enable), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:43:    exp_fifo_err = edn_enable == prim_mubi_pkg::MuBi4True;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:48:        csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:49:        cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:51:    end else if (!uvm_re_match("*.u_edn_ack_sm_ep*", if_proxy.path)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:52:      csr_rd_check(.ptr(ral.err_code.edn_ack_sm_err), .compare_value(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:54:        csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:55:        cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:60:        csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:61:        cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:63:    end else if (!uvm_re_match("*.u_prim_fifo_sync_gencmd*", if_proxy.path)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:65:          $sformatf("Expecting FIFO errors to be signaled via ERR_CODE CSR: %0d", exp_fifo_err),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:67:      csr_rd_check(.ptr(ral.err_code.sfifo_gencmd_err), .compare_value(exp_fifo_err));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:68:      csr_rd_check(.ptr(ral.err_code.fifo_state_err), .compare_value(exp_fifo_err));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:70:        csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:71:        cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:73:    end else if (!uvm_re_match("*.u_prim_fifo_sync_rescmd*", if_proxy.path)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:75:          $sformatf("Expecting FIFO errors to be signaled via ERR_CODE CSR: %0d", exp_fifo_err),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:77:      csr_rd_check(.ptr(ral.err_code.sfifo_rescmd_err), .compare_value(exp_fifo_err));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:78:      csr_rd_check(.ptr(ral.err_code.fifo_state_err), .compare_value(exp_fifo_err));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:80:        csr_rd(.ptr(ral.err_code), .value(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:81:        cov_vif.cg_error_sample(.err_code(backdoor_err_code_val));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:85:    // Check main_sm_state goes to error st.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:86:    csr_rd_check(.ptr(ral.main_sm_state), .compare_value(edn_pkg::Error));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:89:    send_edn_requests_during_fatal_alerts();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:92:  virtual task send_edn_requests_during_fatal_alerts();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:98:    `uvm_info(`gfn, $sformatf("Send %0h EDN reqs during fatal alert", send_edn_reqs), UVM_HIGH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:106:        `uvm_info(`gfn, $sformatf("Send EDN_%0d req during fatal alert", index), UVM_LOW)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:108:        // Assertion in design will check EDN should not respond during fatal alert.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:110:          m_endpoint_pull_seq[index].start(p_sequencer.endpoint_sequencer_h[index]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:118:                $sformatf("Waiting for EDN endpoint request timeout")
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:120:            csr_rd(.ptr(ral.main_sm_state.main_sm_state), .value(state), .backdoor(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:121:            if (edn_pkg::state_e'(state) == edn_pkg::Error) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:131:  `define RESCMD_FIFO tb.dut.u_edn_core.u_prim_fifo_sync_rescmd
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:132:  `define GENCMD_FIFO tb.dut.u_edn_core.u_prim_fifo_sync_gencmd
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:137:    $assertoff(0, `HIER_PATH(`RESCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:138:    $assertoff(0, `HIER_PATH(`GENCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:139:    $assertoff(0, `HIER_PATH(`RESCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:140:    $assertoff(0, `HIER_PATH(`GENCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:144:    $asserton(0, `HIER_PATH(`RESCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:145:    $asserton(0, `HIER_PATH(`GENCMD_FIFO, DataKnown_A));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:146:    $asserton(0, `HIER_PATH(`RESCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:147:    $asserton(0, `HIER_PATH(`GENCMD_FIFO, gen_normal_fifo.depthShallNotExceedParamDepth));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:150:  `undef RESCMD_FIFO
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:151:  `undef GENCMD_FIFO
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:5:// Test recoverable alerts with invalid mubi data type inputs and edn_bus_cmp_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:6:class edn_alert_vseq extends edn_base_vseq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:7:  `uvm_object_utils(edn_alert_vseq)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:14:  bit [31:0]                                              exp_recov_alert_sts;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:20:    // Create background thread that transitions the main sm to the expected state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:27:                 .flags(MuBi4False), .glen(0), .mode(edn_env_pkg::AutoReqMode), .wait_for_ack(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:33:  task test_edn_cs_hw_sts_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:38:    bit ack_err_during_hs = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:39:    bit ack_err_before_hs = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:40:    bit ack_err_after_hs = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:50:    // Re-randomize config without invalid mubi values and without clearing the FIFOs.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:52:    cfg.cmd_fifo_rst_pct  = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:58:    // When triggering ack errors precisely, trigger on the next state. The agent used for
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:59:    // triggering the ack error has a latency of one clock cycle.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:68:                                         exp_state inside {BootLoadIns, BootInsAckWait,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:69:                                                           BootLoadGen, BootGenAckWait,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:71:                                                           BootLoadUni, BootUniAckWait};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:72:      // Set the boot generate command to request the minimal amount of entropy.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:78:                                         exp_state inside {AutoLoadIns, AutoFirstAckWait,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:79:                                                           AutoAckWait, AutoDispatch,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:81:                                                           AutoCaptReseedCnt, AutoSendReseedCmd};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:82:      // In auto mode, minimize number of requests between reseeds and set the reseed command.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:83:      csr_wr(.ptr(ral.max_num_reqs_between_reseeds), .value(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:91:    // make the next CSRNG acknowledgement return an error.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:106:        // handshake, wait for the handshake to complete before forcing an ack error. Otherwise,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:117:        `uvm_info(`gfn, $sformatf("Triggering ack error precisely? %d", precise), UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:119:          // The err ack isn't inserted precisely in the expected state as we want to wait for
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:135:            ack_err_after_hs = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:138:            ack_err_before_hs = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:141:          // We insert the err ack precisely now.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:142:          ack_err_after_hs = valid && ready;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:143:          ack_err_before_hs = ack_err_after_hs ? 1'b0 : 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:145:        // Back up the previous value of hw_cmd_sts for the prediction.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:146:        csr_rd(.ptr(ral.hw_cmd_sts), .value(hw_cmd_sts_prev), .backdoor(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:150:        // The next acknowledgement should return an error status.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:153:        cfg.m_csrng_agent_cfg.cmd_force_ack = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:160:          ack_err_during_hs = valid && ready;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:161:          ack_err_before_hs = ack_err_during_hs ? 1'b0 : ack_err_before_hs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:163:        // Reintroduce delays for CSRNG acknowledgements and stop forcing the acknowledgement.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:165:        cfg.m_csrng_agent_cfg.cmd_force_ack = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:169:            ack_err_before_hs, ack_err_during_hs, ack_err_after_hs), UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:174:    ral.ctrl.edn_enable.set(cfg.enable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:177:    ral.ctrl.cmd_fifo_rst.set(cfg.cmd_fifo_rst);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:181:    // If coverage is enabled, record the values of the hw_cmd_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:186:          .cmd_ack(value[hw_cmd_ack]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:191:    send_generate = (exp_state inside {BootPulse, BootDone, BootLoadUni, BootUniAckWait,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:192:                                       AutoCaptReseedCnt, AutoSendReseedCmd});
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:194:    // Load constant genbits data to complete the generate request if needed.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:200:    // Disable the boot mode to trigger the uninstaniate command if needed.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:201:    if (exp_state inside {BootLoadUni, BootUniAckWait}) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:206:    // Wait for the CSRNG error status response to propagate through the EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:208:    // If the expected state is AutoLoadIns or AutoFirstAckWait we are expecting a SW command
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:210:    if (exp_state inside {AutoLoadIns, AutoFirstAckWait}) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:211:      `uvm_info(`gfn, "Backdoor polling sw_cmd_sts for error", UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:212:      csr_spinwait(.ptr(ral.sw_cmd_sts.cmd_sts), .exp_data(cfg.which_cmd_sts_err), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:214:      exp_cmd_sts[hw_cmd_ack] = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:216:      `uvm_info(`gfn, "Backdoor polling hw_cmd_sts for error", UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:217:      csr_spinwait(.ptr(ral.hw_cmd_sts.cmd_sts), .exp_data(cfg.which_cmd_sts_err), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:219:      exp_cmd_sts[hw_cmd_ack] = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:223:    // Expect the csrng_ack_err bit to be set in the recov_alert_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:224:    `uvm_info(`gfn, "Checking recov_alert_sts for error", UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:225:    exp_recov_alert_sts = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:226:    exp_recov_alert_sts[csrng_ack_err] = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:227:    csr_rd_check(.ptr(ral.recov_alert_sts), .compare_value(exp_recov_alert_sts));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:230:    `uvm_info(`gfn, "Checking hw_cmd_sts for error", UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:233:        (exp_state == BootInsAckWait) && precise && ack_err_before_hs ? 1'b0 :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:237:        (exp_state inside {AutoLoadIns, AutoFirstAckWait, AutoDispatch}) ? 1'b0           :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:238:        (exp_state == AutoCaptGenCnt) && precise && ack_err_before_hs    ? auto_mode_prev :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:239:        (exp_state == AutoSendGenCmd) && precise && ack_err_before_hs    ? auto_mode_prev :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:249:      BootInsAckWait: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:250:        exp_cmd_type = precise && ack_err_before_hs ? csrng_pkg::INV : csrng_pkg::INS;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:253:      AutoFirstAckWait,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:259:      BootGenAckWait: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:260:        exp_cmd_type = ack_err_during_hs || ack_err_after_hs ? csrng_pkg::GEN : cmd_type_prev;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:268:        exp_cmd_type = ack_err_during_hs || ack_err_after_hs ? csrng_pkg::GEN : cmd_type_prev;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:270:      AutoCaptReseedCnt,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:271:      AutoSendReseedCmd: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:272:        exp_cmd_type = ack_err_during_hs || ack_err_after_hs ? csrng_pkg::RES : cmd_type_prev;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:274:      AutoAckWait: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:275:        exp_cmd_type = precise && ack_err_after_hs ? csrng_pkg::GEN : cmd_type_prev;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:281:      BootUniAckWait: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:282:        exp_cmd_type = precise && ack_err_before_hs ? csrng_pkg::GEN : csrng_pkg::UNI;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:290:    // If coverage is enabled, record the values of the hw_cmd_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:295:          .cmd_ack(exp_cmd_sts[hw_cmd_ack]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:299:    // Check the sw_cmd_sts. If the expected state is AutoLoadIns or AutoFirstAckWait
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:301:    `uvm_info(`gfn, "Checking sw_cmd_sts for error", UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:303:    if (exp_state inside {AutoLoadIns, AutoFirstAckWait}) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:308:    exp_cmd_sts[sw_cmd_ack] = (cfg.auto_req_mode == MuBi4True) ? 1'b1 : 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:317:    // See if we can request some data if the generate has been issued.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:321:      m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:331:                                                  " receiving an error sts signal from CSRNG."})))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:334:    // Disable the EDN to prepare for the next test.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:336:    value = {prim_mubi_pkg::MuBi4False,  // edn_enable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:339:             prim_mubi_pkg::MuBi4False}; // cmd_fifo_rst
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:341:  endtask // test_edn_cs_hw_sts_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:343:  task test_edn_cs_sw_sts_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:352:    // make the next CSRNG acknowledgement return an error.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:366:        // The next acknowledgement should return an error status.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:369:        cfg.m_csrng_agent_cfg.cmd_force_ack = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:374:    ral.ctrl.edn_enable.set(cfg.enable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:377:    ral.ctrl.cmd_fifo_rst.set(cfg.cmd_fifo_rst);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:380:    // Wait for the CSRNG error status response to propagate through the EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:382:    csr_spinwait(.ptr(ral.sw_cmd_sts.cmd_sts), .exp_data(cfg.which_cmd_sts_err), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:384:    // Expect the csrng_ack_err bit to be set in the recov_alert_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:385:    exp_recov_alert_sts = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:386:    exp_recov_alert_sts[csrng_ack_err] = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:387:    csr_rd_check(.ptr(ral.recov_alert_sts), .compare_value(exp_recov_alert_sts));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:390:    exp_sw_cmd_sts[sw_cmd_ack] = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:396:    // Reintroduce delays for CSRNG acknowledgements and stop forcing the acknowledgement.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:398:    cfg.m_csrng_agent_cfg.cmd_force_ack = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:401:    // Disable the EDN to prepare for the next test.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:402:    value = {prim_mubi_pkg::MuBi4False,  // edn_enable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:405:             prim_mubi_pkg::MuBi4False}; // cmd_fifo_rst
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:407:  endtask // test_edn_cs_sw_sts_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:409:  task test_edn_bus_cmp_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:420:    // to induce edn bus cmp alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:427:    // Send GEN cmd w/ GLEN 1 (request single genbits)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:432:    // Request data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:433:    m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:437:    // Request data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:438:    m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:442:    // Request data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:443:    m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:447:    // Request data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:448:    m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:450:    // Send GEN cmd w/ GLEN 1 (request single genbits)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:456:    // Request data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:457:    m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:459:    // Check recov_alert_sts register
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:461:    exp_recov_alert_sts = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:462:    exp_recov_alert_sts[edn_bus_cmp_alert] = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:463:    csr_rd_check(.ptr(ral.recov_alert_sts), .compare_value(exp_recov_alert_sts));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:465:      cov_vif.cg_alert_sample(.recov_alert_sts(exp_recov_alert_sts));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:467:  endtask // edn_bus_cmp_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:477:      // Turn off DUT assertions so that the corresponding alert can fire
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:478:      cfg.edn_assert_vif.assert_off_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:483:    // Apply the bad settings, and confirm the corresponding alert is fired.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:484:    ral.ctrl.edn_enable.set(cfg.enable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:487:    ral.ctrl.cmd_fifo_rst.set(cfg.cmd_fifo_rst);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:492:    // Check the recov_alert_sts register
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:493:    reg_name = "recov_alert_sts";
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:500:                                 "_field_alert"});
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:502:    exp_recov_alert_sts = 32'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:503:    exp_recov_alert_sts[fld.get_lsb_pos()] = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:504:    csr_rd_check(.ptr(ral.recov_alert_sts), .compare_value(exp_recov_alert_sts));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:506:      cov_vif.cg_alert_sample(.recov_alert_sts(exp_recov_alert_sts));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:509:    // CSRNG requests can drop if the EDN is disabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:510:    // The corresponding assertions can be disabled shortly since CSRNG must be disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:511:    // any time the EDN is disabled according to specification.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:513:    $assertoff(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:514:    $assertoff(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:515:    // Set the CTRL register fields back to some valid MuBi4 value.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:516:    value = {prim_mubi_pkg::MuBi4False, // edn_enable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:519:             prim_mubi_pkg::MuBi4True}; // cmd_fifo_rst
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:521:    // Stop clearing the EDN FIFOs.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:522:    csr_wr(.ptr(ral.ctrl.cmd_fifo_rst), .value(prim_mubi_pkg::MuBi4False));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:523:    // Turn the assertions back on.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:524:    $asserton(0, "tb.csrng_if.cmd_push_if.H_DataStableWhenValidAndNotReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:525:    $asserton(0, "tb.csrng_if.cmd_push_if.ValidHighUntilReady_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:527:    // Clear the recov_alert_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:528:    csr_wr(.ptr(ral.recov_alert_sts), .value(32'b0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:529:    // Check the recov_alert_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:531:    csr_rd_check(.ptr(ral.recov_alert_sts), .compare_value(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:533:    // Start the CSRNG error status response alert test.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:534:    test_edn_cs_hw_sts_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:535:    test_edn_cs_sw_sts_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:537:    // Disable the EDN and clear the FIFOs.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:538:    ral.ctrl.edn_enable.set(prim_mubi_pkg::MuBi4False);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:541:    ral.ctrl.cmd_fifo_rst.set(prim_mubi_pkg::MuBi4True);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:543:    csr_wr(.ptr(ral.ctrl.cmd_fifo_rst), .value(prim_mubi_pkg::MuBi4False));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:544:    csr_wr(.ptr(ral.ctrl.edn_enable), .value(prim_mubi_pkg::MuBi4True));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:546:    // Clear the recov_alert_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:547:    csr_wr(.ptr(ral.recov_alert_sts), .value(32'b0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:548:    // Check the recov_alert_sts register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:550:    csr_rd_check(.ptr(ral.recov_alert_sts), .compare_value(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:552:    // edn_bus_cmp_alert test, verify EDN.CS_RDATA.BUS.CONSISTENCY
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:553:    test_edn_bus_cmp_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:557:    // Clear the recov_alert_sts register
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:558:    csr_wr(.ptr(ral.recov_alert_sts), .value(32'h0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:559:    // Check the recov_alert_sts register
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:560:    csr_rd_check(.ptr(ral.recov_alert_sts), .compare_value(0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:562:    // Turn assertions back on
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:563:    cfg.edn_assert_vif.assert_on_alert();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:567:endclass : edn_alert_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:23:    // Send GEN cmd w/ GLEN 1 (request single genbits)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:34:    // Request data
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:37:    m_endpoint_pull_seq.start(p_sequencer.endpoint_sequencer_h[endpoint_port]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:44:    string        fifo_base_path;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:46:    string        fifo_forced_paths [4];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:47:    bit           fifo_forced_values [4] = {1'b1, 1'b1, 1'b1, 1'b0};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:49:    // Turn off assertions
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:50:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_rescmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:51:    $assertoff(0, "tb.dut.u_edn_core.u_prim_fifo_sync_gencmd.DataKnown_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:52:    cfg.edn_assert_vif.assert_off();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:54:    // Enable intr_state
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:55:    csr_wr(.ptr(ral.intr_enable), .value(32'd3));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:62:      sfifo_rescmd_error, sfifo_gencmd_error: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:63:        fifo_base_path = fld_name.substr(0, last_index-1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:65:          fifo_forced_paths[i] = cfg.edn_vif.fifo_err_path(fifo_base_path, path_exts[i]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:67:        force_all_fifo_errs(fifo_forced_paths, fifo_forced_values, path_exts,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:68:                            ral.intr_state.edn_fatal_err, 1'b1, cfg.which_fifo_err);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:70:      edn_ack_sm_error, edn_main_sm_error: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:74:      edn_cntr_error: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:83:    // Turn assertions back on
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:84:    cfg.edn_assert_vif.assert_on();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:88:    // Turn off fatal alert check
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:89:    expect_fatal_alerts = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:6:// 1. csr seq, which requires scb to be disabled
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:18:      uvm_sequence    seq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:25:      // dut_init (reset) can be skipped
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:26:      if (do_apply_reset) edn_vseq.do_apply_reset = $urandom_range(0, 1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:27:      else edn_vseq.do_apply_reset = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:29:      edn_vseq.set_sequencer(p_sequencer);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:31:      // common sequences only intr_test enabled scb
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_stress_all_vseq.sv:37:      edn_vseq.start(p_sequencer);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:5:class edn_disable_auto_req_mode_vseq extends edn_base_vseq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:6:  `uvm_object_utils(edn_disable_auto_req_mode_vseq)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:13:  bit edn_reenable_done;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:22:                                       exp_state inside {AutoLoadIns, AutoFirstAckWait, AutoAckWait,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:24:                                                         AutoSendGenCmd, AutoCaptReseedCnt,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:25:                                                         AutoSendReseedCmd};)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:40:  task disable_edn(bit backdoor);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:46:    if (!backdoor) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:50:        csr_spinwait(.ptr(ral.ctrl.edn_enable), .exp_data(MuBi4False), .backdoor(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:51:        cfg.backdoor_disable = 1'b1; // Notify scoreboard of backdoor disable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:55:    csr_wr(.ptr(ral.ctrl), .value(ctrl_val), .backdoor(backdoor), .predict(backdoor));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:57:    // Let CSRNG agent know that EDN is disabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:58:    cfg.edn_vif.drive_edn_disable(1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:65:  task randomly_disable_edn();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:67:      uint wait_disable;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:68:      `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(wait_disable, wait_disable inside { [1:300] };)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:69:      `uvm_info(`gfn, $sformatf("Waiting %0d clock cycles before disabling EDN.", wait_disable),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:71:      cfg.clk_rst_vif.wait_n_clks(wait_disable);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:77:    disable_edn(.backdoor(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:84:    edn_reenable_done = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:86:    // Create background thread that randomly disables EDN and later re-enables it.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:90:        // Wait for EDN to come out of reset.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:92:        // Wait for the EDN to be enabled.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:93:        wait(cfg.base_vseq_edn_enabled);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:94:        // Disable EDN after a random number of cycles or in a random state.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:95:        randomly_disable_edn();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:98:        reset_asserted();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:101:        // Kill EDN initialization and endpoint requests if necessary.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:112:        reset_deasserted();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:119:        edn_reenable_done = 1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:126:  virtual task edn_init(string reset_kind = "HARD");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:129:        // requests between reseeds to 1 (to maximize coverage over time).
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:134:          csr_wr(.ptr(ral.max_num_reqs_between_reseeds), .value(1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:137:        // Exit thread: Wait for a signal from the thread that randomly disables EDN.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:163:          // Start endpoint_pull sequences
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:165:              (p_sequencer.endpoint_sequencer_h[j]);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:179:        // Thread 1: Start EDN endpoint requests, which is non-blocking, and keep the thread running
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:190:    `DV_WAIT(edn_reenable_done)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:191:    `uvm_info(`gfn, $sformatf("EDN re-enable done"), UVM_LOW)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:199:    // Disable EDN to terminate all the pending transactions in auto_req_mode.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:200:    cfg.edn_vif.drive_edn_disable(1);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:201:    csr_wr(.ptr(ral.ctrl.edn_enable), .value(MuBi4False));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:8:    .VIRTUAL_SEQUENCER_T(edn_virtual_sequencer),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:9:    .SCOREBOARD_T       (edn_scoreboard)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:49:    virtual_sequencer.csrng_sequencer_h = m_csrng_agent.sequencer;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:53:          (scoreboard.genbits_fifo.analysis_export);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:56:          (scoreboard.cs_cmd_fifo.analysis_export);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:60:            (scoreboard.endpoint_fifo[i].analysis_export);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:64:          (scoreboard.rsp_sts_fifo.analysis_export);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:69:        virtual_sequencer.endpoint_sequencer_h[i] = m_endpoint_agent[i].sequencer;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.core:19:      - edn_virtual_sequencer.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.core:20:      - edn_scoreboard.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.core:30:      - seq_lib/edn_alert_vseq.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.core:32:      - seq_lib/edn_disable_vseq.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.core:33:      - seq_lib/edn_disable_auto_req_mode_vseq.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:6:// It deals with the force paths in EDN interrupt and error tests,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:7:// and helps pass the disable signal to the csrng agent.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:14:  logic edn_disable_o;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:16:  function automatic string fifo_err_path(string fifo_name, string which_path);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:17:    return {core_path, ".", fifo_name, "_", which_path};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:18:  endfunction // fifo_err_path
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:22:      "edn_ack_sm": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:24:        return {core_path, ep_blk_path, ".u_edn_ack_sm_ep.state_q"};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:36:  function automatic drive_edn_disable(bit val);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:37:    edn_disable_o = val;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:32:                "{proj_root}/hw/dv/tools/dvsim/tests/alert_test.hjson",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:46:  reseed: 50
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:49:  uvm_test: edn_base_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:50:  uvm_test_seq: edn_base_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:52:  // Enable cdc instrumentation.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:53:  run_opts: ["+cdc_instrumentation_enabled=1"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:59:      uvm_test: edn_smoke_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:60:      uvm_test_seq: edn_smoke_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:65:      uvm_test: edn_smoke_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:66:      uvm_test_seq: edn_regwen_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:67:      reseed: 10
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:72:      uvm_test: edn_genbits_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:73:      uvm_test_seq: edn_genbits_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:74:      reseed: 300
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:79:      uvm_test: edn_stress_all_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:80:      uvm_test_seq: edn_stress_all_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:84:      name: edn_stress_all_with_rand_reset
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:85:      uvm_test: edn_stress_all_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:90:      uvm_test: edn_intr_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:91:      uvm_test_seq: edn_intr_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:95:      name: edn_alert
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:96:      uvm_test: edn_alert_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:97:      uvm_test_seq: edn_alert_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:98:      reseed: 200
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:103:      uvm_test: edn_err_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:104:      uvm_test_seq: edn_err_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:105:      reseed: 100
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:109:      name: edn_disable
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:110:      uvm_test: edn_disable_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:111:      uvm_test_seq: edn_disable_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:117:      name: edn_disable_auto_req_mode
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:118:      uvm_test: edn_disable_auto_req_mode_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson:119:      uvm_test_seq: edn_disable_auto_req_mode_vseq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_genbits_test.sv:5:class edn_genbits_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_genbits_test.sv:23:endclass : edn_genbits_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_err_test.sv:5:class edn_err_test extends edn_intr_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_err_test.sv:19:endclass : edn_err_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test.core:19:      - edn_alert_test.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test.core:20:      - edn_disable_test.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test.core:21:      - edn_disable_auto_req_mode_test.sv: {is_include_file: true}
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_intr_test.sv:5:class edn_intr_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_intr_test.sv:19:endclass : edn_intr_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_stress_all_test.sv:5:class edn_stress_all_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_stress_all_test.sv:16:endclass : edn_stress_all_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_alert_test.sv:5:class edn_alert_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_alert_test.sv:7:  `uvm_component_utils(edn_alert_test)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_alert_test.sv:14:    cfg.enable_pct        = 100;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_alert_test.sv:15:    // For test_edn_cs_sts_alert() only hardware controlled modes can be tested.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_alert_test.sv:18:    cfg.cmd_fifo_rst_pct  = 100;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_alert_test.sv:25:endclass : edn_alert_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:5:class edn_base_test extends cip_base_test #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:19:  // the base class dv_base_test creates the following instances:
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:23:  // the base class also looks up UVM_TEST_SEQ plusarg to create and run that seq in
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:27:    cfg.enable_pct = 100;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:29:    cfg.m_csrng_agent_cfg.cmd_zero_delays = 0; // For cmd_ack and cmd_ready
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:30:    cfg.m_csrng_agent_cfg.cmd_force_ack   = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:31:    cfg.m_csrng_agent_cfg.min_cmd_ack_dly = 4;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:32:    cfg.m_csrng_agent_cfg.max_cmd_ack_dly = 32;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:37:    // CSRNG should not return errors
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_base_test.sv:41:endclass : edn_base_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_auto_req_mode_test.sv:5:class edn_disable_auto_req_mode_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_auto_req_mode_test.sv:7:  `uvm_component_utils(edn_disable_auto_req_mode_test)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_auto_req_mode_test.sv:19:    cfg.force_disable_pct = 100;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_auto_req_mode_test.sv:27:endclass : edn_disable_auto_req_mode_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_test.sv:5:class edn_disable_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_test.sv:7:  `uvm_component_utils(edn_disable_test)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_test.sv:19:    cfg.force_disable_pct = 100;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_disable_test.sv:27:endclass : edn_disable_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_smoke_test.sv:5:class edn_smoke_test extends edn_base_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_smoke_test.sv:20:endclass : edn_smoke_test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:5:package edn_test_pkg;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:6:  // dep packages
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:19:  // package sources
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:26:  `include "edn_alert_test.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:27:  `include "edn_disable_test.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:28:  `include "edn_disable_auto_req_mode_test.sv"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tests/edn_test_pkg.sv:30:endpackage
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:21:  bit [MAX_NUM_ENDPOINTS - 1:0]   ep_requests;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:27:  assign ep_requests = {ep_req[6], ep_req[5], ep_req[4], ep_req[3],
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:55:  covergroup edn_endpoints_cg @(ep_requests);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:59:    cp_ep_requests: coverpoint ep_requests {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:60:      bins none = { $countones(ep_requests) == 0 };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:61:      bins some = { $countones(ep_requests) inside { [1:MAX_NUM_ENDPOINTS - 1] } };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:62:      bins all  = { $countones(ep_requests) == MAX_NUM_ENDPOINTS };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:107:      bins reseed_cmd   = { edn_env_pkg::AutoRes };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:165:    // We want to see reseed commands with every type of cp clen and flag0
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:167:    cr_reseed_intended: cross cp_acmd, cp_clen, cp_flags, cp_mode, cp_cmd_src {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:168:      // Ignore non reseed commands
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:170:      // Reseed commands in auto mode that aren't from the autoRes register aren't intended
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:173:      // Reseed commands in boot mode aren't intended
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:175:      // Reseed commands in sw mode that aren't from the sw register aren't intended
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:216:  covergroup edn_error_cg with function sample(err_code_test_e err_test);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:217:    option.name         = "edn_error_cg";
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:220:    cp_error_test: coverpoint err_test;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:221:  endgroup : edn_error_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:223:  covergroup edn_alert_cg with function sample(recov_alert_bit_e recov_alert);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:224:    option.name         = "edn_alert_cg";
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:227:    cp_recov_alert_cg: coverpoint recov_alert;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:228:  endgroup : edn_alert_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:239:                                                    bit cmd_ack);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:255:    cp_cmd_ack_cg: coverpoint cmd_ack {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:256:      bins ack    = { 1'b1 };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:257:      bins no_ack = { 1'b0 };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:263:                                                    bit cmd_ack, csrng_pkg::acmd_e acmd);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:279:    cp_cmd_ack: coverpoint cmd_ack {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:280:      bins ack    = { 1'b1 };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:281:      bins no_ack = { 1'b0 };
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:318:  `DV_FCOV_INSTANTIATE_CG(edn_error_cg, en_full_cov)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:319:  `DV_FCOV_INSTANTIATE_CG(edn_alert_cg, en_full_cov)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:339:  function automatic void cg_error_sample(bit[31:0] err_code);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:344:        edn_error_cg_inst.sample(enum_val);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:351:  endfunction : cg_error_sample
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:353:  function automatic void cg_alert_sample(bit[31:0] recov_alert_sts);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:354:    recov_alert_bit_e enum_val;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:357:      if(recov_alert_sts[enum_val]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:358:        edn_alert_cg_inst.sample(enum_val);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:365:  endfunction : cg_alert_sample
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:368:                                                    bit csrng_rsp_ack);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:369:    if (csrng_rsp_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:376:                                                   bit cmd_ack);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:377:    edn_sw_cmd_sts_cg_inst.sample(cmd_rdy, cmd_reg_rdy, cmd_sts, cmd_ack);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:382:                                                   bit cmd_ack, csrng_pkg::acmd_e acmd);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:383:    edn_hw_cmd_sts_cg_inst.sample(boot_mode, auto_mode, cmd_sts, cmd_ack, acmd);
