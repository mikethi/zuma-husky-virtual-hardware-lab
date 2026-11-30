#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
REPORT_DIR="$PROJECT/resources/opentitan-google-husky/manifests/earlgrey-capability-v2-20261130-041845"
LOG_DIR="$PROJECT/cli/log"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$LOG_DIR/review-earlgrey-capability-v2-$STAMP.log"

mkdir -p "$LOG_DIR"

exec > >(tee -a "$LOG") 2>&1

section() {
    printf '\n\n============================================================\n'
    printf '%s\n' "$1"
    printf '============================================================\n\n'
}

show_file() {
    local file="$1"
    local path="$REPORT_DIR/$file"

    section "$file"

    if [[ ! -f "$path" ]]; then
        printf 'MISSING: %s\n' "$path"
        return 1
    fi

    printf 'Path: %s\n\n' "$path"
    cat "$path"
}

section "EARLGREY V2 CAPABILITY REPORT REVIEW"
printf 'Started: %s\n' "$(date --iso-8601=seconds)"
printf 'Project: %s\n' "$PROJECT"
printf 'Report:  %s\n' "$REPORT_DIR"
printf 'Log:     %s\n' "$LOG"
printf '\nREAD-ONLY: no source changes, builds, commits, pushes, flashes or reboots.\n'

if [[ ! -d "$PROJECT" ]]; then
    printf '\nERROR: Project directory not found.\n'
    exit 1
fi

if [[ ! -d "$REPORT_DIR" ]]; then
    printf '\nERROR: Earlgrey V2 report directory not found.\n'
    exit 1
fi

FILES=(
    REPORT.md
    platform-component-matches.txt
    ip-directory-inventory.txt
    import-copy-comparison.txt
    SHA256SUMS.txt
)

section "PRE-FLIGHT: VERIFY REPORT FILES"

missing=0
for file in "${FILES[@]}"; do
    if [[ -f "$REPORT_DIR/$file" ]]; then
        printf 'PRESENT: %s (%s bytes)\n' \
            "$file" "$(stat -c '%s' "$REPORT_DIR/$file")"
    else
        printf 'MISSING: %s\n' "$file"
        missing=1
    fi
done

if (( missing != 0 )); then
    printf '\nERROR: One or more report files are missing. No review performed.\n'
    exit 1
fi

show_file "REPORT.md"
show_file "platform-component-matches.txt"
show_file "ip-directory-inventory.txt"
show_file "import-copy-comparison.txt"
show_file "SHA256SUMS.txt"

section "REVIEW COMPLETE"
printf 'Finished: %s\n' "$(date --iso-8601=seconds)"
printf 'Review log: %s\n' "$LOG"
printf '\nRESULT: READ-ONLY REVIEW COMPLETE.\n'
