#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

PROJECT="$HOME/zuma-husky-virtual-hardware-lab"
OWNER="mikethi"
REPO="zuma-husky-virtual-hardware-lab"
REMOTE_URL="https://github.com/${OWNER}/${REPO}.git"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG_DIR="$PROJECT/cli/log"
LOG="$LOG_DIR/publish-parent-$STAMP.log"
MARKER_NAME="zuma-husky-parent-bootstrap.marker"

mkdir -p "$PROJECT/cli/scripts" "$LOG_DIR"
touch "$LOG_DIR/.gitkeep"
exec > >(tee -a "$LOG") 2>&1

trap 'rc=$?; echo; echo "ERROR: publication stopped (exit $rc)."; echo "Log: $LOG"; exit "$rc"' ERR

echo "============================================================"
echo "ZUMA-HUSKY VIRTUAL HARDWARE LAB"
echo "PRIVATE PARENT REPOSITORY PUBLICATION"
echo "Started: $(date --iso-8601=seconds)"
echo "Project: $PROJECT"
echo "============================================================"

cd "$PROJECT"

for cmd in git gh python3; do
    command -v "$cmd" >/dev/null 2>&1 || {
        echo "ERROR: Required command not found: $cmd"
        exit 1
    }
done

echo
echo "=== GitHub CLI authentication ==="
gh auth status
ACCOUNT="$(gh api user --jq .login)"
if [[ "$ACCOUNT" != "$OWNER" ]]; then
    echo "ERROR: Authenticated GitHub account is '$ACCOUNT', expected '$OWNER'."
    exit 1
fi
echo "Authenticated account: $ACCOUNT"

echo
echo "=== Source repository verification ==="

declare -a PATHS=(
    "resources/omarchy"
    "resources/omamobile"
    "resources/linux-omamobile"
    "resources/opentitan-earlgrey"
)

declare -a URLS=(
    "https://github.com/mikethi/omarchy.git"
    "https://github.com/mikethi/omamobile.git"
    "https://github.com/mikethi/linux-omamobile.git"
    "https://github.com/lowRISC/opentitan.git"
)

declare -a BRANCHES=(
    "quattro"
    "main"
    "omamobile"
    "earlgrey_1.0.0"
)

declare -a COMMITS=(
    "9480d1b6a98156314dbabe6bfef08f39f8b9cd07"
    "df29cf4fa587993f760448e08ed6eb44a16f30d0"
    "9450a2f14af3178b0ff65ff5e1117bf9696dea58"
    "6f750628a46e35e52c9bbe0d275e4073fbde7d10"
)

for i in "${!PATHS[@]}"; do
    path="${PATHS[$i]}"
    url="${URLS[$i]}"
    branch="${BRANCHES[$i]}"
    expected="${COMMITS[$i]}"

    echo
    echo "--- $path ---"

    [[ -d "$path/.git" || -f "$path/.git" ]] || {
        echo "ERROR: Not an existing Git repository: $path"
        exit 1
    }

    actual_url="$(git -C "$path" remote get-url origin)"
    actual_branch="$(git -C "$path" branch --show-current)"
    actual_head="$(git -C "$path" rev-parse HEAD)"

    [[ "$actual_url" == "$url" ]] || {
        echo "ERROR: Unexpected origin: $actual_url"
        exit 1
    }

    [[ "$actual_branch" == "$branch" ]] || {
        echo "ERROR: Unexpected branch: $actual_branch"
        exit 1
    }

    [[ "$actual_head" == "$expected" ]] || {
        echo "ERROR: Unexpected HEAD: $actual_head"
        exit 1
    }

    if [[ -n "$(git -C "$path" status --porcelain --untracked-files=all)" ]]; then
        echo "ERROR: Source repository is not clean: $path"
        git -C "$path" status --short
        exit 1
    fi

    echo "Origin: $actual_url"
    echo "Branch: $actual_branch"
    echo "HEAD:   $actual_head"
    echo "Status: clean"
done

echo
echo "=== Parent repository initialization ==="

if [[ -e "$PROJECT/.git" ]]; then
    [[ -f "$PROJECT/.git/$MARKER_NAME" ]] || {
        echo "ERROR: A Git repository already exists here without this script's marker."
        echo "No existing Git metadata will be overwritten."
        exit 1
    }

    echo "Recognized previous setup; continuing without reinitializing."
