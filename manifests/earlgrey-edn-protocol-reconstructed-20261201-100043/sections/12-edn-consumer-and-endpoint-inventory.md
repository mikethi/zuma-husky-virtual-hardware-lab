# EDN CONSUMER AND ENDPOINT INVENTORY

/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_bind_fpv.sv:13:    .edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_bind_fpv.sv:14:    .edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:11:  output logic                   edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:12:  input                          edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:33:    .edn_req_o         ,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/tb/alert_handler_ping_timer_tb.sv:34:    .edn_ack_i         ,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/vip/alert_handler_ping_timer_assert_fpv.sv:13:  input                   edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/fpv/vip/alert_handler_ping_timer_assert_fpv.sv:14:  input                   edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/data/alert_handler_testplan.hjson:91:            Based on entropy test, this test request alert_sender and esc_receiver drivers to
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/data/alert_handler_testplan.hjson:134:            Stress the alert_handler's entropy request and make sure there is no spurious alert.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/data/alert_handler_testplan.hjson:268:      name: num_edn_reqs_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:37:  output logic                     edn_req_o,          // request to EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:38:  input                            edn_ack_i,          // ack from EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:81:  assign edn_req_o = (reseed_timer_q == '0);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler_ping_timer.sv:82:  assign reseed_en = edn_req_o & edn_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:38:  output edn_pkg::edn_req_t                edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:98:  logic edn_req, edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:101:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:103:  ) u_edn_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:108:    .req_i       ( edn_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:109:    .ack_o       ( edn_ack  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:126:    .edn_req_o          ( edn_req                        ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/rtl/alert_handler.sv:127:    .edn_ack_i          ( edn_ack                        ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_cov.sv:138:  covergroup num_edn_reqs_cg with function sample(int num_edn_reqs);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_cov.sv:139:    num_edn_reqs_cp: coverpoint num_edn_reqs {
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_cov.sv:175:    num_edn_reqs_cg = new();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:163:      int num_edn_reqs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:168:             check_edn_request_cycles();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:169:             num_edn_reqs++;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:170:            if (cfg.en_cov) cov.num_edn_reqs_cg.sample(num_edn_reqs);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:174:            num_edn_reqs = 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:182:  virtual task check_edn_request_cycles();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_scoreboard.sv:188:            while (edn_wait_cycles < MAX_EDN_REQ_WAIT_CYCLES) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/dv/env/alert_handler_env_pkg.sv:43:  parameter uint MAX_EDN_REQ_WAIT_CYCLES   = 600_000;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/alert_handler_component.core:16:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:80:  output logic edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:81:  input edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:415:    edn_req_o = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:505:        edn_req_o = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_lcmgr.sv:506:        if(edn_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl.sv:475:    .edn_req_o(lfsr_seed_en),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl.sv:476:    .edn_ack_i(1'b1),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/rtl/flash_ctrl_pkg.sv:95:  parameter int EdnWidth  = edn_pkg::ENDPOINT_BUS_WIDTH;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:24:  output edn_pkg::edn_req_t entropy_req_o          // Entropy Request
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:28:// Entropy Request FSM
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:38:logic edn_ack, edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:42:assign entropy_req_o.edn_req = edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast_entropy.sv:43:assign edn_ack = entropy_rsp_i.edn_ack;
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
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/dev_entropy.sv:22:  input dev_ack_i,                          // Write Valid (EDN_ACK)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/dev_entropy.sv:24:  output logic dev_wready_o,                // Write Ready (EDN_REQ)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast.sv:116:  output edn_pkg::edn_req_t entropy_req_o,    // Entropy Request
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast.sv:663:  .entropy_req_o ( entropy_req_o )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/rtl/ast.sv:980:`ASSERT_KNOWN(EntropyReeqKnownO_A, entropy_req_o, clk_ast_es_i,rst_ast_es_ni)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:9:      name: chip_sw_edn_entropy_reqs
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:10:      desc: '''Verify the entropy requests from all peripherals.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:13:            TODO: system level scenario: have all entropy sources request entropy in the same test
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:21:      tests: ["chip_sw_edn_entropy_reqs",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:23:              "chip_sw_entropy_src_ast_rng_req",]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:24:      bazel: ["//sw/device/tests:entropy_src_edn_reqs_test",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:26:              "//sw/device/tests:entropy_src_ast_rng_req_test",]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:32:            Verify that EDN delivers entropy in boot-time request mode and that the `edn_fips` bit correctly signals to endpoints whether the delivered entropy is derived from a FIPS/CC compliant seed or not.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:42:            - Enable EDN0 (the one connected to OTBN URND and other endpoints) in auto request mode.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:52:            - Enable EDN0 (the one connected to OTBN URND and other endpoints) in boot-time request mode.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_edn_testplan.hjson:79:            Verify that EDN delivers entropy in auto request mode.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_clkmgr_testplan.hjson:213:        "chip_sw_edn_entropy_reqs_jitter",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:9:      name: chip_sw_entropy_src_ast_rng_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:27:      tests: ["chip_sw_entropy_src_ast_rng_req"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:29:        "//sw/device/tests:entropy_src_ast_rng_req_test",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:39:            At the CSRNG, validate the reception of entropy req interrupt.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:43:            - Enable csrng and enable the entropy request interrupt.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:45:              there is a corresponding entropy request interrupt.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:49:              command, there is a corresponding entropy request interrupt.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/ip/chip_entropy_src_testplan.hjson:273:              - Whenever CSRNG has an outstanding entropy request ENTROPY_SRC can be enabled again.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/chip_testplan.hjson:406:              "chip_sw_edn_entropy_reqs_jitter"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:1323:          desc: Entropy request to the entropy distribution network for LFSR reseeding and ephemeral key derivation.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:6986:            The idea is that Entropy Source requests CSRNG's AES to halt and waits for CSRNG to acknowledge before it starts its SHA3.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:6987:            While SHA3 runs, Entropy Source keeps the request high.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:6988:            CSRNG may not drop the acknowledge before Entropy Source drops the request.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:14688:      name: csrng_cs_entropy_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:16251:        desc: Entropy request to the entropy distribution network for LFSR reseeding and ephemeral key derivation.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:19757:          The idea is that Entropy Source requests CSRNG's AES to halt and waits for CSRNG to acknowledge before it starts its SHA3.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:19758:          While SHA3 runs, Entropy Source keeps the request high.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:19759:          CSRNG may not drop the acknowledge before Entropy Source drops the request.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21163:        struct: edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21164:        signame: ast_edn_req_i
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21171:        netname: edn0_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21427:        struct: entropy_src_rng_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21923:        struct: entropy_src_hw_if_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21924:        signame: csrng_entropy_src_hw_if_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:21952:        default: entropy_src_pkg::CS_AES_HALT_REQ_DEFAULT
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22297:        struct: edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22298:        signame: edn0_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22319:        struct: edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:22320:        signame: edn1_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson:23233:        signame: entropy_src_tl_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/chip_earlgrey_verilator.sv:293:  entropy_src_pkg::entropy_src_rng_req_t es_rng_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/chip_earlgrey_verilator.sv:298:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/chip_earlgrey_verilator.sv:443:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/chip_earlgrey_verilator.sv:532:    .ast_edn_req_i                ( ast_edn_edn_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw310.sv:757:  entropy_src_pkg::entropy_src_rng_req_t es_rng_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw310.sv:762:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw310.sv:1005:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw310.sv:1115:    .ast_edn_req_i                ( ast_edn_edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw340.sv:748:  entropy_src_pkg::entropy_src_rng_req_t es_rng_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw340.sv:753:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw340.sv:996:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_cw340.sv:1099:    .ast_edn_req_i                ( ast_edn_edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_asic.sv:802:  entropy_src_pkg::entropy_src_rng_req_t es_rng_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_asic.sv:807:  edn_pkg::edn_req_t ast_edn_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_asic.sv:1033:    .entropy_req_o         ( ast_edn_edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/chip_earlgrey_asic.sv:1195:    .ast_edn_req_i                ( ast_edn_edn_req            ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:146:  input  edn_pkg::edn_req_t       ast_edn_req_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:168:  output entropy_src_pkg::entropy_src_rng_req_t       es_rng_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:522:  logic intr_csrng_cs_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:551:  entropy_src_pkg::entropy_src_hw_if_req_t       csrng_entropy_src_hw_if_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:553:  entropy_src_pkg::cs_aes_halt_req_t       csrng_cs_aes_halt_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:585:  edn_pkg::edn_req_t [7:0] edn0_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:587:  edn_pkg::edn_req_t [7:0] edn1_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:670:  tlul_pkg::tl_h2d_t       entropy_src_tl_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:760:  assign edn0_edn_req[2] = ast_edn_req_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:789:  assign edn1_edn_req[1] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:790:  assign edn1_edn_req[2] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:791:  assign edn1_edn_req[3] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:792:  assign edn1_edn_req[4] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:793:  assign edn1_edn_req[5] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:794:  assign edn1_edn_req[6] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:795:  assign edn1_edn_req[7] = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1437:      .edn_o(edn0_edn_req[1]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:1558:      .edn_o(edn0_edn_req[4]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2248:      .edn_o(edn0_edn_req[5]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2307:      .entropy_o(edn0_edn_req[3]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2343:      .edn_rnd_o(edn1_edn_req[0]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2345:      .edn_urnd_o(edn0_edn_req[6]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2392:      .edn_o(edn0_edn_req[0]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2425:      .intr_cs_entropy_req_o  (intr_csrng_cs_entropy_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2436:      .entropy_src_hw_if_o(csrng_entropy_src_hw_if_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2467:      .entropy_src_hw_if_i(csrng_entropy_src_hw_if_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2471:      .entropy_src_rng_o(es_rng_req_o),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2478:      .tl_i(entropy_src_tl_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2500:      .edn_i(edn0_edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2524:      .edn_i(edn1_edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2643:      .edn_o(edn0_edn_req[7]),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2679:      intr_csrng_cs_entropy_req, // IDs [175 +: 1]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv:2908:    .tl_entropy_src_o(entropy_src_tl_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1515:      name: chip_sw_entropy_src_ast_rng_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1517:      sw_images: ["//sw/device/tests:entropy_src_ast_rng_req_test:1:new_rules"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1531:      name: chip_sw_edn_entropy_reqs
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1533:      sw_images: ["//sw/device/tests:entropy_src_edn_reqs_test:1:new_rules"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1539:      name: chip_sw_edn_entropy_reqs_jitter
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:1541:      sw_images: ["//sw/device/tests:entropy_src_edn_reqs_test:1:new_rules"]
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson:2310:              "chip_sw_entropy_src_ast_rng_req",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/edn.core:20:      - rtl/edn_ack_sm.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn_testplan.hjson:118:      name: edn_endpoints_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:57:    { struct:  "edn",  // edn_req_t, edn_rsp_t
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:127:            The entropy complex modules, including EDN, track whether seeds or the entropy bits generated using those seeds have been derived from FIPS/CC compliant entropy.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:128:            EDN forwards this information to entropy consuming endpoints alongside the delivered entropy bits using the `edn_fips` bit.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/edn.hjson:571:          name: "EDN_ACK_SM_ERR",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:191:  logic err_code_edn_ack_sm_err_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1152:  //   F[edn_ack_sm_err]: 20:20
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1158:  ) u_err_code_edn_ack_sm_err (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1167:    .de     (hw2reg.err_code.edn_ack_sm_err.de),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1168:    .d      (hw2reg.err_code.edn_ack_sm_err.d),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1176:    .qs     (err_code_edn_ack_sm_err_qs)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_top.sv:1609:        reg_rdata_next[20] = err_code_edn_ack_sm_err_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:18:    logic                                 edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:19:  } edn_req_t;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:21:    logic                                 edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_pkg.sv:26:  parameter edn_req_t EDN_REQ_DEFAULT = '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_ack_sm.sv:8:module edn_ack_sm (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:24:  input  edn_req_t [NumEndPoints-1:0] edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:25:  output edn_rsp_t [NumEndPoints-1:0] edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:118:    `ASSERT_KNOWN(EdnEndPointOut_A, edn_o[i])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:120:    // Check that EDN data stays stable from edn_ack until the next EDN request or until EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:123:        ($rose(edn_o[i].edn_ack) && $past(|u_edn_core.edn_enable_fo)) |=>
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:125:            (edn_i[i].edn_req || !(|u_edn_core.edn_enable_fo))[->1])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:131:    `ASSERT(EdnFatalAlertNoRsp_A, alert[1] |-> edn_o[i].edn_ack == 0)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn.sv:153:      u_edn_core.gen_ep_blk[i].u_edn_ack_sm_ep.u_state_regs,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_reg_pkg.sv:203:    } edn_ack_sm_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:24:  input  edn_req_t [NumEndPoints-1:0] edn_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:25:  output edn_rsp_t [NumEndPoints-1:0] edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:139:  logic                      edn_ack_sm_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:140:  logic [NumEndPoints-1:0]   edn_ack_sm_err;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:311:                             edn_ack_sm_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:324:  assign edn_ack_sm_err_sum = (|edn_ack_sm_err) ||
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:352:  assign hw2reg.err_code.edn_ack_sm_err.d = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:353:  assign hw2reg.err_code.edn_ack_sm_err.de = edn_ack_sm_err_sum;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:559:         (cs_cmd_req_vld_out_q && !reject_csrng_entropy) || cs_cmd_req_vld_hold_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:653:         reject_csrng_entropy ? csrng_hw_cmd_ack_q :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:877:    assign packer_arb_req[i] = !packer_ep_rvalid[i] && edn_i[i].edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:973:    assign edn_o[i].edn_ack = packer_ep_ack[i];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:977:    edn_ack_sm u_edn_ack_sm_ep (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:981:      .req_i            (edn_i[i].edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:987:      .ack_sm_err_o     (edn_ack_sm_err[i])
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/rtl/edn_core.sv:1001:  `ASSERT(CsErrAcceptNoEntropy_A, reject_csrng_entropy |-> packer_cs_push == 0)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/sva/edn_assert_if.sv:21:    tb.dut.u_edn_core.gen_ep_blk[0].u_edn_ack_sm_ep
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:22:  edn_pkg::edn_req_t [MAX_NUM_ENDPOINTS - 1:0] endpoint_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:23:  edn_pkg::edn_rsp_t [MAX_NUM_ENDPOINTS - 1:0] endpoint_rsp;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:30:  push_pull_if#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:39:  edn#(.NumEndPoints(MAX_NUM_ENDPOINTS)) dut (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:46:    .edn_i                     (endpoint_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:47:    .edn_o                     (endpoint_rsp),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:60:    assign endpoint_req[i].edn_req = endpoint_if[i].req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:61:    assign endpoint_if[i].ack = endpoint_rsp[i].edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:62:    assign endpoint_if[i].d_data = {endpoint_rsp[i].edn_fips, endpoint_rsp[i].edn_bus};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/tb.sv:64:      uvm_config_db#(virtual push_pull_if#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)))::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:9:  push_pull_agent_cfg#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_cfg.sv:83:    edn_ack_sm_err  :/ 5,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_virtual_sequencer.sv:11:  push_pull_sequencer#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:63:    edn_ack_sm_error      = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:71:    edn_ack_sm_err        = 2,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env_pkg.sv:79:    edn_ack_sm_err_test   = 10,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_genbits_vseq.sv:9:  push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:9:  push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:75:    bit [MAX_NUM_ENDPOINTS-1:0] edn_reqs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:80:    `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(edn_reqs, $countones(edn_reqs) == cfg.num_endpoints;)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_vseq.sv:84:      if (edn_reqs[j]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_smoke_vseq.sv:10:  push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)   m_endpoint_pull_seq[MAX_NUM_ENDPOINTS];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_smoke_vseq.sv:16:    m_endpoint_pull_seq[0] = push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)::type_id::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_smoke_vseq.sv:24:    m_endpoint_pull_seq[0] = push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)::type_id::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:12:  push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)   m_endpoint_pull_seq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:16:  bit [edn_pkg::ENDPOINT_BUS_WIDTH - 1:0]       edn_bus[MAX_NUM_ENDPOINTS];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:19:  // Await a randomly selected state of the edn_ack_sm at index `idx`.  If the state is not reached
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:26:    state_path = cfg.edn_vif.sm_err_path("edn_ack_sm", endpoint_port);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:245:    m_endpoint_pull_seq = push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)::type_id::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:258:    if ((cfg.which_err_code == edn_ack_sm_err) || ($urandom_range(10, 1) < 8)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:289:      edn_ack_sm_err, edn_main_sm_err: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_err_vseq.sv:324:      sfifo_rescmd_err_test, sfifo_gencmd_err_test, edn_ack_sm_err_test,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:51:    end else if (!uvm_re_match("*.u_edn_ack_sm_ep*", if_proxy.path)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:52:      csr_rd_check(.ptr(ral.err_code.edn_ack_sm_err), .compare_value(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:89:    send_edn_requests_during_fatal_alerts();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:92:  virtual task send_edn_requests_during_fatal_alerts();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:95:    push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH) m_endpoint_pull_seq[MAX_NUM_ENDPOINTS];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:96:    bit [MAX_NUM_ENDPOINTS-1:0] send_edn_reqs = $urandom();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:98:    `uvm_info(`gfn, $sformatf("Send %0h EDN reqs during fatal alert", send_edn_reqs), UVM_HIGH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:100:    foreach (send_edn_reqs[i]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:101:      if (send_edn_reqs[i]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:114:                  uvm_hdl_read($sformatf("%0s[%0d].edn_req", "tb.dut.u_edn_core.edn_i", index),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:118:                $sformatf("Waiting for EDN endpoint request timeout")
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_common_vseq.sv:122:              cov_vif.cg_edn_endpoint_err_req_sample(.endpoint(index));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:11:  push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)   m_endpoint_pull_seq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:62:    m_endpoint_pull_seq = push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)::type_id::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:320:          csrng_pkg::GENBITS_BUS_WIDTH/edn_pkg::ENDPOINT_BUS_WIDTH;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_alert_vseq.sv:413:    m_endpoint_pull_seq = push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)::type_id::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:12:  push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)   m_endpoint_pull_seq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:28:    m_endpoint_pull_seq = push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)::type_id::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_intr_vseq.sv:70:      edn_ack_sm_error, edn_main_sm_error: begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:9:  push_pull_host_seq#(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:101:        // Kill EDN initialization and endpoint requests if necessary.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:145:    bit [MAX_NUM_ENDPOINTS-1:0] edn_reqs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:150:    `DV_CHECK_STD_RANDOMIZE_WITH_FATAL(edn_reqs, $countones(edn_reqs) == cfg.num_endpoints;)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:156:      if (edn_reqs[j]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/seq_lib/edn_disable_auto_req_mode_vseq.sv:179:        // Thread 1: Start EDN endpoint requests, which is non-blocking, and keep the thread running
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:14:  push_pull_agent#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH))
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:30:      m_endpoint_agent[i] = push_pull_agent#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH))::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_env.sv:32:      uvm_config_db#(push_pull_agent_cfg#(.HostDataWidth(edn_pkg::FIPS_ENDPOINT_BUS_WIDTH)))::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:22:      "edn_ack_sm": begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/env/edn_if.sv:24:        return {core_path, ep_blk_path, ".u_edn_ack_sm_ep.state_q"};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_bind.sv:10:    .ep_req   ({edn_i[6].edn_req, edn_i[5].edn_req, edn_i[4].edn_req, edn_i[3].edn_req,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_bind.sv:11:                edn_i[2].edn_req, edn_i[1].edn_req, edn_i[0].edn_req})
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:8:  input logic [edn_env_pkg::MAX_NUM_ENDPOINTS - 1:0]   ep_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:30:  covergroup edn_cfg_cg with function sample(bit [2:0] num_endpoints,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:55:  covergroup edn_endpoints_cg @(ep_requests);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:56:    option.name         = "edn_endpoints_cg";
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:64:  endgroup : edn_endpoints_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:305:  covergroup edn_endpoint_err_req_cg with function sample(uint endpoint);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:306:    option.name         = "edn_endpoint_err_req_cg";
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:313:  endgroup : edn_endpoint_err_req_cg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:316:  `DV_FCOV_INSTANTIATE_CG(edn_endpoints_cg, en_full_cov)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:323:  `DV_FCOV_INSTANTIATE_CG(edn_endpoint_err_req_cg, en_full_cov)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:327:    edn_cfg_cg_inst.sample(cfg.num_endpoints,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:386:  function automatic void cg_edn_endpoint_err_req_sample(uint endpoint);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:387:    edn_endpoint_err_req_cg_inst.sample(endpoint);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/cov/edn_cov_if.sv:388:  endfunction : cg_edn_endpoint_err_req_sample
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_env_pkg.sv.tpl:70:  parameter uint NUM_SRAM_EDN_REQ = 12;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_env_pkg.sv.tpl:71:  parameter uint NUM_OTBN_EDN_REQ = 10;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:94:      process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:359:  virtual task process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:388:      if (edn_data_q.size() == NUM_OTBN_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:418:      end else if ((edn_data_q.size() - NUM_OTBN_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:495:          if (edn_data_q.size() == NUM_SRAM_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl_scoreboard.sv.tpl:520:          end else if ((edn_data_q.size() - NUM_SRAM_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl.hjson:1741:      desc:    "Entropy request to the entropy distribution network for LFSR reseeding and ephemeral key derivation."
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/otp_ctrl.hjson.tpl:275:      desc:    "Entropy request to the entropy distribution network for LFSR reseeding and ephemeral key derivation."
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:32:  output logic                                       edn_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:33:  input                                              edn_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:353:  logic edn_req_d, edn_req_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:354:  assign edn_req_o = edn_req_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:373:    edn_req_d = edn_req_q & ~edn_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:429:            // Go and ingest a block of entropy if required.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:446:        edn_req_d = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:447:        if (edn_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:526:        edn_req_d = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:527:        if (edn_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:530:          if (entropy_cnt == req_bundle.nonce_size) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:579:      edn_req_q     <= 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:583:      edn_req_q     <= edn_req_d;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_kdi.sv:592:  `ASSERT_KNOWN(EdnReqKnown_A,             edn_req_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:31:  output edn_pkg::edn_req_t                          edn_o,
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
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:1103:    .edn_req_o               ( key_edn_req             ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl.sv:1104:    .edn_ack_i               ( key_edn_ack             ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:41:  output logic                     edn_req_o,          // request to EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:42:  input                            edn_ack_i,          // ack from EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:73:                        (edn_req_o) ? reseed_cnt_q        :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:77:  assign edn_req_o = (reseed_cnt_q >= LfsrUsageThreshold);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:78:  assign reseed_en = edn_req_o & edn_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/rtl/otp_ctrl_lfsr_timer.sv:391:  `ASSERT_KNOWN(EdnReqKnown_A,      edn_req_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl.core:23:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:82:      process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:354:  virtual task process_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:383:      if (edn_data_q.size() == NUM_OTBN_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:413:      end else if ((edn_data_q.size() - NUM_OTBN_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:490:          if (edn_data_q.size() == NUM_SRAM_EDN_REQ) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_scoreboard.sv:515:          end else if ((edn_data_q.size() - NUM_SRAM_EDN_REQ) % 2 != 0) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_env_pkg.sv:65:  parameter uint NUM_SRAM_EDN_REQ = 12;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/env/otp_ctrl_env_pkg.sv:66:  parameter uint NUM_OTBN_EDN_REQ = 10;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/keymgr.core:13:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr.sv:68:  output edn_pkg::edn_req_t edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_reseed_ctrl.sv:25:  output edn_pkg::edn_req_t edn_o,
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
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/rtl/keymgr_pkg.sv:20:  parameter int EdnWidth = edn_pkg::ENDPOINT_BUS_WIDTH;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:38:  assign keymgr_if.edn_req   = edn_if[0].req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/tb.sv:39:  assign keymgr_if.edn_ack   = edn_if[0].ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:38:  wire edn_clk, edn_rst_n, edn_req, edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:73:  bit start_edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:76:  bit edn_req_cnt;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:82:  bit edn_req_sync;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:83:  bit edn_req_ack_sync;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:84:  bit edn_req_ack_sync_done;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:85:  bit edn_req_ack_sync_done_qq;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:145:    start_edn_req = 0;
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
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/env/keymgr_if.sv:661:  `ASSERT(CheckEdn2ndReq, $rose(edn_req_sync) && edn_req_cnt == 1 |->
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:101:  output edn_pkg::edn_req_t edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:786:  logic edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:788:  logic edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:800:    end else if (edn_req && edn_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:819:  assign edn_req = ~rnd_valid_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:821:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:827:    .req_i(edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rtl/rv_core_ibex.sv:828:    .ack_o(edn_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rv_core_ibex.core:19:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:16:  parameter int unsigned EntropyWidth         = edn_pkg::ENDPOINT_BUS_WIDTH,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:37:  output logic                    entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:38:  input  logic                    entropy_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:71:    assign entropy_req_o = SecSkipPRNGReseeding ? 1'b0         : reseed_req_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:75:    assign buffer_valid_d = entropy_req_o && entropy_ack_i ? ~buffer_valid_q : buffer_valid_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:78:    assign buffer_d = entropy_req_o && entropy_ack_i && !buffer_valid_q ? entropy_i : buffer_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:91:    assign seed_valid = buffer_valid_q & entropy_req_o & entropy_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:97:    assign entropy_req_o = SecSkipPRNGReseeding ? 1'b0         : reseed_req_i & ~seed_valid;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_clearing.sv:108:      .wvalid_i ( entropy_ack_i ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:19:  parameter int unsigned EntropyWidth         = edn_pkg::ENDPOINT_BUS_WIDTH,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:33:  // Entropy request interfaces for clearing and masking PRNGs
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:34:  output logic                        entropy_clearing_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:35:  input  logic                        entropy_clearing_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:37:  output logic                        entropy_masking_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:38:  input  logic                        entropy_masking_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:209:    .entropy_req_o ( entropy_clearing_req_o ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:210:    .entropy_ack_i ( entropy_clearing_ack_i ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:505:    .entropy_req_o        ( entropy_masking_req_o      ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_core.sv:506:    .entropy_ack_i        ( entropy_masking_ack_i      ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:103:  parameter int unsigned EntropyWidth         = edn_pkg::ENDPOINT_BUS_WIDTH,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:145:  output logic                        entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:146:  input  logic                        entropy_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:271:    logic unused_entropy_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:273:    assign unused_entropy_ack = entropy_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:275:    assign entropy_req_o      = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:310:      .entropy_req_o ( entropy_req_o       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_cipher_core.sv:311:      .entropy_ack_i ( entropy_ack_i       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_masking.sv:16:  parameter  int unsigned EntropyWidth = edn_pkg::ENDPOINT_BUS_WIDTH,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_masking.sv:40:  output logic                    entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_masking.sv:41:  input  logic                    entropy_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_masking.sv:105:   .seed_req_o          (entropy_req_o),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_prng_masking.sv:106:   .seed_ack_i          (entropy_ack_i),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:52:  output edn_pkg::edn_req_t                         edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:67:  localparam int unsigned EntropyWidth = edn_pkg::ENDPOINT_BUS_WIDTH;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:76:  logic                      edn_req_int;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:77:  logic                      edn_req_hold_d, edn_req_hold_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:78:  logic                      edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:79:  logic                      edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:82:  logic                      entropy_clearing_req, entropy_masking_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:83:  logic                      entropy_clearing_ack, entropy_masking_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:130:  assign edn_req_int          = entropy_clearing_req | entropy_masking_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:132:  assign entropy_clearing_ack =  entropy_clearing_req & edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:133:  assign entropy_masking_ack  = ~entropy_clearing_req & entropy_masking_req & edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:139:  assign edn_req        = edn_req_int | edn_req_hold_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:140:  assign edn_req_hold_d = (edn_req_hold_q | edn_req) & ~edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:141:  always_ff @(posedge clk_i or negedge rst_ni) begin : edn_req_reg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:143:      edn_req_hold_q <= '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:145:      edn_req_hold_q <= edn_req_hold_d;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:160:    .src_req_i  ( edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:161:    .src_ack_o  ( edn_ack       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:162:    .dst_req_o  ( edn_o.edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:163:    .dst_ack_i  ( edn_i.edn_ack ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:192:    .entropy_clearing_req_o ( entropy_clearing_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:193:    .entropy_clearing_ack_i ( entropy_clearing_ack ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:195:    .entropy_masking_req_o  ( entropy_masking_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes.sv:196:    .entropy_masking_ack_i  ( entropy_masking_ack  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:41:  logic edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:92:    .edn_o           (edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/rtl/aes_wrap.sv:93:    .edn_i           ({edn_req, 1'b1, 32'h12345678}),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_reseed_if.sv:16:  parameter int unsigned EntropyWidth = edn_pkg::ENDPOINT_BUS_WIDTH
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_reseed_if.sv:22:  input logic                    entropy_clearing_req,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_reseed_if.sv:23:  input logic                    entropy_clearing_ack,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_reseed_if.sv:36:  input logic entropy_masking_req,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_reseed_if.sv:37:  input logic entropy_masking_ack
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_reseed_if.sv:48:    ##[1:20] entropy_clearing_req && (`EN_MASKING == entropy_masking_req) || alert_fatal)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_bind.sv:33:    .entropy_clearing_req(entropy_clearing_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_bind.sv:34:    .entropy_clearing_ack(entropy_clearing_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_bind.sv:45:    .entropy_masking_req (entropy_masking_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_bind.sv:46:    .entropy_masking_ack (entropy_masking_ack)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_bind.sv:54:    .entropy_masking_req(entropy_masking_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_bind.sv:55:    .entropy_masking_ack(entropy_masking_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_masking_reseed_if.sv:15:  parameter int unsigned EntropyWidth = edn_pkg::ENDPOINT_BUS_WIDTH,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_masking_reseed_if.sv:21:  // Entropy request/ack signals
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_masking_reseed_if.sv:22:  input logic entropy_masking_req,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_masking_reseed_if.sv:23:  input logic entropy_masking_ack,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_masking_reseed_if.sv:52:  `ASSERT(MaskingPrngStatePartMatchesEdnInput_A, entropy_masking_req && entropy_masking_ack
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/sva/aes_masking_reseed_if.sv:59:      ##[1:20] entropy_masking_req || alert_fatal)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/tb/tb.sv:18:  wire                                    edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:20:    // Wait for entropy_clearing_req to verify the reseeding is triggered.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:22:    `uvm_info(`gfn, $sformatf("Checking that entropy_clearing_req goes high, currently %d",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:23:        cfg.aes_reseed_vif.entropy_clearing_req), UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:25:        wait (cfg.aes_reseed_vif.entropy_clearing_req) request_seen = 1;,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:27:        "Timeout waiting for entropy_clearing_req")
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:32:    // Wait for entropy_masking_req to go high to verify the reseeding is triggered.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:34:    `uvm_info(`gfn, $sformatf("Checking that entropy_masking_req goes high, currently %d",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:35:        cfg.aes_reseed_vif.entropy_masking_req), UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:37:        wait (cfg.aes_reseed_vif.entropy_masking_req) request_seen = 1;,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:39:        "Timeout waiting for entropy_masking_req")
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:41:    // Wait for entropy_masking_req to go low again to verify the reseeding finishes.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:43:    `uvm_info(`gfn, $sformatf("Checking that entropy_masking_req goes low, currently %d",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:44:        cfg.aes_reseed_vif.entropy_masking_req), UVM_MEDIUM)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:46:        wait (!cfg.aes_reseed_vif.entropy_masking_req) request_seen = 1;,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:48:        "Timeout waiting for entropy_masking_req")
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:53:    // Check entropy_clearing_req to verify the reseeding is actually triggered.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:65:    `DV_CHECK_EQ_FATAL(cfg.aes_reseed_vif.entropy_clearing_req |
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:66:                       cfg.aes_reseed_vif.entropy_masking_req, 1'b0)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:125:            // Check entropy_masking_req to verify the reseeding is actually triggered.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:145:        // There is no masking PRNG and hence no block counter. entropy_masking_req must never be
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_reseed_vseq.sv:147:        `DV_CHECK_EQ_FATAL(cfg.aes_reseed_vif.entropy_masking_req, 1'b0)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_base_vseq.sv:1070:    if ((cfg.aes_reseed_vif.entropy_clearing_req == 1'b1) ||
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/env/seq_lib/aes_base_vseq.sv:1071:        (cfg.aes_reseed_vif.entropy_masking_req == 1'b1)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/pre_dv/aes_cipher_core_tb/rtl/aes_cipher_core_tb.sv:33:  localparam int unsigned EntropyWidth = edn_pkg::ENDPOINT_BUS_WIDTH;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/pre_dv/aes_cipher_core_tb/rtl/aes_cipher_core_tb.sv:50:  logic                        entropy_masking_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/pre_dv/aes_cipher_core_tb/rtl/aes_cipher_core_tb.sv:89:    .entropy_req_o        ( entropy_masking_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/pre_dv/aes_cipher_core_tb/rtl/aes_cipher_core_tb.sv:90:    .entropy_ack_i        ( 1'b1                ), // This TB has always entropy available.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/pre_dv/aes_cipher_core_tb/rtl/aes_cipher_core_tb.sv:158:    end else if (entropy_masking_req) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:273:      desc: '''Entropy required for countermeasures can be configured to be provided by software or
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:275:            provided within a configurable time window. The cadence of entropy requested from EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:479:          Note that once software has configured a value different from `idle_mode` after reset, and set the !!CFG_SHADOWED.entropy_ready bit afterwards, the PRNG configuration cannot be changed anymore (unless an EDN request timeout occurs when running in EDN mode).
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:501:              Once the !!CFG_SHADOWED.entropy_ready bit is set after reset, the module requests fresh entropy from EDN for reseeding the internal PRNG.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:508:              Alternatively, software can manually initiate reseeding operations using !!CMD.entropy_req while the module is idle.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:513:              Also, if the entropy complex becomes unavailable, there is a way to leave this mode and enter the fall-back software mode.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:521:              This entropy mode is a fall-back option to be used if the entropy complex is not available.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac.hjson:649:          name: "entropy_req"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac_testplan.hjson:134:            - "cmd.entropy_req": Request an EDN entropy
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/kmac_testplan.hjson:136:            - "entropy_refresh_threshold_shadowed": The threshold when KMAC should request an EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:63:  output edn_pkg::edn_req_t entropy_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:295:  logic        entropy_refresh_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:530:  assign entropy_refresh_req = reg2hw.cmd.entropy_req.q
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:531:                            && reg2hw.cmd.entropy_req.qe;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1224:    logic entropy_req, entropy_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1225:    logic [edn_pkg::ENDPOINT_BUS_WIDTH-1:0] entropy_data;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1230:      .Width(edn_pkg::ENDPOINT_BUS_WIDTH),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1239:      .src_req_i (entropy_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1240:      .src_ack_o (entropy_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1241:      .dst_req_o (entropy_o.edn_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1242:      .dst_ack_i (entropy_i.edn_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1259:      .entropy_req_o (entropy_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1260:      .entropy_ack_i (entropy_ack),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1291:      .entropy_refresh_req_i (entropy_refresh_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1333:    logic unused_entropy_refresh_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac.sv:1337:    assign unused_entropy_refresh_req = entropy_refresh_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reduced.sv:52:  input  logic                    entropy_refresh_req_i, // one pulse at the beginning
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reduced.sv:54:  output logic                    entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reduced.sv:55:  input  logic                    entropy_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reduced.sv:266:    .entropy_req_o (entropy_req_o),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reduced.sv:267:    .entropy_ack_i (entropy_ack_i),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reduced.sv:289:    .entropy_refresh_req_i (entropy_refresh_req_i),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_top.sv:250:  logic cmd_entropy_req_wd;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_top.sv:1093:  //   F[entropy_req]: 8:8
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_top.sv:1096:  ) u_cmd_entropy_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_top.sv:1099:    .wd     (cmd_entropy_req_wd),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_top.sv:1103:    .q      (reg2hw.cmd.entropy_req.q),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_top.sv:1107:  assign reg2hw.cmd.entropy_req.qe = cmd_qe;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_top.sv:2772:  assign cmd_entropy_req_wd = reg_wdata[8];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:21:  output logic                            entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:22:  input                                   entropy_ack_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:23:  input [edn_pkg::ENDPOINT_BUS_WIDTH-1:0] entropy_data_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:58:  input entropy_refresh_req_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:131:    //     also sets the entropy mode to EdnMode. Then this FSM moves to EdnReq
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:181:  // "Wait Timer": This timer is in active when FSM sends entropy request to EDN
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:197:  logic [edn_pkg::ENDPOINT_BUS_WIDTH-1:0] seed;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:229:  // Internal entropy request signals.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:230:  logic entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:231:  logic entropy_req_hold_d, entropy_req_hold_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:311:  assign hash_cnt_clr = hash_cnt_clr_i || threshold_hit || entropy_refresh_req_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:362:   .PartialSeedWidth      (edn_pkg::ENDPOINT_BUS_WIDTH),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:460:  // Upon escalation or in case the EDN wait timer expires the entropy_req signal
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:465:  assign entropy_req_o      = entropy_req | entropy_req_hold_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:466:  assign entropy_req_hold_d = (entropy_req_hold_q | entropy_req) & ~entropy_ack_i;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:469:      entropy_req_hold_q <= '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:471:      entropy_req_hold_q <= entropy_req_hold_d;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:516:    entropy_req = 1'b 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:589:            (entropy_refresh_req_i || threshold_hit_q)) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:606:        entropy_req = seed_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:615:        end else if (entropy_req_o && entropy_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_entropy.sv:761:  `ASSERT_INIT(EdnBusWidth_A, edn_pkg::ENDPOINT_BUS_WIDTH == 32)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_reg_pkg.sv:134:    } entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_pkg.sv:111:  // Entropy Mode Selection : Should be matched to register package Enum value
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/rtl/kmac_pkg.sv:214:    // KMAC mode needs uniformly distributed entropy. The request will be
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/kmac.core:23:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:88:    .entropy_o          (edn_if[0].req                     ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/tb.sv:89:    .entropy_i          ({edn_if[0].ack, edn_if[0].d_data} )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_scoreboard.sv:222:  // This task waits until an entropy request is sent,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_scoreboard.sv:232:          // Entropy interface is native 32 bits - prim_edn_req component internally
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_scoreboard.sv:779:          if (item.a_data[KmacEntropyReqIdx]) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:125:  rand bit entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:325:    wr_entropy_req_cmd();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:889:        wr_entropy_req_cmd();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:912:  // The entropy_req is `r0w1c` field.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:913:  // If user wants to set `entropy_req`, this task will always write 1 to the register.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:914:  // If user do not want to set `entropy_req`, this task has 10% possibility to write 0 to the
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:916:  virtual task wr_entropy_req_cmd();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:917:    if (entropy_req || $urandom_range(0, 9) == 9) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_base_vseq.sv:918:      csr_wr(.ptr(ral.cmd.entropy_req), .value(entropy_req));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_common_vseq.sv:22:      "tb.dut.gen_entropy.u_prim_sync_reqack_data.u_prim_sync_reqack.SyncReqAckHoldReq");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_common_vseq.sv:24:      "tb.dut.gen_entropy.u_prim_sync_reqack_data.u_prim_sync_reqack.SyncReqAckAckNeedsReq");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_entropy_refresh_vseq.sv:8:// 2). Allow `entropy_req` to request another entropy data.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_entropy_refresh_vseq.sv:16:    entropy_req  dist {0 :/ 19, 1 :/ 1};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_lc_escalation_vseq.sv:12:      "tb.dut.gen_entropy.u_prim_sync_reqack_data.u_prim_sync_reqack.SyncReqAckAckNeedsReq");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/seq_lib/kmac_smoke_vseq.sv:73:    entropy_req    == 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/env/kmac_env_pkg.sv:136:    KmacEntropyReqIdx = 8,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:43:  logic entropy_refresh_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:45:  logic entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:77:    .entropy_refresh_req_i(entropy_refresh_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:79:    .entropy_req_o(entropy_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:80:    .entropy_ack_i(1'b1),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:135:  logic             entropy_req_d, entropy_req_q, entropy_req_fell;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:166:  // Track falling edges of entropy_req. The end of the reseed operation is signaled with
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:167:  // entropy_req going low.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:168:  assign entropy_req_d = entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:169:  always_ff @(posedge clk_i or negedge rst_ni) begin : reg_entropy_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:171:      entropy_req_q <= '0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:173:      entropy_req_q <= entropy_req_d;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:176:  assign entropy_req_fell = entropy_req_q & ~entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:182:    end else if (entropy_req) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:210:    entropy_refresh_req = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:230:        entropy_refresh_req = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:231:        reseed_count_increment = entropy_req_fell;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/pre_dv/kmac_reduced_tb/rtl/kmac_reduced_tb.sv:233:          entropy_refresh_req = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/entropy_src.core:25:      - lowrisc:ip:entropy_src_ack_sm_pkg
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/entropy_src.core:33:      - rtl/entropy_src_ack_sm.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/data/entropy_src.hjson:55:               The idea is that Entropy Source requests CSRNG's AES to halt and waits for CSRNG to acknowledge before it starts its SHA3.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/data/entropy_src.hjson:56:               While SHA3 runs, Entropy Source keeps the request high.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/data/entropy_src.hjson:57:               CSRNG may not drop the acknowledge before Entropy Source drops the request.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/data/entropy_src.hjson:256:      desc: "The ENTROPY_SRC ack state machine uses a sparse state encoding."
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/data/entropy_src.hjson:1431:                A write to this register will insert entropy back into the entropy source module flow.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/data/entropy_src.hjson:1645:                Entropy bits might get dropped in these locations e.g. due to backpressure from the conditioner.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:26:  input  entropy_src_hw_if_req_t entropy_src_hw_if_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:30:  output entropy_src_rng_req_t entropy_src_rng_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:38:  output entropy_src_xht_req_t entropy_src_xht_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:2373:  // Post-health test entropy bits can be dropped from the pipeline in case of e.g. backpressure
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:2455:  // pack tested entropy into 32 bit packer
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:2634:  // pack entropy into 64 bit packer
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:2980:  assign es_hw_if_req = entropy_src_hw_if_i.es_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:2981:  assign entropy_src_hw_if_o.es_ack = es_hw_if_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:2986:  entropy_src_ack_sm u_entropy_src_ack_sm (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_core.sv:3437:      // much entropy from the noise source gets dropped due to backpressure.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_ack_sm.sv:8:module entropy_src_ack_sm (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_ack_sm.sv:21:  import entropy_src_ack_sm_pkg::*;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_ack_sm_pkg.sv:5:// State definitions for entropy_src_ack_sm, provided as a separate package for use in DV
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_ack_sm_pkg.sv:7:package entropy_src_ack_sm_pkg;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_main_sm_pkg.sv:5:// State definitions for entropy_src_main_sm, provided as a separate package for use in DV
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_ack_sm_pkg.core:6:name: "lowrisc:ip:entropy_src_ack_sm_pkg:0.1"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_ack_sm_pkg.core:11:      - entropy_src_ack_sm_pkg.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_pkg.sv:29:  } entropy_src_hw_if_req_t;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_pkg.sv:31:  parameter entropy_src_hw_if_req_t ENTROPY_SRC_HW_IF_REQ_DEFAULT = '{default: '0};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_pkg.sv:50:  } entropy_src_rng_req_t;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_pkg.sv:57:  parameter entropy_src_rng_req_t ENTROPY_SRC_RNG_REQ_DEFAULT = '{default: '0};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_pkg.sv:73:  } entropy_src_xht_req_t;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_pkg.sv:83:  parameter entropy_src_xht_req_t ENTROPY_SRC_XHT_REQ_DEFAULT = '{default: '0};
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:37:  input  entropy_src_hw_if_req_t entropy_src_hw_if_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:41:  output entropy_src_rng_req_t entropy_src_rng_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:49:  output entropy_src_xht_req_t entropy_src_xht_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:76:  entropy_src_rng_req_t core_rng;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:78:  entropy_src_xht_req_t core_xht;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:248:  `ASSERT_KNOWN(EsHwIfEsAckKnownO_A, entropy_src_hw_if_o.es_ack)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:250:      entropy_src_hw_if_o.es_ack)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:252:      entropy_src_hw_if_o.es_ack)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src.sv:313:    u_entropy_src_core.u_entropy_src_ack_sm.u_state_regs,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/tb/tb.sv:59:    .entropy_src_hw_if_o          ({csrng_if.ack,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/tb/tb.sv:62:    .entropy_src_hw_if_i          (csrng_if.req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/tb/tb.sv:67:    .entropy_src_xht_o            (xht_if.req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/tb/tb.sv:87:  bind prim_packer_fifo : dut.u_entropy_src_core.u_prim_packer_fifo_precon
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/tb/tb.sv:100:  bind prim_packer_fifo : dut.u_entropy_src_core.u_prim_packer_fifo_bypass
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/tb/tb.sv:136:        "precon_fifo_vif", dut.u_entropy_src_core.u_prim_packer_fifo_precon.u_fifo_exc_if);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/tb/tb.sv:138:        "bypass_fifo_vif", dut.u_entropy_src_core.u_prim_packer_fifo_bypass.u_fifo_exc_if);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_scoreboard.sv:2302:          // Push the repacked entropy into a release queue to make sure that repacked_entropy_tl
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_scoreboard.sv:2304:          repacked_entropy_release_q.push_back(repacked_entropy_tl);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_scoreboard.sv:2315:              repacked_entropy_release = repacked_entropy_release_q.pop_front();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_scoreboard.sv:2344:          repacked_entropy_sha = {repacked_entropy_tl,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_scoreboard.sv:2514:            if (xht_item.req.entropy_bit_valid || xht_item.req.window_wrap_pulse) break;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_scoreboard.sv:2605:      entropy_data_q.push_back(csrng_seed);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/seq_lib/entropy_src_err_vseq.sv:126:        logic [entropy_src_ack_sm_pkg::StateWidth-1:0] sm_state;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/seq_lib/entropy_src_err_vseq.sv:127:        string sm_state_path = cfg.entropy_src_path_vif.sm_err_path("ack_sm");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/seq_lib/entropy_src_err_vseq.sv:153:        // Check that the `entropy_src_ack_sm` FSM, which observes the errors of the faulted
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/seq_lib/entropy_src_err_vseq.sv:156:        `DV_CHECK_EQ(sm_state, entropy_src_ack_sm_pkg::Error)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/seq_lib/entropy_src_err_vseq.sv:254:    $assertoff(0, `CORE.u_entropy_src_ack_sm.u_state_regs_A);
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_env.sv:69:    // CSRNG drops its ack in the cycle after entropy_src has dropped its req.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_env_cfg.sv:39:  virtual entropy_src_fsm_cov_if fsm_tracking_vif;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/env/entropy_src_env_cfg.sv:75:  // The AST/RNG does not pay attention to the entropy_src `ready` backpressure signal on the RNG
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/cov/entropy_src_cov_if.sv:1152:  assign csrng_if_req = tb.dut.entropy_src_hw_if_i.es_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/cov/entropy_src_cov_if.sv:1153:  assign csrng_if_ack = tb.dut.entropy_src_hw_if_o.es_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/cov/entropy_src_cov_if.sv:1189:            tb.dut.u_entropy_src_core.u_enable_delay.cs_aes_halt_req_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_edn_req.core:6:name: "lowrisc:prim:edn_req:0.1"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_edn_req.core:15:      - rtl/prim_edn_req.sv
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:16:module prim_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:48:  output edn_pkg::edn_req_t   edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:56:  logic [edn_pkg::ENDPOINT_BUS_WIDTH-1:0] word_data;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:72:    .dst_req_o  ( edn_o.edn_req                   ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:73:    .dst_ack_i  ( edn_i.edn_ack                   ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:79:    logic [edn_pkg::ENDPOINT_BUS_WIDTH-1:0] word_data_q;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:116:    .InW(edn_pkg::ENDPOINT_BUS_WIDTH),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/rtl/prim_edn_req.sv:215:endmodule : prim_edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/data/csrng.hjson:66:    { name: "cs_entropy_req"
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/data/csrng_testplan.hjson:28:            Verify cs_entropy_req interrupt asserts when instantiate or reseed is called with flag0
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:127:  logic intr_state_cs_entropy_req_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:128:  logic intr_state_cs_entropy_req_wd;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:136:  logic intr_enable_cs_entropy_req_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:137:  logic intr_enable_cs_entropy_req_wd;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:144:  logic intr_test_cs_entropy_req_wd;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:277:  //   F[cs_entropy_req]: 1:1
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:283:  ) u_intr_state_cs_entropy_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:289:    .wd     (intr_state_cs_entropy_req_wd),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:292:    .de     (hw2reg.intr_state.cs_entropy_req.de),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:293:    .d      (hw2reg.intr_state.cs_entropy_req.d),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:297:    .q      (reg2hw.intr_state.cs_entropy_req.q),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:301:    .qs     (intr_state_cs_entropy_req_qs)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:387:  //   F[cs_entropy_req]: 1:1
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:393:  ) u_intr_enable_cs_entropy_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:399:    .wd     (intr_enable_cs_entropy_req_wd),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:407:    .q      (reg2hw.intr_enable.cs_entropy_req.q),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:411:    .qs     (intr_enable_cs_entropy_req_qs)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:489:  //   F[cs_entropy_req]: 1:1
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:492:  ) u_intr_test_cs_entropy_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:495:    .wd     (intr_test_cs_entropy_req_wd),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:499:    .q      (reg2hw.intr_test.cs_entropy_req.q),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:503:  assign reg2hw.intr_test.cs_entropy_req.qe = intr_test_qe;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:2239:  assign intr_state_cs_entropy_req_wd = reg_wdata[1];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:2248:  assign intr_enable_cs_entropy_req_wd = reg_wdata[1];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:2257:  assign intr_test_cs_entropy_req_wd = reg_wdata[1];
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:2364:        reg_rdata_next[1] = intr_state_cs_entropy_req_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_top.sv:2371:        reg_rdata_next[1] = intr_enable_cs_entropy_req_qs;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_main_sm.sv:20:  output logic                        cmd_entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_main_sm.sv:42:    cmd_entropy_req_o  = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_main_sm.sv:102:            cmd_entropy_req_o = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_main_sm.sv:118:            cmd_entropy_req_o = 1'b1;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_pkg.sv:29:    } cs_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_pkg.sv:44:    } cs_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_pkg.sv:62:    } cs_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_pkg.sv:141:    } cs_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_reg_pkg.sv:404:  parameter logic [0:0] CSRNG_INTR_TEST_CS_ENTROPY_REQ_RESVAL = 1'h 0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_block_encrypt.sv:128:    .entropy_req_o        (                            ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_block_encrypt.sv:129:    .entropy_ack_i        ( 1'b0                       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_ctr_drbg_cmd.sv:179:          cmdreq_entropy_fips,cmdreq_entropy,cmdreq_adata,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_ctr_drbg_cmd.sv:195:         (cmdreq_ccmd == INS) ? (cmdreq_entropy ^ cmdreq_adata) :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_ctr_drbg_cmd.sv:196:         (cmdreq_ccmd == RES) ? (cmdreq_entropy ^ cmdreq_adata) :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng.sv:34:  output entropy_src_pkg::entropy_src_hw_if_req_t entropy_src_hw_if_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng.sv:38:  input  entropy_src_pkg::cs_aes_halt_req_t cs_aes_halt_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng.sv:51:  output logic    intr_cs_entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng.sv:112:    .intr_cs_entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng.sv:142:  `ASSERT_KNOWN(EsReqKnownO_A, entropy_src_hw_if_o.es_req)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng.sv:160:  `ASSERT_KNOWN(IntrCsEntropyReqKnownO_A, intr_cs_entropy_req_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:28:  output entropy_src_pkg::entropy_src_hw_if_req_t entropy_src_hw_if_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:32:  input  entropy_src_pkg::cs_aes_halt_req_t       cs_aes_halt_i,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:47:  output logic                                    intr_cs_entropy_req_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:83:  logic                        event_cs_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:125:  logic                        cmd_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:451:  ) u_intr_hw_cs_entropy_req (
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:454:    .event_intr_i           (event_cs_entropy_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:455:    .reg2hw_intr_enable_q_i (reg2hw.intr_enable.cs_entropy_req.q),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:456:    .reg2hw_intr_test_q_i   (reg2hw.intr_test.cs_entropy_req.q),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:457:    .reg2hw_intr_test_qe_i  (reg2hw.intr_test.cs_entropy_req.qe),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:458:    .reg2hw_intr_state_q_i  (reg2hw.intr_state.cs_entropy_req.q),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:459:    .hw2reg_intr_state_de_o (hw2reg.intr_state.cs_entropy_req.de),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:460:    .hw2reg_intr_state_d_o  (hw2reg.intr_state.cs_entropy_req.d),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:461:    .intr_o                 (intr_cs_entropy_req_o)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1165:    .cmd_entropy_req_o      (cmd_entropy_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1182:  // interrupt for entropy request
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1183:  assign event_cs_entropy_req = entropy_src_hw_if_o.es_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1189:  assign cmd_entropy_avail = entropy_src_hw_if_i.es_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1314:  assign entropy_src_hw_if_o.es_req = cs_enable_fo[43] &&
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1315:         cmd_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1325:         cmd_entropy_req && cmd_entropy_avail ?
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/rtl/csrng_core.sv:1333:         cmd_entropy_req && cmd_entropy_avail ? entropy_src_hw_if_i.es_fips :
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:20:  wire   intr_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:64:    .entropy_src_hw_if_o        (entropy_src_if.req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:65:    .entropy_src_hw_if_i        ({entropy_src_if.ack, entropy_src_if.d_data[entropy_src_pkg::
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:79:    .intr_cs_entropy_req_o      (intr_entropy_req),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:94:  assign interrupts[EntropyReq] = intr_entropy_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:164:  `DV_ASSERT_CTRL("EntropySrcIf_ReqHighUntilAck_A_CTRL", entropy_src_if.ReqHighUntilAck_A)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:165:  `DV_ASSERT_CTRL("EntropySrcIf_AckAssertedOnlyWhenReqAsserted_A_CTRL",
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/tb.sv:166:                  entropy_src_if.AckAssertedOnlyWhenReqAsserted_A)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/csrng_env_pkg.sv:45:    EntropyReq = 1,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_cmds_vseq.sv:91:    `DV_ASSERT_CTRL_REQ("EntropySrcIf_ReqHighUntilAck_A_CTRL", enable)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_cmds_vseq.sv:93:    // While CSRNG is disabled, entropy_src may ack a previous req that is no longer high.
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_cmds_vseq.sv:94:    `DV_ASSERT_CTRL_REQ("EntropySrcIf_AckAssertedOnlyWhenReqAsserted_A_CTRL", enable)
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_err_vseq.sv:58:    $assertoff(0, "tb.entropy_src_if.ReqHighUntilAck_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_err_vseq.sv:59:    $assertoff(0, "tb.entropy_src_if.AckAssertedOnlyWhenReqAsserted_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_err_vseq.sv:361:    $asserton(0, "tb.entropy_src_if.ReqHighUntilAck_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_err_vseq.sv:362:    $asserton(0, "tb.entropy_src_if.AckAssertedOnlyWhenReqAsserted_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:5:// Test cs_cmd_req_done, cs_entropy_req, cs_hw_inst_exc and cs_fatal_err interrupts
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:61:  task test_cs_entropy_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:81:    csr_rd_check(.ptr(ral.intr_state.cs_entropy_req), .compare_value(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:82:    check_interrupts(.interrupts((1 << EntropyReq)), .check_set(1'b1));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:85:    csr_rd_check(.ptr(ral.intr_state.cs_entropy_req), .compare_value(1'b0));
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:94:  endtask // test_cs_entropy_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:364:    $assertoff(0, "tb.entropy_src_if.ReqHighUntilAck_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:365:    $assertoff(0, "tb.entropy_src_if.AckAssertedOnlyWhenReqAsserted_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:376:    // Test cs_entropy_req interrupt
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:377:    test_cs_entropy_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:414:    $asserton(0, "tb.entropy_src_if.ReqHighUntilAck_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/env/seq_lib/csrng_intr_vseq.sv:415:    $asserton(0, "tb.entropy_src_if.AckAssertedOnlyWhenReqAsserted_A");
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:59:  output edn_pkg::edn_req_t edn_rnd_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:62:  output edn_pkg::edn_req_t edn_urnd_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1043:  prim_edn_req #(
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/rtl/otbn.sv:1063:  prim_edn_req #(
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
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:133:  edn_req_t rnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:136:  assign rnd_req.edn_req = edn_rnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:145:    .edn_req_i  ( rnd_req  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:149:    .edn_ack_o  ( edn_rnd_ack  )
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:154:  edn_req_t urnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:157:  assign urnd_req.edn_req = edn_urnd_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:166:    .edn_req_i  ( urnd_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/verilator/otbn_top_sim.sv:169:    .edn_ack_o  ( edn_urnd_ack  ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/otbn_env_cfg.sv:133:  function logic poll_rnd_edn_req();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_base_vseq.sv:576:      if (cfg.poll_rnd_edn_req()) cfg.gen_rnd_edn_rsp();
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_urnd_err_vseq.sv:13:    // Inject error on signal after `prim_edn_req`, which may at some point implement its own
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/uvm/env/seq_lib/otbn_rnd_sec_cm_vseq.sv:29:      if(cfg.poll_rnd_edn_req() && ~cfg.rnd_vif.edn_rnd_ack_i) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:268:      if (edn_rnd_i.edn_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/dv/model/otbn_core_model.sv:272:      if (edn_urnd_i.edn_ack) begin
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/otbn.core:56:      - lowrisc:prim:edn_req
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:26:  output edn_pkg::edn_req_t edn_o,
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:41:  localparam int unsigned EntropyWidth = edn_pkg::ENDPOINT_BUS_WIDTH;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:48:  logic                    edn_req;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:49:  logic                    edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:98:    .src_req_i  ( edn_req       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:99:    .src_ack_o  ( edn_ack       ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:100:    .dst_req_o  ( edn_o.edn_req ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:101:    .dst_ack_i  ( edn_i.edn_ack ),
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:111:  logic                      unused_edn_ack;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:113:  assign edn_req = 1'b0;
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/rtl/ascon.sv:114:  assign unused_edn_ack = edn_ack;
