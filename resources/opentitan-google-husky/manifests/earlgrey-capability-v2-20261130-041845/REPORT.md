# Earlgrey Existing Capabilities Audit V2

- Generated: 2026-11-30T04:19:25-05:00
- Canonical source: /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey
- Git revision: 6f750628a46e35e52c9bbe0d275e4073fbde7d10
- Branch: earlgrey_1.0.0
- Description: Earlgrey-A2-Provisioning-RC20-14-g6f750628a

## Inventory totals
Total files: 11092
Total bytes: 192552240
Unique extensions: 100

CATEGORY COUNTS
build_tooling: 209
design_verification: 3069
documentation: 535
firmware_software: 923
formal_verification: 196
generated_rtl: 645
hardware_configuration: 538
hardware_rtl: 1157
other: 3791
physical_design: 29

TOP-LEVEL DIRECTORIES
.bazelignore: 1
.bazelrc: 1
.bazelversion: 1
.clang-format: 1
.dockerignore: 1
.flake8: 1
.gitattributes: 1
.github: 21
.gitignore: 1
.rustfmt.toml: 1
.style.yapf: 1
.svlint.toml: 1
.svls.toml: 1
BLOCKFILE: 1
BUILD.bazel: 1
CLA: 1
COMMITTERS: 1
CONTRIBUTING.md: 1
LICENSE: 1
MODULE.bazel: 1
MODULE.bazel.lock: 1
NOTICE: 1
README.md: 1
SUMMARY.md: 1
apt-requirements.txt: 1
bazelisk.sh: 1
book.toml: 1
check_tool_requirements.core: 1
ci: 53
doc: 137
flake.lock: 1
flake.nix: 1
hw: 6264
mypy.ini: 1
pyproject.toml: 1
python-requirements.txt: 1
quality: 6
release: 4
rules: 75
signing: 47
site: 22
sw: 3789
third_party: 151
tool_data.json: 1
tool_requirements.py: 1
toolchain: 2
topgen-reg-only.core: 1
topgen.core: 1
util: 483
uv.lock: 1
yum-requirements.txt: 1

## Earlgrey IP directories
=== hw/ip ===
adc_ctrl
aes
aon_timer
ascon
csrng
edn
entropy_src
gpio
hmac
i2c
keymgr
kmac
lc_ctrl
otbn
otp_ctrl
pattgen
pinmux
prim
prim_generic
prim_xilinx
prim_xilinx_ultrascale
pwm
rom_ctrl
rv_core_ibex
rv_dm
rv_timer
spi_device
spi_host
sram_ctrl
sysrst_ctrl
tlul
trial1
uart
usbdev
=== hw/ip_autogen ===
NOT PRESENT

## Top-level hardware
PRESENT    hw/top_earlgrey
PRESENT    hw/top_earlgrey/data
PRESENT    hw/top_earlgrey/rtl
PRESENT    hw/top_earlgrey/rtl/autogen
PRESENT    hw/top_earlgrey/dv
MISSING    hw/top_earlgrey/fpv
PRESENT    hw/top_earlgrey/data/top_earlgrey.hjson
PRESENT    hw/top_earlgrey/data/xbar_main.hjson
PRESENT    hw/top_earlgrey/data/xbar_peri.hjson

## Software
MISSING    sw/device/boot_rom
PRESENT    sw/device/silicon_creator
PRESENT    sw/device/silicon_creator/rom
PRESENT    sw/device/silicon_creator/rom_ext
PRESENT    sw/device/lib
PRESENT    sw/device/tests
PRESENT    sw/host
PRESENT    sw/device/silicon_creator/README.md

## Verification infrastructure
PRESENT    hw/top_earlgrey/dv
PRESENT    hw/top_earlgrey/dv/tb
PRESENT    hw/top_earlgrey/dv/env
PRESENT    hw/top_earlgrey/dv/tests
MISSING    hw/top_earlgrey/fpv
PRESENT    hw/top_earlgrey/lint
PRESENT    hw/ip/prim/dv
PRESENT    hw/ip/prim/fpv