else
    git init --initial-branch=main "$PROJECT"
    touch "$PROJECT/.git/$MARKER_NAME"
    echo "Initialized parent repository."
fi

CURRENT_BRANCH="$(git -C "$PROJECT" branch --show-current)"
[[ "$CURRENT_BRANCH" == "main" ]] || {
    echo "ERROR: Parent repository branch is '$CURRENT_BRANCH', expected main."
    exit 1
}

git -C "$PROJECT" config user.name >/dev/null || {
    echo "ERROR: Configure your Git user.name before continuing."
    exit 1
}
git -C "$PROJECT" config user.email >/dev/null || {
    echo "ERROR: Configure your Git user.email before continuing."
    exit 1
}

echo
echo "=== Parent README ==="

if [[ ! -f "$PROJECT/README.md" ]]; then
    cat > "$PROJECT/README.md" <<'README'
# Zuma-Husky Virtual Hardware Lab

A source-provenance-preserving engineering workspace for investigating and
developing a high-fidelity virtual hardware environment for Google Pixel 8 Pro
(Husky), Tensor G3 (Zuma / GS301), and associated hardware and firmware.

## Repository structure

The four source projects are independent Git submodules:

- `resources/omarchy`
- `resources/omamobile`
- `resources/linux-omamobile`
- `resources/opentitan-earlgrey`

The Google Husky integration target is maintained separately:

- `resources/opentitan-google-husky`

That integration target retains imported source snapshots and the associated
provenance, audit manifests, documentation, and future implementation areas.

## Important distinction

The Earlgrey OpenTitan repository is a historical OpenTitan reference. Its
presence does not establish equivalence with Google's Titan M2 implementation.

Software simulation, emulation, formal verification, source analysis, and
physical-device validation are distinct evidence categories. Results must
identify which category supports each claim.

## Working conventions

- Keep the four source repositories independent.
- Preserve imported snapshots until deliberate consolidation.
- Record provenance and hashes for imported material.
- Keep generated logs under `cli/log`.
- Do not treat an unlocked bootloader or successful image flash as proof of
  successful hardware initialization or complete device operation.
README
fi

echo
echo "=== Git ignore configuration ==="

touch "$PROJECT/.gitignore"

if ! grep -Fqx '/cli/log/*' "$PROJECT/.gitignore"; then
    cat >> "$PROJECT/.gitignore" <<'IGNORE'

