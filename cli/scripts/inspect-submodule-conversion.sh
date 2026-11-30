#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
cd "$ROOT"

echo "SUBMODULE CONVERSION PREFLIGHT"
echo

echo "========== EXISTING .gitmodules =========="
if [[ -f .gitmodules ]]; then
    cat .gitmodules
else
    echo "No .gitmodules file"
fi

echo
echo "========== EXISTING SUBMODULES =========="
git submodule status || true

echo
echo "========== IMPORT DIRECTORY GIT INDEX =========="
for name in omarchy omamobile linux-omamobile opentitan-earlgrey; do
    path="resources/opentitan-google-husky/imports/$name"
    echo
    echo "[$name]"
    git ls-files --stage -- "$path" | head -n 12
    echo "Git metadata:"
    find "$path" -maxdepth 2 \( -name .git -o -name .gitmodules \) -print
done

echo
echo "========== EXISTING RESOURCE OMAMOBILE =========="
if [[ -e resources/omamobile ]]; then
    echo "Path: $(realpath resources/omamobile)"
    echo "Git root: $(git -C resources/omamobile rev-parse --show-toplevel || true)"
    echo "Git dir: $(git -C resources/omamobile rev-parse --absolute-git-dir || true)"
    echo "Origin: $(git -C resources/omamobile remote get-url origin || true)"
    echo "HEAD: $(git -C resources/omamobile rev-parse HEAD || true)"
fi

echo
echo "========== REMOTE CONFIGURATION =========="
git remote -v

echo
echo "========== IMPORTED REPOSITORY IDENTIFIERS =========="
for name in omarchy omamobile linux-omamobile opentitan-earlgrey; do
    path="resources/opentitan-google-husky/imports/$name"
    echo
    echo "[$name]"
    find "$path" -maxdepth 3 -type f \
        \( -name .gitmodules -o -name .git -o -iname '*origin*' \
           -o -iname '*remote*' -o -iname '*manifest*' \) \
        -print 2>/dev/null | head -n 30
done

echo
echo "========== COMPLETE =========="
echo "No files modified."
