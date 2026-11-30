#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
SRC="$ROOT/resources/opentitan-earlgrey"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$ROOT/cli/log/edn-integration-v3-$STAMP.log"

mkdir -p "$ROOT/cli/log"
cd "$ROOT"

printf 'EARLGREY EDN INTEGRATION TRACE V3\n'
printf 'Started: %s\n' "$(date --iso-8601=seconds)"
printf 'Source: %s\n' "$SRC"
printf 'READ-ONLY: no source changes, builds, commits, pushes, flashes or reboots.\n'

if [[ ! -d "$SRC/hw/ip/edn" ]]; then
    echo "ERROR: EDN source directory not found."
    exit 1
fi

TOP="$SRC/hw/top_earlgrey/rtl/autogen/top_earlgrey.sv"
EDN="$SRC/hw/ip/edn/rtl/edn.sv"
CORE="$SRC/hw/ip/edn/rtl/edn_core.sv"

{
    printf '\n===== EDN RTL MODULE DECLARATIONS =====\n'
    grep -RInE '^[[:space:]]*module[[:space:]]+' \
        "$SRC/hw/ip/edn/rtl" --include='*.sv' 2>/dev/null || true

    printf '\n===== EDN WRAPPER INTERFACE =====\n'
    if [[ -f "$EDN" ]]; then
        nl -ba "$EDN" | sed -n '1,240p'
    else
        echo "edn.sv not found at expected path."
    fi

    printf '\n===== EDN CORE INTERFACE =====\n'
    if [[ -f "$CORE" ]]; then
        nl -ba "$CORE" | sed -n '1,210p'
    else
        echo "edn_core.sv not found at expected path."
    fi

    printf '\n===== EDN CORE SIGNAL AND SUBMODULE CONNECTIONS =====\n'
    grep -n -C 4 -E \
        'csrng_cmd_i|csrng_cmd_o|edn_i|edn_o|tl_i|tl_o|clk_i|rst_ni|alert_tx_o|packer_cs_|packer_ep_|u_edn_main_sm|u_edn_ack_sm' \
        "$CORE" 2>/dev/null | head -n 900 || true

    printf '\n===== GENERATED TOP-LEVEL EDN INSTANCE WIRING =====\n'
    if [[ -f "$TOP" ]]; then
        grep -n -C 35 -E \
            '\) u_edn[01][[:space:]]*\(' "$TOP" || true
    else
        echo "Generated top_earlgrey.sv not found."
    fi

    printf '\n===== GENERATED TOP-LEVEL CSRNG CONNECTION SEARCH =====\n'
    if [[ -f "$TOP" ]]; then
        grep -n -C 18 -E \
            'u_csrng|csrng_cmd|edn0_edn_req|edn0_edn_rsp|edn1_edn_req|edn1_edn_rsp' \
            "$TOP" | head -n 900 || true
    fi

    printf '\n===== TOP-LEVEL EDN SIGNAL DECLARATIONS =====\n'
    if [[ -f "$TOP" ]]; then
        grep -n -C 5 -E \
            'edn_pkg::edn_(req|rsp)_t|edn[01]_edn_(req|rsp)' \
            "$TOP" | head -n 300 || true
    fi

    printf '\n===== EDN CORE MANIFESTS =====\n'
    find "$SRC/hw/ip/edn" -type f -name '*.core' -print \
        -exec sed -n '1,220p' {} \;

    printf '\n===== CSRNG CORE MANIFESTS =====\n'
    if [[ -d "$SRC/hw/ip/csrng" ]]; then
        find "$SRC/hw/ip/csrng" -type f -name '*.core' -print \
            -exec sed -n '1,180p' {} \;
    fi

    printf '\n===== EDN TOP CONFIGURATION REFERENCES =====\n'
    grep -n -C 8 -E 'edn0|edn1|edn[[:space:]]|csrng|entropy' \
        "$SRC/hw/top_earlgrey/data/top_earlgrey.hjson" \
        "$SRC/hw/top_earlgrey/data/autogen/top_earlgrey.gen.hjson" \
        2>/dev/null | head -n 700 || true

    printf '\n===== EDN CONSUMER PORT REFERENCES =====\n'
    if [[ -f "$TOP" ]]; then
        grep -n -C 5 -E \
            'edn[01]_edn_(req|rsp)|ast_edn_(req|rsp)|edn_req_i|edn_rsp_o' \
            "$TOP" | head -n 500 || true
    fi

    printf '\n===== SOURCE REVISION AND STATUS =====\n'
    git -C "$SRC" rev-parse HEAD
    git -C "$SRC" status --short --branch

    printf '\n===== END =====\n'
    printf 'Log: %s\n' "$LOG"
} 2>&1 | tee "$LOG"