# Local execution logs
/cli/log/*
!/cli/log/.gitkeep
IGNORE
fi

mkdir -p "$PROJECT/cli/log"
touch "$PROJECT/cli/log/.gitkeep"

echo
echo "=== Registering independent Git submodules ==="

for i in "${!PATHS[@]}"; do
    path="${PATHS[$i]}"
    url="${URLS[$i]}"
    branch="${BRANCHES[$i]}"

    echo
    echo "--- $path ---"

    existing_url="$(git -C "$PROJECT" config -f .gitmodules \
        --get "submodule.$path.url" 2>/dev/null || true)"

    if [[ -n "$existing_url" ]]; then
        [[ "$existing_url" == "$url" ]] || {
            echo "ERROR: Existing submodule URL does not match for $path."
            echo "Found:    $existing_url"
            echo "Expected: $url"
            exit 1
        }

        existing_branch="$(git -C "$PROJECT" config -f .gitmodules \
            --get "submodule.$path.branch" 2>/dev/null || true)"

        [[ "$existing_branch" == "$branch" ]] || {
            echo "ERROR: Existing submodule branch does not match for $path."
            exit 1
        }

        echo "Submodule configuration already exists."
    else
        git -C "$PROJECT" submodule add --force -b "$branch" "$url" "$path"
        git -C "$PROJECT" config -f .gitmodules \
            "submodule.$path.branch" "$branch"
        echo "Registered submodule."
    fi

    staged_entry="$(git -C "$PROJECT" ls-files --stage -- "$path" || true)"

    if [[ "$staged_entry" != *"160000"* ]]; then
        git -C "$PROJECT" add -- "$path"
        staged_entry="$(git -C "$PROJECT" ls-files --stage -- "$path" || true)"
    fi

    [[ "$staged_entry" == *"160000"* ]] || {
        echo "ERROR: $path is not staged as a Git submodule."
        exit 1
    }

    echo "Verified Git submodule entry:"
    echo "$staged_entry"
done

echo
echo "=== Checking for oversized files outside submodules ==="

python3 - "$PROJECT" <<'PY'
import os
import sys

root = os.path.realpath(sys.argv[1])
excluded = {
    os.path.realpath(os.path.join(root, p))
    for p in (
        "resources/omarchy",
        "resources/omamobile",
        "resources/linux-omamobile",
        "resources/opentitan-earlgrey",
        "cli/log",
    )
}
limit = 100 * 1024 * 1024
large = []

for current, dirs, files in os.walk(root):
    real_current = os.path.realpath(current)

    if real_current == os.path.join(root, ".git"):
        dirs[:] = []
        continue

    dirs[:] = [
        d for d in dirs
        if os.path.realpath(os.path.join(current, d)) not in excluded
        and os.path.realpath(os.path.join(current, d))
            != os.path.join(root, ".git")
    ]

    for name in files:
        path = os.path.join(current, name)
        try:
            size = os.path.getsize(path)
        except OSError:
            continue
        if size >= limit:
            large.append((size, os.path.relpath(path, root)))

if large:
    print("ERROR: Files at least 100 MiB were found:")
    for size, path in sorted(large, reverse=True):
        print(f"{size:>14} bytes  {path}")
    sys.exit(1)

print("No files >= 100 MiB found outside the four submodule directories.")
PY

echo
echo "=== Parent repository staging ==="

git -C "$PROJECT" add -A

echo
echo "=== Verify staged submodule entries ==="

for path in "${PATHS[@]}"; do
    entry="$(git -C "$PROJECT" ls-files --stage -- "$path")"
    [[ "$entry" == *"160000"* ]] || {
        echo "ERROR: Missing Git submodule gitlink: $path"
        exit 1
    }
    echo "$entry"
done

echo
echo "=== Staged change summary ==="
git -C "$PROJECT" status --short
git -C "$PROJECT" diff --cached --stat

if git -C "$PROJECT" diff --cached --quiet; then
    echo "No staged changes."
else
    echo
    echo "=== Creating parent repository commit ==="
    git -C "$PROJECT" commit -m "Initialize Zuma-Husky virtual hardware lab"
fi

echo
echo "=== Verify parent commit ==="
git -C "$PROJECT" log -1 --format='%H%n%s'

echo
echo "=== Check GitHub destination ==="

if gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
    VISIBILITY="$(gh repo view "$OWNER/$REPO" --json visibility --jq .visibility)"
    if [[ "$VISIBILITY" != "PRIVATE" ]]; then
        echo "ERROR: Existing GitHub repository is not private."
        echo "Visibility: $VISIBILITY"
        exit 1
    fi
    echo "Existing destination is private."
else
    echo "Destination not found through authenticated GitHub account."
    echo "Creating private repository."
    gh repo create "$OWNER/$REPO" \
        --private \
        --description "Zuma-Husky full-fidelity virtual hardware lab"
fi

echo
echo "=== Configure parent origin ==="

if git -C "$PROJECT" remote get-url origin >/dev/null 2>&1; then
    EXISTING_ORIGIN="$(git -C "$PROJECT" remote get-url origin)"
    [[ "$EXISTING_ORIGIN" == "$REMOTE_URL" ]] || {
        echo "ERROR: Parent origin already points elsewhere:"
        echo "$EXISTING_ORIGIN"
        exit 1
    }
else
    git -C "$PROJECT" remote add origin "$REMOTE_URL"
fi

echo
echo "=== Push parent repository ==="
git -C "$PROJECT" push -u origin main

echo
echo "=== Verify GitHub repository ==="

gh repo view "$OWNER/$REPO" \
    --json nameWithOwner,visibility,url \
    --jq '"Repository: \(.nameWithOwner)\nVisibility: \(.visibility)\nURL: \(.url)"'

echo
echo "=== Verify local submodule configuration ==="
git -C "$PROJECT" submodule status

echo
echo "=== Final parent status ==="
git -C "$PROJECT" status --short --branch

echo
echo "============================================================"
echo "PUBLICATION COMPLETE"
echo "Parent: $REMOTE_URL"
echo "Visibility: PRIVATE"
echo "Log: $LOG"
echo "============================================================"
