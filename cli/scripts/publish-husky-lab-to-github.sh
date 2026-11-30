#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
REMOTE_URL="https://github.com/mikethi/zuma-husky-virtual-hardware-lab.git"
EXPECTED_REMOTE="github.com/mikethi/zuma-husky-virtual-hardware-lab"
STAMP="$(date +%Y%m%d-%H%M%S)"
LOG="$ROOT/cli/log/publish-husky-lab-$STAMP.log"

mkdir -p "$ROOT/cli/log"
exec > >(tee -a "$LOG") 2>&1

fail() {
    echo
    echo "ERROR: $*" >&2
    echo "No umbrella push was performed."
    exit 1
}

echo "ZUMA HUSKY VIRTUAL HARDWARE LAB — GITHUB PUBLISH"
echo "Started: $(date -Is)"
echo "Project: $ROOT"
echo "Target:  $REMOTE_URL"
echo

cd "$ROOT" || fail "Project directory not found."

command -v git >/dev/null || fail "git is required."

git rev-parse --is-inside-work-tree >/dev/null 2>&1 ||
    fail "Project root is not a Git repository."

BRANCH="$(git branch --show-current)"
[[ -n "$BRANCH" ]] || fail "Umbrella repository is in detached HEAD state."

# Verify the umbrella repository points to the intended GitHub repository.
if git remote get-url origin >/dev/null 2>&1; then
    CURRENT_REMOTE="$(git remote get-url origin)"
    NORMALIZED="$(printf '%s' "$CURRENT_REMOTE" |
        sed -E 's#^git@github\.com:#https://github.com/#; s#\.git$##; s#/$##')"
    [[ "$NORMALIZED" == "https://$EXPECTED_REMOTE" ]] ||
        fail "Existing origin points elsewhere: $CURRENT_REMOTE"
else
    echo "Adding umbrella origin..."
    git remote add origin "$REMOTE_URL"
fi

echo "Checking GitHub umbrella remote..."
git ls-remote origin HEAD >/dev/null ||
    fail "Cannot access the umbrella GitHub repository. Check repository existence and authentication."

declare -a NAMES=(
    omarchy
    omamobile
    linux-omamobile
    opentitan-earlgrey
)

declare -a PATHS=(
    resources/opentitan-google-husky/imports/omarchy
    resources/opentitan-google-husky/imports/omamobile
    resources/opentitan-google-husky/imports/linux-omamobile
    resources/opentitan-google-husky/imports/opentitan-earlgrey
)

declare -a URLS=()
declare -a HEADS=()

echo
echo "PHASE 1 — SUBMODULE PREFLIGHT"

