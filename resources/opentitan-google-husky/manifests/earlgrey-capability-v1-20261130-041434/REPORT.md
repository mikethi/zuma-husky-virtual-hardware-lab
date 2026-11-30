# Earlgrey Existing Capabilities Audit V1

- Date: 2026-11-30T04:17:33-05:00
- Source: /home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey
- Source revision: c5270ec13ac64a93f57e819f5212cd1ce776f40f
- Branch: main

## Inventory totals
Total files: 11092
Total bytes: 192552240
Total categories: 10
Total extensions: 100

CATEGORY COUNTS
build_and_tooling: 209
constraints_and_physical: 31
design_verification: 1246
firmware: 556
formal: 106
generated_rtl: 655
hardware_configuration: 533
hardware_documentation: 530
other: 4137
rtl: 3089

TOP LEVEL DIRECTORIES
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

## Hardware IP directories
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

## Top-level presence
PRESENT  hw/top_earlgrey/data/top_earlgrey.hjson
PRESENT  hw/top_earlgrey/data/xbar_main.hjson
PRESENT  hw/top_earlgrey/data/xbar_peri.hjson
PRESENT  hw/top_earlgrey/rtl
PRESENT  hw/top_earlgrey/dv
MISSING  hw/ip/top_earlgrey

## Software presence
MISSING  sw/device/boot_rom
PRESENT  sw/device/silicon_creator
PRESENT  sw/device/silicon_creator/rom
PRESENT  sw/device/silicon_creator/rom_ext
PRESENT  sw/device/lib
PRESENT  sw/device/tests
PRESENT  sw/host
PRESENT  sw/device/silicon_creator/README.md

## Verification infrastructure
PRESENT  hw/top_earlgrey/dv/chip_sim_cfg.hjson
PRESENT  hw/top_earlgrey/dv/tb
PRESENT  hw/top_earlgrey/dv/env
PRESENT  hw/top_earlgrey/dv/tests
MISSING  hw/top_earlgrey/fpv
PRESENT  hw/top_earlgrey/lint
PRESENT  hw/top_earlgrey/rtl/autogen
PRESENT  hw/top_earlgrey/rtl

## Specification inventory
See hardware-specification-files.txt

