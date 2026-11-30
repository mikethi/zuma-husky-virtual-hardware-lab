#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
STAMP="$(date +%Y%m%d-%H%M%S)"
BRANCH="integration/local-and-github-$STAMP"
LOG="$ROOT/cli/log/merge-histories-$STAMP.log"
REMOTE_URL="https://github.com/mikethi/zuma-husky-virtual-hardware-lab.git"

mkdir -p "$ROOT/cli/log"
exec > >(tee -a "$LOG") 2>&1

cd "$ROOT"

echo "============================================================"
echo "Merge local lab and GitHub project histories"
echo "============================================================"
echo "Repository: $ROOT"
echo "Branch:     $BRANCH"
echo "Log:        $LOG"
echo

[[ "$(git rev-parse --show-toplevel)" == "$ROOT" ]] || {
    echo "ERROR: Unexpected repository root."
    exit 1
}

[[ "$(git remote get-url origin)" == "$REMOTE_URL" ]] || {
    echo "ERROR: Unexpected origin URL."
    exit 1
}

[[ "$(git branch --show-current)" == "main" ]] || {
    echo "ERROR: Expected to start from local main."
    exit 1
}

if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
    echo "ERROR: Branch already exists: $BRANCH"
    exit 1
fi

if git status --porcelain | grep -q '^UU '; then
    echo "ERROR: Existing unresolved merge conflicts."
    exit 1
fi

echo "Fetching GitHub main..."
git fetch origin main

LOCAL_HEAD="$(git rev-parse HEAD)"
REMOTE_HEAD="$(git rev-parse origin/main)"

echo "Local HEAD:  $LOCAL_HEAD"
echo "GitHub main: $REMOTE_HEAD"
echo

if git merge-base "$LOCAL_HEAD" "$REMOTE_HEAD" >/dev/null 2>&1; then
    echo "NOTE: These histories now have a common ancestor."
else
    echo "Confirmed: histories are unrelated."
fi

echo "Checking required local submodules..."
for entry in \
    "resources/omarchy|https://github.com/mikethi/omarchy.git" \
    "resources/omamobile|https://github.com/mikethi/omamobile.git" \
    "resources/linux-omamobile|https://github.com/mikethi/linux-omamobile.git" \
    "resources/opentitan-earlgrey|https://github.com/lowRISC/opentitan.git"
do
    path="${entry%%|*}"
    url="${entry#*|}"

    git config -f .gitmodules --get "submodule.$path.url" |
        grep -Fxq "$url" || {
            echo "ERROR: Incorrect submodule definition: $path"
            exit 1
        }

    mode="$(git ls-tree HEAD -- "$path" | awk '{print $1}')"
    [[ "$mode" == "160000" ]] || {
        echo "ERROR: Missing submodule gitlink: $path"
        exit 1
    }
    echo "  OK: $path"
done

echo
echo "Checking for sensitive-looking filenames..."
if git status --porcelain --untracked-files=all |
    grep -Ei '(^|[[:space:]])(.*/)?(\.env([^/]*)?|id_rsa|id_ed25519|.*\.(pem|key|p12|pfx|keystore))$'; then
    echo "ERROR: Sensitive-looking filename found. Review before merging."
    exit 1
fi

echo
echo "Creating integration branch..."
git switch -c "$BRANCH"

echo
echo "Saving GitHub's original README..."
REMOTE_README="docs/github-main-original-readme-$STAMP.md"
mkdir -p docs

if [[ -e "$REMOTE_README" ]]; then
    echo "ERROR: Preservation path already exists: $REMOTE_README"
    exit 1
fi

git show origin/main:README.md > "$REMOTE_README"

echo "Saved as: $REMOTE_README"

echo
echo "Staging local working-tree changes..."
git add -A

echo
echo "Checking staged content sizes..."
while IFS= read -r -d '' entry; do
    mode="${entry%% *}"
    rest="${entry#* }"
    hash="${rest%%$'\t'*}"
    path="${rest#*$'\t'}"

    [[ "$mode" == "100644" || "$mode" == "100755" ]] || continue

    size="$(git cat-file -s "$hash")"
    if (( size >= 99614720 )); then
        echo "ERROR: Large staged file (${size} bytes): $path"
        echo "Review GitHub's file-size limits before proceeding."
        exit 1
    fi
done < <(git ls-files --stage -z)

echo
echo "Local changes to be committed:"
git diff --cached --stat

echo
echo "Submodule working-tree state (not committed internally):"
git submodule status || true
git -C resources/omamobile status --short || true

echo
echo "Committing local lab snapshot..."
git \
    -c user.name="Local Lab Integration" \
    -c user.email="builder@localhost" \
    commit -m "Capture local Zuma Husky virtual hardware lab"

echo
echo "Starting merge with GitHub main..."
if git merge --no-ff --no-commit --allow-unrelated-histories origin/main; then
    echo "GitHub history merged without conflicts."
else
    echo "Merge reported conflicts; inspecting unresolved paths..."
fi

UNRESOLVED="$(git diff --name-only --diff-filter=U || true)"

if [[ -n "$UNRESOLVED" ]]; then
    printf '%s\n' "$UNRESOLVED"

    if [[ "$UNRESOLVED" == "README.md" ]]; then
        echo
        echo "Resolving README.md:"
        echo "  Keep local lab README."
        echo "  GitHub original is preserved at $REMOTE_README"
        git checkout --ours -- README.md
        git add README.md
    else
        echo
        echo "STOP: Conflicts other than README.md need review."
        echo "The merge is left in progress; no push was attempted."
        git status
        exit 2
    fi
fi

if [[ -n "$(git diff --name-only --diff-filter=U)" ]]; then
    echo "ERROR: Unresolved conflicts remain."
    exit 1
fi

echo
echo "Verifying all four submodule gitlinks..."
for path in \
    resources/omarchy \
    resources/omamobile \
    resources/linux-omamobile \
    resources/opentitan-earlgrey
do
    mode="$(git ls-files --stage -- "$path" | awk 'NR==1 {print $1}')"
    [[ "$mode" == "160000" ]] || {
        echo "ERROR: Submodule gitlink missing after merge: $path"
        exit 1
    }
    echo "  OK: $path"
done

echo
echo "Committing merge..."
git \
    -c user.name="Local Lab Integration" \
    -c user.email="builder@localhost" \
    commit -m "Merge GitHub project charter into local virtual hardware lab"

echo
echo "Verifying both histories are ancestors of the result..."
git merge-base --is-ancestor "$LOCAL_HEAD" HEAD
git merge-base --is-ancestor "$REMOTE_HEAD" HEAD

echo "  OK: local history retained"
echo "  OK: GitHub main history retained"

echo
echo "Checking final repository status..."
git status --short

echo
echo "Pushing integration branch..."
git push -u origin "$BRANCH"

echo
echo "============================================================"
echo "MERGE AND PUSH COMPLETED"
echo "============================================================"
echo "Repository: https://github.com/mikethi/zuma-husky-virtual-hardware-lab"
echo "Branch:     $BRANCH"
echo "Commit:     $(git rev-parse HEAD)"
echo
echo "Pull request / comparison:"
echo "https://github.com/mikethi/zuma-husky-virtual-hardware-lab/compare/main...$BRANCH?expand=1"
echo
echo "GitHub main was not modified."
echo "Omamobile submodule-internal working changes were not committed."
echo "No force push, flash, reboot, or device operation was performed."
echo "Log: $LOG"
