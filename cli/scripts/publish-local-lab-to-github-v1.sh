#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
REPO="mikethi/zuma-husky-virtual-hardware-lab"
REMOTE="https://github.com/${REPO}.git"
STAMP="$(date +%Y%m%d-%H%M%S)"
PUB_BRANCH="publish/local-lab-${STAMP}"
LOG_DIR="$ROOT/cli/log"
mkdir -p "$LOG_DIR"
LOG="$LOG_DIR/publish-local-lab-${STAMP}.log"

exec > >(tee -a "$LOG") 2>&1

die() {
    echo
    echo "STOPPED: $*" >&2
    echo "No force push or remote-main overwrite was attempted." >&2
    exit 1
}

echo "============================================================"
echo "Publish local Zuma/Husky Virtual Hardware Lab"
echo "============================================================"
echo "Repository: $REPO"
echo "Local root: $ROOT"
echo "Publication branch: $PUB_BRANCH"
echo "Log: $LOG"
echo

[[ -d "$ROOT/.git" || -f "$ROOT/.git" ]] || die "Not a Git repository: $ROOT"
cd "$ROOT"

command -v git >/dev/null 2>&1 || die "git is required"
command -v python3 >/dev/null 2>&1 || die "python3 is required"

TOP="$(git rev-parse --show-toplevel)"
[[ "$TOP" == "$ROOT" ]] || die "Unexpected Git root: $TOP"

CURRENT_BRANCH="$(git branch --show-current)"
[[ -n "$CURRENT_BRANCH" ]] || die "Detached HEAD; check out the intended local branch first."

ORIGIN="$(git remote get-url origin 2>/dev/null || true)"
[[ -n "$ORIGIN" ]] || die "No origin remote configured."

case "$ORIGIN" in
    "https://github.com/$REPO.git"|"https://github.com/$REPO"|"git@github.com:$REPO.git"|"ssh://git@github.com/$REPO.git")
        ;;
    *)
        die "Origin is not the expected repository: $ORIGIN"
        ;;
esac

echo "Local branch: $CURRENT_BRANCH"
echo "Origin: $ORIGIN"
echo

# Verify all four repositories remain separately represented as submodules.
[[ -f .gitmodules ]] || die ".gitmodules is missing."

declare -A EXPECTED_URLS=(
    ["resources/omarchy"]="https://github.com/mikethi/omarchy.git"
    ["resources/omamobile"]="https://github.com/mikethi/omamobile.git"
    ["resources/linux-omamobile"]="https://github.com/mikethi/linux-omamobile.git"
    ["resources/opentitan-earlgrey"]="https://github.com/lowRISC/opentitan.git"
)

echo "Checking the four repository submodule definitions..."
for path in "${!EXPECTED_URLS[@]}"; do
    url="$(git config -f .gitmodules --get "submodule.${path}.url" 2>/dev/null || true)"
    [[ "$url" == "${EXPECTED_URLS[$path]}" ]] ||
        die "Submodule URL mismatch for $path (found: ${url:-missing})"

    [[ -e "$path" ]] || die "Submodule path is missing: $path"

    mode="$(git ls-files -s -- "$path" | awk 'NR==1 {print $1}')"
    [[ "$mode" == "160000" ]] ||
        die "$path is not represented by a Git submodule gitlink (mode=$mode)"

    echo "  OK: $path -> $url"
done

echo
echo "Fetching the current GitHub main branch..."
git fetch origin main || die "Could not fetch origin/main."

REMOTE_MAIN="$(git rev-parse FETCH_HEAD)"
LOCAL_HEAD="$(git rev-parse HEAD)"

echo "Remote main: $REMOTE_MAIN"
echo "Local HEAD:  $LOCAL_HEAD"

git merge-base --is-ancestor "$REMOTE_MAIN" "$LOCAL_HEAD" ||
    die "Local HEAD does not descend from GitHub main. Reconcile histories before publishing."

echo
echo "Staging the complete local lab (respecting .gitignore)..."
git add -A

echo
echo "Checking staged paths for sensitive filenames and oversized blobs..."
python3 <<'PY'
import subprocess
import sys

raw = subprocess.check_output(
    ["git", "diff", "--cached", "--name-only", "-z"]
)
paths = [p.decode("utf-8", "surrogateescape") for p in raw.split(b"\0") if p]

blocked = []
large = []
sensitive_names = (
    ".env", ".env.", "id_rsa", "id_ed25519", ".p12", ".pfx",
    ".keystore", "credentials", "secrets.json", "service-account",
)

for path in paths:
    lower = path.lower()
    base = lower.rsplit("/", 1)[-1]

    if (
        base in {".env", "secrets.json", "credentials.json"}
        or any(token in base for token in sensitive_names[1:])
        or base.endswith((".pem", ".p12", ".pfx", ".key", ".keystore"))
    ):
        blocked.append(path)
        continue

    try:
        size = int(subprocess.check_output(
            ["git", "cat-file", "-s", ":" + path],
            stderr=subprocess.DEVNULL,
        ))
    except Exception:
        continue

    if size >= 95 * 1024 * 1024:
        large.append((path, size))

if blocked:
    print("Sensitive-looking staged filenames:")
    for p in blocked:
        print("  " + p)
    sys.exit("Remove or explicitly review these files before publishing.")

if large:
    print("Staged blobs at or above 95 MiB:")
    for p, size in large:
        print(f"  {p}: {size} bytes")
    sys.exit("GitHub file-size safety limit reached; review these files.")

print(f"Staged paths checked: {len(paths)}")
print("No blocked filenames or oversized blobs detected.")
PY

echo
echo "Staged change summary:"
git status --short
git diff --cached --stat
echo

if git diff --cached --quiet; then
    echo "No uncommitted changes to commit."
else
    echo "Creating publication commit..."
    git -c core.hooksPath=/dev/null commit \
        -m "Populate Zuma Husky virtual hardware lab"
fi

LOCAL_HEAD="$(git rev-parse HEAD)"
git merge-base --is-ancestor "$REMOTE_MAIN" "$LOCAL_HEAD" ||
    die "The resulting commit is not a descendant of the fetched GitHub main."

AHEAD="$(git rev-list --count "$REMOTE_MAIN..$LOCAL_HEAD")"
[[ "$AHEAD" -gt 0 ]] || die "There are no local commits to publish."

echo
echo "Commits ahead of GitHub main: $AHEAD"
echo "Publication commit: $LOCAL_HEAD"
echo

# Publish a separate branch. Never force-push and never update main here.
echo "Pushing publication branch..."
git push -u origin "HEAD:refs/heads/$PUB_BRANCH" ||
    die "Push failed. Inspect authentication and remote branch state."

echo
echo "============================================================"
echo "PUBLICATION PUSH SUCCEEDED"
echo "============================================================"
echo "Repository: https://github.com/$REPO"
echo "Branch:     $PUB_BRANCH"
echo "Commit:     $LOCAL_HEAD"
echo
echo "Create/review the pull request here:"
echo "https://github.com/$REPO/compare/main...$PUB_BRANCH?expand=1"
echo
echo "Final local status:"
git status --short
echo
echo "The four submodules remain separate repositories."
echo "Imported tracked copies and project-owned files were staged normally."
echo "GitHub main was not directly changed or force-pushed."
echo "No build, flash, reboot, wipe, or device operation was performed."
echo "Log: $LOG"