## Build and simulation entry points
=== Build and simulation entry points ===
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/MODULE.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/check_tool_requirements.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/ci/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/ci/scripts/lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/bitstream/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/bitstream/cw340/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/bitstream/hyperdebug/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/bitstream/universal/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/bitstream/vivado/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/dv/dpi/dpi_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/dv/verilator/memutil_dpi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/dv/verilator/memutil_dpi_scrambled.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/dv/verilator/memutil_verilator.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/adc_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/adc_ctrl/adc_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/aes/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/aes/aes.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/aes/aes_wrap.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/aon_timer/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/aon_timer/aon_timer.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/ascon/ascon.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/csrng/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/csrng/csrng.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/csrng/csrng_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/edn.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/edn/edn_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/entropy_src/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/entropy_src/entropy_src.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/entropy_src/entropy_src_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/gpio/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/gpio/gpio.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/hmac/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/hmac/hmac.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/i2c/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/i2c/i2c.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/i2c/i2c_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/keymgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/keymgr/keymgr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/keymgr/keymgr_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/kmac/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/kmac/kmac.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/kmac/kmac_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/kmac/kmac_reduced.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/kmac/sha3.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/lc_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/lc_ctrl/lc_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/lc_ctrl/lc_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/lc_ctrl/lc_ctrl_state_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/otbn/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/otbn/otbn.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/otbn/otbn_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/otp_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/otp_ctrl/otp_ctrl_prim_reg_top.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pattgen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pattgen/pattgen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pinmux/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pinmux/pinmux.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pinmux/pinmux_component.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pinmux/pinmux_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_alert.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_arbiter.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_assert.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_blanker.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_cdc_rand_delay.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_cipher.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_cipher_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_clock_div.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_clock_gp_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_clock_inv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_clock_meas.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_count.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_crc32.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_diff_decode.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_dom_and_2share.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_double_lfsr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_edge_detector.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_edn_req.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_esc.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_fifo.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_flash.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_flop_2sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_gf_mult.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_lc_and_hardened.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_lc_combine.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_lc_dec.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_lc_or_hardened.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_lc_sender.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_lc_sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_lfsr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_macros.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_max_tree.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_msb_extend.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_mubi.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_multibit_sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_onehot.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_onehot_check.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_otp.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_otp_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_pad_wrapper_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_1p_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_1p_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_1p_scr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_1r1w.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_1r1w_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_1r1w_async_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_2p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_2p_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_2p_async_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_ram_2p_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_reg_we_check.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_rom.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_rom_adv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_rom_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_rst_sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_sec_anchor.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_secded.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_sha2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_sha2_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_sparse_fsm.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_subreg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_sum_tree.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_trivium.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_usb_diff_rx.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_util.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_util_get_scramble_params.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_util_memload.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_xnor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/prim_xoshiro256pp.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim/primgen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_div.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_inv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flash.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flop_2sync.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_otp.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_ram_1r1w.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_ram_2p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_rom.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_usb_diff_rx.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_xnor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_generic/prim_generic_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_default_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx/prim_xilinx_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_and2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_buf.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_div.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_gating.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_inv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_clock_mux2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_flop.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_flop_en.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_pad_attr.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_pad_wrapper.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_ram_1p.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/prim_xilinx_ultrascale/prim_xilinx_ultrascale_xor2.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pwm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/pwm/pwm.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rom_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rom_ctrl/rom_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rom_ctrl/rom_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_core_ibex/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_core_ibex/rv_core_ibex.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_core_ibex/rv_core_ibex_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_dm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_dm/jtag_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_dm/rv_dm.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_timer/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/rv_timer/rv_timer.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/spi_device/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/spi_device/spi_device.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/spi_device/spi_device_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/spi_host/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/spi_host/spi_host.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/sram_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/sram_ctrl/sram_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/sram_ctrl/sram_ctrl_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/sysrst_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/sysrst_ctrl/sysrst_ctrl.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/adapter_host.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/adapter_reg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/adapter_sram.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/common.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/headers.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/socket_1n.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/socket_m1.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/sram2tlul.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/tlul.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/tlul_lc_gate.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/tlul/trans_intg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/trial1/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/uart/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/uart/uart.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/usbdev/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/usbdev/usb_fs_nb_pe.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/usbdev/usbdev.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip/usbdev/usbdev_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/alert_handler/alert_handler_component.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/clkmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/flash_ctrl/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/flash_ctrl/flash_ctrl_prim_reg_top.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/pwrmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/pwrmgr/pwrmgr_components.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/rstmgr/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/ip_templates/rstmgr/rstmgr_cnsty_chk.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/lint/common.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/lint/comportable.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_asic.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_cw310.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_cw310_hyperdebug.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_cw340.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/chip_earlgrey_verilator.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/dv/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/dv/chip_sim_cfg.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/dv/partner_chip_sim_cfg_sample.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/dv/top_earlgrey_sim_cfgs.hjson
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/earlgrey_xilinx_prim_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/ip/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/jtag_id_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/padring.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/physical_pads.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/scan_role_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/sw/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/top_earlgrey.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/top_earlgrey_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_earlgrey/top_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_englishbreakfast/chip_englishbreakfast_cw305.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_englishbreakfast/chip_englishbreakfast_verilator.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_englishbreakfast/clkgen_xil7series.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/top_englishbreakfast/top_englishbreakfast.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_core.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_icache.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_multdiv.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_pkg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_top.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_top_tracing.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/lowrisc_ibex/ibex_tracer.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/hw/vendor/pulp_riscv_dbg.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/quality/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/release/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/release/devbundle/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/rules/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/rules/coverage/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/rules/opentitan/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/rules/scripts/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/rules/tests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/signing/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/signing/examples/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/signing/examples/signatures/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/signing/softhsm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/signing/tokens/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/device/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/device/examples/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/device/sca/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/device/silicon_creator/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/device/silicon_owner/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/device/tests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/device/tock/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/cryptotest/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/hsmtool/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/opentitanlib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/opentitansession/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/opentitantool/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/ot_certs/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/penetrationtests/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/sphincsplus/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/host/tpm2_test_server/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/otbn/code-snippets/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/otbn/crypto/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/vendor/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/vendor/cryptoc/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/sw/vendor/eembc_coremark/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/coremark/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/coremark/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/coremark/top_earlgrey/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/embedpqc/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/embedpqc/ports/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/foreign_cc/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/foreign_cc/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/freertos/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/freertos/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/github/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/hsm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/hsm/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/hwtrust/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/hyperdebug/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/llvm_compiler_rt/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/llvm_compiler_rt/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/lowrisc/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/lychee/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/nist_cavp_testvectors/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/open-dice/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/open-dice/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/openocd/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/openocd/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/python/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/qemu/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/riscv-compliance/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/riscv-compliance/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/rust/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/rust/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/shellcheck/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/skylib/BUILD.bazel
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/sphincsplus/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/sphincsplus/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/system_libs/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/tock/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/toolchains_llvm/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/wycheproof/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/xkcp/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/third_party/xkcp/patches/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/toolchain/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/topgen-reg-only.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/topgen.core
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/coverage/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/coverage/asm/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/coverage/collect_cc_coverage/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/coverage/viewer/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/design/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/design/data/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/design/lib/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/design/mubi/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/device_sw_utils/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/dvsim/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/dvsim/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/dvsim/dvsim.py
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/fpga/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/ipgen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/openocd/board/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/openocd/target/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/py/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/py/packages/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/py/scripts/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/reggen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/reggen/Makefile
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/serialize/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/sh/scripts/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/tlgen/BUILD
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/topgen.py
/home/builder/zuma-husky-virtual-hardware-lab/resources/opentitan-google-husky/imports/opentitan-earlgrey/util/topgen/BUILD

## Interpretation limitations
- File presence does not prove that a component is functional.
- Generated RTL presence does not prove successful elaboration.
- Testbench presence does not prove tests passed.
- Firmware presence does not prove it was built or executed.
- This audit does not establish compatibility with Zuma or Husky.
- No imported source files were modified.
- No builds, simulations, commits, pushes, flashes or reboots were performed.
