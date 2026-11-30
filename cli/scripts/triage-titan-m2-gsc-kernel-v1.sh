#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
OUT="$ROOT/manifests/titan-m2-gsc-kernel-v1-20261130-050151"
CSV="$OUT/source-matches.csv"

[[ -f "$CSV" ]] || {
    echo "ERROR: Missing audit CSV: $CSV" >&2
    exit 1
}

echo "Titan M2 / GSC kernel match triage"
echo "Input: $CSV"
echo "Mode: READ-ONLY; no source changes or repository scans"
echo

python3 - "$CSV" <<'PY'
import csv
import sys
from collections import Counter, defaultdict

path = sys.argv[1]

with open(path, newline="", encoding="utf-8") as f:
    rows = list(csv.DictReader(f))

print("=== TOTALS ===")
print(f"Matching records: {len(rows)}")
print(f"Unique files: {len(set(r['file'] for r in rows))}")
print()

print("=== COUNTS BY REPOSITORY ===")
for key, count in sorted(Counter(r["root_label"] for r in rows).items()):
    print(f"{count:4}  {key}")
print()

print("=== COUNTS BY PATTERN ===")
for key, count in sorted(Counter(r["pattern"] for r in rows).items()):
    print(f"{count:4}  {key}")
print()

print("=== EXACT / NEAR-EXACT NOS SYMBOL MATCHES ===")
exact_names = {
    "GSC_IOCTL_EXACT",
    "GSA_NOS_CALL",
    "GSA_NOS_CALL_LOWER",
}
exact = [r for r in rows if r["pattern"] in exact_names]

if not exact:
    print("No exact or near-exact NOS-call symbol matches.")
else:
    for r in exact:
        print(
            f"\n[{r['root_label']}] {r['file']}:{r['line']}"
            f"\n  pattern: {r['pattern']}"
            f"\n  sha256:  {r['sha256']}"
            f"\n  source:  {r['excerpt']}"
        )

print("\n=== TOP MATCHING FILES ===")
by_file = defaultdict(list)
for r in rows:
    by_file[(r["root_label"], r["file"])].append(r)

ranked = sorted(
    by_file.items(),
    key=lambda item: (
        -len(item[1]),
        item[0][0],
        item[0][1],
    ),
)

for (root, filename), matches in ranked[:60]:
    patterns = ",".join(sorted({r["pattern"] for r in matches}))
    print(f"{len(matches):3}  [{root}] {filename}  ({patterns})")

print("\n=== DRIVER / UAPI CANDIDATE PATHS ===")
terms = (
    "drivers/",
    "include/uapi/",
    "include/linux/",
    "Documentation/",
    "Kconfig",
    "Makefile",
)

candidates = [
    (root, filename, matches)
    for (root, filename), matches in ranked
    if any(term.lower() in filename.lower() for term in terms)
]

if not candidates:
    print("No obvious driver/UAPI/documentation paths among matching files.")
else:
    for root, filename, matches in candidates:
        print(f"[{root}] {filename} ({len(matches)} records)")

print("\n=== TRIAGE LIMITATIONS ===")
print("- Symbol matches are discovery evidence, not proof of implementation.")
print("- Duplicate imported and canonical copies must be distinguished.")
print("- Handler registration, device creation, and buffer semantics remain to be verified.")
PY

echo
echo "Triage complete. No source files changed."