for i in "${!NAMES[@]}"; do
    name="${NAMES[$i]}"
    rel="${PATHS[$i]}"
    path="$ROOT/$rel"

    echo
    echo "Checking: $name"
    [[ -d "$path" ]] || fail "Missing imported repository: $path"

    top="$(git -C "$path" rev-parse --show-toplevel 2>/dev/null)" ||
        fail "$name is not an independent Git repository."

    [[ "$(realpath "$top")" == "$(realpath "$path")" ]] ||
        fail "$name Git root does not match expected import path."

    url="$(git -C "$path" remote get-url origin 2>/dev/null)" ||
        fail "$name has no origin remote."

    [[ -n "$url" ]] || fail "$name has an empty origin URL."

    if [[ "$url" == /* || "$url" == file://* ]]; then
        fail "$name origin is a local filesystem URL: $url"
    fi

    dirty="$(git -C "$path" status --porcelain --untracked-files=all)"
    [[ -z "$dirty" ]] ||
        fail "$name has local modifications or untracked files. Preserve/reconcile them before publishing."

    head="$(git -C "$path" rev-parse HEAD)"

    echo "  Origin: $url"
    echo "  HEAD:   $head"
    echo "  Worktree: clean"

    echo "  Updating remote-tracking information..."
    git -C "$path" fetch --quiet --no-tags origin ||
        fail "Could not fetch $name from its origin."

    if ! git -C "$path" for-each-ref \
        --format='%(refname)' refs/remotes/origin |
        while IFS= read -r ref; do
            [[ -n "$ref" ]] || continue
            git -C "$path" merge-base --is-ancestor "$head" "$ref" &&
                exit 0
        done
    then
        # Also accept a commit reachable through a remote tag.
        found_tag=0
        while IFS= read -r ref; do
            [[ -n "$ref" ]] || continue
            if git -C "$path" merge-base --is-ancestor "$head" "$ref"; then
                found_tag=1
                break
            fi
        done < <(git -C "$path" for-each-ref \
            --format='%(refname)' refs/tags)

        [[ "$found_tag" -eq 1 ]] ||
            fail "$name HEAD is not confirmed reachable from its fetched origin branches or tags. No child repository was pushed."
    fi

    URLS+=("$url")
    HEADS+=("$head")
done

echo
echo "PHASE 2 — REGISTER SUBMODULES"

for i in "${!NAMES[@]}"; do
    name="${NAMES[$i]}"
    rel="${PATHS[$i]}"
    url="${URLS[$i]}"

    echo
    echo "Registering: $name"

    if [[ -f .gitmodules ]] &&
       git config -f .gitmodules --get "submodule.$rel.path" >/dev/null 2>&1; then

        existing_url="$(git config -f .gitmodules --get "submodule.$rel.url")"
        [[ "$existing_url" == "$url" ]] ||
            fail "$name is already registered with a different URL: $existing_url"

        echo "  Already registered; URL verified."
        continue
    fi

    # If the parent previously tracked ordinary files here, remove only
    # those index entries. The imported working directory is preserved.
    if git ls-files -- "$rel" | grep -q .; then
        echo "  Removing previous parent-index entries (working files preserved)..."
        git rm --cached -r --quiet -- "$rel" ||
            fail "Could not safely convert $rel to a submodule."
    fi

    git submodule add --force "$url" "$rel" ||
        fail "Could not register submodule $name."

    actual="$(git -C "$rel" rev-parse HEAD)"
    [[ "$actual" == "${HEADS[$i]}" ]] ||
        fail "$name HEAD changed during registration."
done

echo
echo "PHASE 3 — VERIFY SUBMODULE REGISTRATION"

git submodule sync

for i in "${!NAMES[@]}"; do
    rel="${PATHS[$i]}"
    expected="${HEADS[$i]}"
    actual="$(git -C "$rel" rev-parse HEAD)"
    [[ "$actual" == "$expected" ]] ||
        fail "Submodule commit mismatch: $rel"

    echo "PASS: $rel @ $actual"
done

echo
echo "PHASE 4 — STAGE COMPLETE UMBRELLA PROJECT"

git add -A

echo
echo "Staged change summary:"
git status --short

if ! git diff --cached --quiet; then
    git commit -m "Publish complete Zuma Husky virtual hardware lab"
else
    echo "No new umbrella commit required."
fi

echo
echo "PHASE 5 — FINAL SUBMODULE CHECK"

git submodule status

if [[ -n "$(git status --porcelain)" ]]; then
    fail "Umbrella worktree is not clean after commit. Review status before pushing."
fi

echo
echo "PHASE 6 — PUSH UMBRELLA REPOSITORY"

git push -u origin "$BRANCH"

echo
echo "PHASE 7 — VERIFY GITHUB COMMIT"

LOCAL_HEAD="$(git rev-parse HEAD)"
REMOTE_HEAD="$(git ls-remote origin "refs/heads/$BRANCH" | awk '{print $1}')"

[[ -n "$REMOTE_HEAD" ]] || fail "Could not verify remote branch."
[[ "$LOCAL_HEAD" == "$REMOTE_HEAD" ]] ||
    fail "Remote branch does not match local HEAD."

echo
echo "PUBLISH SUCCESSFUL"
echo "Repository: https://github.com/mikethi/zuma-husky-virtual-hardware-lab"
echo "Branch:     $BRANCH"
echo "Commit:     $LOCAL_HEAD"
echo
echo "Four independent repositories are registered as submodules."
echo "Their own histories and origins have been preserved."
echo "No child repository was pushed."
echo "Log: $LOG"
echo "Finished: $(date -Is)"
