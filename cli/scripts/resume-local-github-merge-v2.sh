#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
BRANCH="integration/local-and-github-20261130-051355"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$ROOT/cli/log/resume-merge-v2-$STAMP.log"
REMOTE_URL="https://github.com/mikethi/zuma-husky-virtual-hardware-lab.git"
REMOTE_README="docs/github-main-original-readme-20261130-051355.md"

mkdir -p "$ROOT/cli/log"
exec > >(tee -a "$LOG") 2>&1
cd "$ROOT"

echo "============================================================"
echo "Resume local/GitHub history merge"
echo "============================================================"

[[ "$(git rev-parse --show-toplevel)" == "$ROOT" ]] || {
    echo "ERROR: Wrong repository."
    exit 1
}
[[ "$(git remote get-url origin)" == "$REMOTE_URL" ]] || {
    echo "ERROR: Unexpected origin."
    exit 1
}
[[ "$(git branch --show-current)" == "$BRANCH" ]] || {
    echo "ERROR: Not on expected integration branch."
    git branch --show-current
    exit 1
}
[[ -f "$REMOTE_README" ]] || {
    echo "ERROR: Preserved GitHub README is missing."
    exit 1
}
if git rev-parse -q --verify MERGE_HEAD >/dev/null; then
    echo "ERROR: A merge is already in progress. No changes made."
    git status
    exit 1
fi

echo "Branch: $BRANCH"
echo "Checking staged file sizes..."

while IFS= read -r -d '' path; do
    mode="$(git ls-files --stage -- "$path" | sed -n '1s/ .*//p')"

    # Gitlinks are commits, not ordinary file blobs.
    [[ "$mode" == "100644" || "$mode" == "100755" || "$mode" == "120000" ]] || continue

    hash="$(git rev-parse ":$path")"
    size="$(git cat-file -s "$hash")"

    if (( size >= 99614720 )); then
        echo "ERROR: File is at least 95 MiB: $path ($size bytes)"
        exit 1
    fi
done < <(git diff --cached --name-only -z)

echo "Staged file-size check passed."

if ! git diff --cached --quiet; then
    echo
    echo "Committing staged local lab snapshot..."
    git \
        -c user.name="Local Lab Integration" \
        -c user.email="builder@localhost" \
        commit -m "Capture local Zuma Husky virtual hardware lab"
else
    echo "No staged changes; local snapshot may already be committed."
fi

echo
echo "Fetching GitHub main..."
git fetch origin main
REMOTE_HEAD="$(git rev-parse origin/main)"
echo "GitHub main: $REMOTE_HEAD"

echo
echo "Merging unrelated GitHub history..."
if git merge --no-ff --no-commit --allow-unrelated-histories origin/main; then
    echo "Merge operation completed; checking conflicts."
else
    echo "Merge returned a conflict status; inspecting."
fi

if ! git rev-parse -q --verify MERGE_HEAD >/dev/null; then
    echo "ERROR: Git did not establish a merge."
    git status
    exit 1
fi

UNRESOLVED="$(git diff --name-only --diff-filter=U || true)"

if [[ -n "$UNRESOLVED" ]]; then
    echo
    echo "Unresolved paths:"
    printf '%s\n' "$UNRESOLVED"

    if printf '%s\n' "$UNRESOLVED" | grep -Fxq "README.md"; then
        echo
        echo "Keeping local README.md; GitHub's original is preserved at:"
        echo "$REMOTE_README"
        git checkout --ours -- README.md
        git add README.md
    fi

    REMAINING="$(git diff --name-only --diff-filter=U || true)"
    if [[ -n "$REMAINING" ]]; then
        echo
        echo "STOP: Additional conflicts require review."
        printf '%s\n' "$REMAINING"
        echo "Merge remains safely in progress. Nothing was pushed."
        git status
        exit 2
    fi
fi

echo
echo "Verifying required submodule gitlinks..."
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
            echo "ERROR: Incorrect submodule URL: $path"
            exit 1
        }

    mode="$(git ls-files --stage -- "$path" | awk 'NR==1 {print $1}')"
    [[ "$mode" == "160000" ]] || {
        echo "ERROR: Missing submodule gitlink: $path"
        exit 1
    }
    echo "  OK: $path"
done

echo
echo "Merge result summary:"
git diff --cached --stat
git status --short

echo
echo "Creating merge commit..."
git \
    -c user.name="Local Lab Integration" \
    -c user.email="builder@localhost" \
    commit -m "Merge GitHub project charter into local virtual hardware lab"

echo
echo "Verifying both original histories are retained..."
git merge-base --is-ancestor c5270ec13ac64a93f57e819f5212cd1ce776f40f HEAD
git merge-base --is-ancestor "$REMOTE_HEAD" HEAD
echo "  OK: local history retained"
echo "  OK: GitHub history retained"

echo
echo "Pushing integration branch..."
git push -u origin "$BRANCH"

echo
echo "============================================================"
echo "MERGE AND PUSH SUCCESSFUL"
echo "============================================================"
echo "Branch: $BRANCH"
echo "Commit: $(git rev-parse HEAD)"
echo "Review:"
echo "https://github.com/mikethi/zuma-husky-virtual-hardware-lab/compare/main...$BRANCH?expand=1"
echo "GitHub main was not modified."
echo "Log: $LOG"
