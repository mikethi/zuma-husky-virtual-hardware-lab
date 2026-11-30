#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
BRANCH="integration/local-and-github-20261130-051355"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$ROOT/cli/log/finish-merge-v3-$STAMP.log"
RECOVERY_SCRIPT="$ROOT/cli/scripts/resume-local-github-merge-v2.sh"

mkdir -p "$ROOT/cli/log"
exec > >(tee -a "$LOG") 2>&1
cd "$ROOT"

echo "============================================================"
echo "Finish local/GitHub history merge"
echo "============================================================"

[[ "$(git rev-parse --show-toplevel)" == "$ROOT" ]] || {
    echo "ERROR: Wrong repository."
    exit 1
}
[[ "$(git branch --show-current)" == "$BRANCH" ]] || {
    echo "ERROR: Wrong branch."
    exit 1
}
git rev-parse -q --verify MERGE_HEAD >/dev/null || {
    echo "ERROR: No merge is currently in progress."
    exit 1
}

echo "Resolving README.md in favor of local lab README..."
git checkout --ours -- README.md
git add README.md

echo
echo "Combining both .gitignore versions..."

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT

git show :2:.gitignore > "$TMP.local"
git show :3:.gitignore > "$TMP.github"

{
    echo "# Combined local lab and GitHub project exclusions"
    echo "# Local .gitignore entries"
    awk 'NF && !seen[$0]++' "$TMP.local"
    echo
    echo "# GitHub main .gitignore entries"
    awk 'NF && !seen[$0]++' "$TMP.github"
} > "$TMP"

install -m 0644 "$TMP" .gitignore
git add .gitignore
rm -f "$TMP.local" "$TMP.github"

echo "Combined .gitignore:"
cat .gitignore

echo
echo "Checking for unresolved conflicts..."
UNRESOLVED="$(git diff --name-only --diff-filter=U || true)"
if [[ -n "$UNRESOLVED" ]]; then
    echo "ERROR: Unresolved paths remain:"
    printf '%s\n' "$UNRESOLVED"
    exit 1
fi

echo
echo "Including the recovery script in the project..."
if [[ -f "$RECOVERY_SCRIPT" ]]; then
    git add "$RECOVERY_SCRIPT"
fi

echo
echo "Verifying all four submodule gitlinks..."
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
            echo "ERROR: Incorrect URL for $path"
            exit 1
        }

    mode="$(git ls-files --stage -- "$path" | awk 'NR==1 {print $1}')"
    [[ "$mode" == "160000" ]] || {
        echo "ERROR: Missing gitlink for $path"
        exit 1
    }
    echo "  OK: $path"
done

echo
echo "Checking merge index..."
git diff --cached --check
git status --short

echo
echo "Creating merge commit..."
git \
    -c user.name="Local Lab Integration" \
    -c user.email="builder@localhost" \
    commit -m "Merge GitHub project charter into local virtual hardware lab"

echo
echo "Verifying both histories..."
git merge-base --is-ancestor \
    c5270ec13ac64a93f57e819f5212cd1ce776f40f HEAD
git merge-base --is-ancestor \
    afe7b5d8827bfbe617c81e342eda01ae548d0d47 HEAD

echo "  PASS: local history retained"
echo "  PASS: GitHub main history retained"

echo
echo "Verifying merge parents..."
git show -s --format='Commit: %H%nParents: %P%nSubject: %s' HEAD

echo
echo "Final status:"
git status --short

echo
echo "Merge is complete locally."
echo "No push has been attempted."
echo "Modified submodule working files remain separate."
echo "Log: $LOG"