## Imported copy comparison
Imported copy exists: /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey
Canonical revision: 6f750628a46e35e52c9bbe0d275e4073fbde7d10
Imported copy Git HEAD: c5270ec13ac64a93f57e819f5212cd1ce776f40f
Imported Git root: /home/builder/zuma-husky-virtual-hardware-lab
Canonical files: 11092
Imported files: 11092
Canonical only: 0
Imported only: 0
Different content: 0


## Build and simulation entry points
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/.bazelversion
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/MODULE.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/check_tool_requirements.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/ci/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/ci/scripts/lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/bitstream/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/bitstream/cw340/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/bitstream/hyperdebug/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/bitstream/universal/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/bitstream/vivado/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/dmidpi/dmidpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/dmidpi/dmidpi_sv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/dpi_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/gpiodpi/gpiodpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/gpiodpi/gpiodpi_sv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/jtagdpi/jtagdpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/jtagdpi/jtagdpi_sv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/spidpi/spidpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/spidpi/spidpi_sv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/uartdpi/uartdpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/uartdpi/uartdpi_sv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/usbdpi/usbdpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/dpi/usbdpi/usbdpi_sv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/alert_esc_agent/alert_esc_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/bus_params_pkg/bus_params_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/cip_lib/cip_lib.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/common_ifs/common_ifs.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/common_ifs/entropy_subsys_fifo_exception_if.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/common_ifs/pins_ifs.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/common_ifs/rst_shadowed_if.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/csr_utils/csr_utils.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/csrng_agent/csrng_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/dv_base_reg/dv_base_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/dv_lib/dv_lib.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/dv_utils/dv_fcov_macros.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/dv_utils/dv_macros.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/dv_utils/dv_test_status.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/dv_utils/dv_utils.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/entropy_src_xht_agent/entropy_src_xht_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/flash_phy_prim_agent/flash_phy_prim_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/i2c_agent/i2c_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/jtag_agent/jtag_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/jtag_dmi_agent/jtag_dmi_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/jtag_riscv_agent/jtag_riscv_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/key_sideload_agent/key_sideload_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/kmac_app_agent/kmac_app_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/mem_bkdr_scb/mem_bkdr_scb.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/mem_bkdr_util/mem_bkdr_util.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/mem_model/mem_model.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/ottf_spi_console/ottf_spi_console.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/pattgen_agent/pattgen_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/push_pull_agent/push_pull_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/pwm_monitor/pwm_monitor.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/rng_agent/rng_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/scoreboard/scoreboard.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/sec_cm/sec_cm.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/sim_sram/sim_sram.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/spi_agent/spi_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/str_utils/str_utils.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/sw_logger_if/sw_logger_if.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/sw_test_status/sw_test_status.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/test_vectors/test_vectors.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/tl_agent/tl_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/uart_agent/uart_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/usb20_agent/usb20_agent.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/sv/usb20_agent/usb20_usbdpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/tools/dvsim/common_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/tools/ralgen/ralgen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/verilator/memutil_dpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/verilator/memutil_dpi_scrambled.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/verilator/memutil_verilator.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/dv/verilator/simutil_verilator/simutil_verilator.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/formal/tools/csr_assert_gen/csr_assert_gen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/formal/tools/csr_assert_gen/csr_assert_gen_dummy.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/formal/tools/csr_assert_gen/csr_assert_gen_script.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/adc_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/adc_ctrl/adc_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/adc_ctrl/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/adc_ctrl/dv/adc_ctrl_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/adc_ctrl/dv/adc_ctrl_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/aes.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/aes_wrap.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/aes_base_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/aes_masked_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/aes_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/dv/aes_unmasked_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/model/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/model/aes_model.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aes/model/aes_modes.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aon_timer/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aon_timer/aon_timer.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aon_timer/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aon_timer/dv/aon_timer_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/aon_timer/dv/aon_timer_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/ascon/ascon.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/csrng.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/csrng_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/csrng_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/csrng/dv/csrng_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/dv/edn_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/edn.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/edn/edn_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/entropy_src_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/dv/entropy_src_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/entropy_src.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/entropy_src_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_ack_sm_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/entropy_src/rtl/entropy_src_main_sm_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/gpio/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/gpio/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/gpio/dv/gpio_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/gpio/dv/gpio_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/gpio/gpio.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/hmac/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/hmac/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/hmac/dv/hmac_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/hmac/dv/hmac_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/hmac/hmac.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/i2c/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/i2c/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/i2c/dv/i2c_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/i2c/dv/i2c_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/i2c/i2c.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/i2c/i2c_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/keymgr_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/dv/keymgr_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/keymgr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/keymgr/keymgr_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/kmac_base_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/kmac_masked_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/kmac_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/dv/kmac_unmasked_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/fpv/keccak_2share_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/fpv/keccak_round_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/fpv/sha3_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/fpv/sha3pad_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/kmac.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/kmac_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/kmac_reduced.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/kmac/sha3.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/dv/lc_ctrl_base_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/dv/lc_ctrl_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/dv/lc_ctrl_volatile_unlock_disabled_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/dv/lc_ctrl_volatile_unlock_enabled_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/lc_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/lc_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/lc_ctrl/lc_ctrl_state_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/otbn.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/otbn_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/util/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otbn/util/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/otp_ctrl_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/dv/otp_ctrl_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl_prim_reg_top.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pattgen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pattgen/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pattgen/dv/pattgen_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pattgen/dv/pattgen_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pattgen/pattgen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pinmux/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pinmux/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pinmux/fpv/pinmux_common_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pinmux/fpv/pinmux_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pinmux/pinmux.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pinmux/pinmux_component.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pinmux/pinmux_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_alert_rxtx_async_fatal_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_alert_rxtx_async_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_alert_rxtx_fatal_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_alert_rxtx_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_arbiter_fixed_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_arbiter_ppc_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_arbiter_tree_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_count_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_esc_rxtx_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_fifo_async_sram_adapter_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_fifo_sync_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_keccak_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_lfsr_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_packer_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_22_16_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_28_22_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_39_32_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_64_57_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_72_64_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_hamming_22_16_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_hamming_39_32_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_hamming_72_64_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_hamming_76_68_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_22_16_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_28_22_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_39_32_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_64_57_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_72_64_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_hamming_22_16_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_hamming_39_32_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_hamming_72_64_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/fpv/prim_secded_inv_hamming_76_68_fpv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_alert.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_arbiter.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_assert.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_blanker.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_cdc_rand_delay.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_cipher.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_cipher_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_clock_div.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_clock_gp_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_clock_inv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_clock_meas.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_count.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_crc32.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_diff_decode.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_dom_and_2share.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_double_lfsr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_edge_detector.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_edn_req.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_esc.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_fifo.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_flash.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_flop_2sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_gf_mult.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_lc_and_hardened.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_lc_combine.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_lc_dec.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_lc_or_hardened.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_lc_sender.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_lc_sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_lfsr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_macros.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_max_tree.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_msb_extend.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_mubi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_multibit_sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_onehot.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_onehot_check.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_otp.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_otp_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_pad_wrapper_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_1p_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_1p_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_1p_scr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_1r1w.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_1r1w_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_1r1w_async_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_2p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_2p_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_2p_async_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_ram_2p_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_reg_we_check.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_rom.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_rom_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_rom_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_rst_sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_sec_anchor.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_secded.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_sha2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_sha2_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_sparse_fsm.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_subreg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_sum_tree.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_trivium.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_usb_diff_rx.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_util.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_util_get_scramble_params.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_util_memload.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_xnor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/prim_xoshiro256pp.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim/primgen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_div.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_inv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flash.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flop_2sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_otp.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_ram_1r1w.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_ram_2p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_rom.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_usb_diff_rx.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_xnor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_default_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_div.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_inv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pwm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pwm/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pwm/dv/pwm_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pwm/dv/pwm_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/pwm/pwm.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/dv/rom_ctrl_32kB_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/dv/rom_ctrl_64kB_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/dv/rom_ctrl_base_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/dv/rom_ctrl_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/rom_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/rom_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/util/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rom_ctrl/util/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rv_core_ibex.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_core_ibex/rv_core_ibex_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_dm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_dm/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_dm/dv/rv_dm_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_dm/dv/rv_dm_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_dm/jtag_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_dm/rv_dm.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_timer/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_timer/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_timer/dv/rv_timer_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_timer/dv/rv_timer_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/rv_timer/rv_timer.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/dv/base_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/dv/spi_device_1r1w_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/dv/spi_device_2p_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/dv/spi_device_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spi_tpm_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spi_tpm_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_jedec.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_jedec_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_passthrough.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_passthrough_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_readcmd.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_readcmd_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_status.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_status_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_upload.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/pre_dv/spid_upload_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/spi_device.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_device/spi_device_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_host/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_host/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_host/dv/spi_host_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_host/dv/spi_host_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/spi_host/spi_host.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/dv/sram_ctrl_base_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/dv/sram_ctrl_main_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/dv/sram_ctrl_ret_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/dv/sram_ctrl_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/sram_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sram_ctrl/sram_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sysrst_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sysrst_ctrl/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sysrst_ctrl/dv/sysrst_ctrl_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sysrst_ctrl/dv/sysrst_ctrl_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/sysrst_ctrl/sysrst_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/adapter_host.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/adapter_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/adapter_sram.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/common.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/generic_dv/xbar_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/headers.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/socket_1n.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/socket_m1.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/sram2tlul.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/tlul.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/tlul_lc_gate.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/tlul/trans_intg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/trial1/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/trial1/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/trial1/dv/trial1_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/trial1/dv/trial1_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/uart/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/uart/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/uart/dv/uart_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/uart/dv/uart_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/uart/uart.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/usbdev/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/usbdev/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/usbdev/dv/usbdev_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/usbdev/dv/usbdev_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/usbdev/usb_fs_nb_pe.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/usbdev/usbdev.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip/usbdev/usbdev_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/alert_handler/alert_handler_component.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/clkmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/clkmgr/dv/clkmgr_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/clkmgr/dv/clkmgr_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/dv/flash_ctrl_base_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/dv/flash_ctrl_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/dv/flash_ctrl_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/flash_ctrl/flash_ctrl_prim_reg_top.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/pwrmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/pwrmgr/dv/pwrmgr_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/pwrmgr/dv/pwrmgr_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/pwrmgr/pwrmgr_components.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/rstmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/rstmgr/dv/rstmgr_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/rstmgr/dv/rstmgr_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/ip_templates/rstmgr/rstmgr_cnsty_chk.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/lint/common.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/lint/comportable.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_asic.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_cw310.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_cw310_hyperdebug.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_cw340.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_verilator.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/env/chip_env.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/partner_chip_sim_cfg_sample.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/sva/top_earlgrey_sva.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/tests/chip_test.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/top_earlgrey_sim_cfgs.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/verilator/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/verilator/chip_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/dv/verilator/verilator_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/earlgrey_xilinx_prim_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/ast.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/ast/ast_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/pinmux/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/pinmux/pinmux_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/sensor_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/sensor_ctrl/sensor_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/sensor_ctrl/sensor_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/sensor_ctrl/sensor_ctrl_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/xbar/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/xbar_main/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/xbar_main/xbar_main.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/xbar_peri/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip/xbar_peri/xbar_peri.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/alert_handler.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/alert_handler_component.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/alert_handler/alert_handler_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/clkmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/clkmgr/clkmgr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/clkmgr/clkmgr_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/clkmgr/clkmgr_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/flash_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/flash_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/flash_ctrl_prim_reg_top.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/flash_ctrl/flash_ctrl_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/pwrmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/pwrmgr/pwrmgr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/pwrmgr/pwrmgr_components.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/pwrmgr/pwrmgr_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/pwrmgr/pwrmgr_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/rstmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/rstmgr/rstmgr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/rstmgr/rstmgr_cnsty_chk.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/rstmgr/rstmgr_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/rstmgr/rstmgr_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/rv_plic/rv_plic.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/ip_autogen/rv_plic/rv_plic_component.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/jtag_id_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/padring.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/physical_pads.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/scan_role_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/sw/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/sw/autogen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/sw/util/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/top_earlgrey.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/top_earlgrey_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_earlgrey/top_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_englishbreakfast/chip_englishbreakfast_cw305.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_englishbreakfast/chip_englishbreakfast_verilator.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_englishbreakfast/clkgen_xil7series.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/top_englishbreakfast/top_englishbreakfast.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/doc/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_core.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_icache.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_multdiv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_top.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_top_tracing.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_tracer.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/util/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/lowrisc_ibex/util/ibex_util_sv2v.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/pulp_riscv_dbg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/pulp_riscv_dbg/debug_rom/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/hw/vendor/pulp_riscv_dbg/tb/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/quality/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/release/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/release/devbundle/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/rules/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/rules/coverage/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/rules/opentitan/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/rules/scripts/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/rules/tests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/signing/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/signing/examples/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/signing/examples/signatures/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/signing/softhsm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/signing/tokens/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/examples/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/examples/hello_usbdev/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/examples/hello_world/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/examples/sram_program/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/examples/teacup_demos/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/arch/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/base/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/coverage/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/crt/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/crypto/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/dif/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/peripherals/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/runtime/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/testing/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/lib/ujson/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/sca/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/sca/lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/sca/otbn_vertical/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_creator/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_creator/lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_creator/manuf/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_creator/rom/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_creator/rom_ext/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_creator/testing/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_owner/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/silicon_owner/bare_metal/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/autogen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/closed_source/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/crypto/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/embedpqc/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/penetrationtests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/pmod/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/qemu/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/sim_dv/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tests/sival/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/device/tock/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/cryptotest/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/cryptotest/ujson_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/hsmtool/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/hsmtool/acorn/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/hsmtool/scripts/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/hsmtool/tests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/opentitanlib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/opentitanlib/bindgen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/opentitanlib/opentitantool_derive/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/opentitanlib/util/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/opentitansession/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/opentitantool/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/ot_certs/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/penetrationtests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/penetrationtests/ujson_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/cert_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/cp/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/cp_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/ft/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/ft_ext_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/ft_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/perso_tlv_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/ujson_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/provisioning/util_lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/sphincsplus/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/attestation/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/crypto/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/ownership/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/penetrationtests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/qemu/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/rescue/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/rom/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tests/xmodem/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/host/tpm2_test_server/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/otbn/code-snippets/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/otbn/crypto/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/otbn/crypto/tests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/vendor/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/vendor/cryptoc/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/sw/vendor/eembc_coremark/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/coremark/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/coremark/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/coremark/top_earlgrey/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/embedpqc/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/embedpqc/ports/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/foreign_cc/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/foreign_cc/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/freertos/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/freertos/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/github/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/hsm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/hsm/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/hwtrust/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/hyperdebug/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/llvm_compiler_rt/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/llvm_compiler_rt/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/lowrisc/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/lychee/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/nist_cavp_testvectors/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/open-dice/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/open-dice/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/openocd/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/openocd/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/python/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/qemu/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/riscv-compliance/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/riscv-compliance/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/rust/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/rust/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/shellcheck/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/skylib/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/sphincsplus/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/sphincsplus/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/system_libs/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/tock/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/toolchains_llvm/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/wycheproof/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/xkcp/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/third_party/xkcp/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/toolchain/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/topgen-reg-only.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/topgen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/coverage/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/coverage/asm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/coverage/collect_cc_coverage/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/coverage/viewer/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/design/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/design/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/design/lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/design/mubi/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/device_sw_utils/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/dvsim/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/dvsim/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/dvsim/dvsim.py
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/fpga/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/ipgen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/openocd/board/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/openocd/target/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/py/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/py/packages/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/py/packages/impl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/py/packages/lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/py/scripts/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/reggen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/reggen/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/serialize/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/sh/scripts/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/tlgen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/topgen.py
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-earlgrey/util/topgen/BUILD

## Interpretation limitations
- Inventory and text matches do not prove successful elaboration.
- Generated RTL presence does not prove that it is current or buildable.
- Testbench presence does not prove tests passed.
- Firmware presence does not prove it was built or executed.
- Earlgrey is not assumed to model Tensor G3 or Zuma.
- No imported source files were modified.
- No build, simulation, commit, push, flash or reboot was performed.
