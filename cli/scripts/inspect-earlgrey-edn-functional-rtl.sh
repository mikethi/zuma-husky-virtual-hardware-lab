#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
SRC="$ROOT/resources/opentitan-earlgrey"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$ROOT/cli/log/edn-functional-rtl-$STAMP.log"

mkdir -p "$ROOT/cli/log"
cd "$ROOT"

exec > >(tee "$LOG") 2>&1

printf 'EARLGREY EDN FUNCTIONAL RTL INSPECTION\n'
printf 'Started: %s\n' "$(date --iso-8601=seconds)"
printf 'Source: %s\n' "$SRC"
printf 'READ-ONLY: no source changes, builds, commits, pushes, flashes or reboots.\n\n'

if [[ ! -d "$SRC/hw/ip/edn" ]]; then
    echo "ERROR: EDN source directory not found."
    exit 1
fi

printf '\n===== EDN RTL FILE INVENTORY =====\n'
find "$SRC/hw/ip/edn" -type f \
    \( -name '*.sv' -o -name '*.svh' -o -name '*.v' -o -name '*.core' \) \
    -printf '%P\n' | sort

printf '\n===== EDN FUNCTIONAL MODULE DECLARATIONS =====\n'
grep -RInE \
    '^[[:space:]]*module[[:space:]]+|^[[:space:]]*interface[[:space:]]+' \
    "$SRC/hw/ip/edn/rtl" \
    --include='*.sv' --include='*.svh' 2>/dev/null || true

printf '\n===== EDN MAIN RTL CANDIDATES =====\n'
find "$SRC/hw/ip/edn/rtl" -maxdepth 1 -type f \
    \( -name 'edn.sv' -o -name 'edn_main_sm.sv' \
       -o -name 'edn_ack_sm.sv' -o -name '*fifo*.sv' \
       -o -name '*pkg.sv' \) -print | sort

printf '\n===== EDN CORE MANIFEST =====\n'
find "$SRC/hw/ip/edn" -maxdepth 3 -type f -name '*.core' -print

printf '\n===== EDN TO CSRNG / ENTROPY CONNECTION REFERENCES =====\n'
grep -RInE \
    'csrng|entropy|edn_req|edn_ack|edn_bus|req_i|ack_o|alert_tx' \
    "$SRC/hw/ip/edn/rtl" "$SRC/hw/top_earlgrey" \
    --include='*.sv' --include='*.core' --include='*.hjson' \
    2>/dev/null | head -n 240 || true

printf '\n===== TOP-LEVEL EDN INSTANCE REFERENCES =====\n'
grep -RInE \
    'u_edn|edn[0-9]?_instance|edn\.core|edn_pkg' \
    "$SRC/hw/top_earlgrey" \
    --include='*.sv' --include='*.core' --include='*.hjson' \
    2>/dev/null | head -n 180 || true

printf '\n===== SOURCE REVISION =====\n'
git -C "$SRC" rev-parse HEAD
git -C "$SRC" status --short --branch

printf '\n===== END =====\n'
printf 'Log: %s\n' "$LOG"
