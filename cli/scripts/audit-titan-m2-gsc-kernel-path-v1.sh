#!/usr/bin/env bash
set -Eeuo pipefail
umask 077

ROOT="$HOME/zuma-husky-virtual-hardware-lab"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="$ROOT/manifests/titan-m2-gsc-kernel-v1-$STAMP"
LOG="$ROOT/cli/log/titan-m2-gsc-kernel-v1-$STAMP.log"

mkdir -p "$ROOT/cli/log" "$OUT"

exec > >(tee -a "$LOG") 2>&1

fail() {
    echo "ERROR: $*" >&2
    exit 1
}

echo "Titan M2 / GSC kernel interface audit"
echo "Timestamp: $STAMP"
echo "Repository: $ROOT"
echo "Output: $OUT"
echo "Mode: READ-ONLY source audit"
echo "No builds, commits, pushes, flashing, rebooting, or device access."

[[ -d "$ROOT/.git" || -f "$ROOT/.git" ]] || fail "Project Git repository not found"
command -v git >/dev/null 2>&1 || fail "git is required"
command -v python3 >/dev/null 2>&1 || fail "python3 is required"
command -v sha256sum >/dev/null 2>&1 || fail "sha256sum is required"

TOP="$(git -C "$ROOT" rev-parse --show-toplevel)"
[[ "$TOP" == "$ROOT" ]] || fail "Unexpected Git root: $TOP"

export AUDIT_ROOT="$ROOT"
export AUDIT_OUT="$OUT"

python3 <<'PY'
import csv
import hashlib
import os
import re
import subprocess
from pathlib import Path

root = Path(os.environ["AUDIT_ROOT"])
out = Path(os.environ["AUDIT_OUT"])

# Canonical repositories and tracked imported copies.
scan_roots = [
    ("linux-omamobile-submodule", root / "resources/linux-omamobile"),
    ("linux-omamobile-import", root / "resources/opentitan-google-husky/imports/linux-omamobile"),
    ("omamobile-submodule", root / "resources/omamobile"),
    ("omamobile-import", root / "resources/opentitan-google-husky/imports/omamobile"),
]

patterns = [
    ("GSC_IOCTL_EXACT", re.compile(rb"GSC_IOC_GSA_NOS_CALL", re.I)),
    ("GSA_NOS_CALL", re.compile(rb"GSA_NOS_CALL", re.I)),
    ("GSA_NOS_CALL_LOWER", re.compile(rb"gsa_nos_call", re.I)),
    ("GSC_IOCTL", re.compile(rb"GSC_IOC", re.I)),
    ("GSC_DEVICE", re.compile(rb"/dev/gsc0|gsc0", re.I)),
    ("GSC_IOCTL_HANDLER", re.compile(rb"gsc_ioctl|gsc.*ioctl|ioctl.*gsc", re.I)),
    ("GSC_NOS", re.compile(rb"gsc_nos|nos_call", re.I)),
    ("GSC_DRIVER", re.compile(rb"gsc_dev|gsc_driver|gsc_device", re.I)),
]

skip_dirs = {
    ".git", ".repo", "node_modules", "target", "build", "out",
    "dist", ".cache", "__pycache__", ".venv", "venv",
}

max_file_size = 2 * 1024 * 1024
records = []
repo_records = []
missing_roots = []
visited_files = 0
binary_skips = 0
large_skips = 0
read_errors = []

def git_info(path):
    try:
        top = subprocess.check_output(
            ["git", "-C", str(path), "rev-parse", "--show-toplevel"],
            stderr=subprocess.DEVNULL, text=True
        ).strip()
        head = subprocess.check_output(
            ["git", "-C", str(path), "rev-parse", "HEAD"],
            stderr=subprocess.DEVNULL, text=True
        ).strip()
        branch = subprocess.check_output(
            ["git", "-C", str(path), "branch", "--show-current"],
            stderr=subprocess.DEVNULL, text=True
        ).strip()
        status = subprocess.check_output(
            ["git", "-C", str(path), "status", "--short"],
            stderr=subprocess.DEVNULL, text=True
        ).strip()
        return top, head, branch, status
    except Exception:
        return "", "", "", ""

for label, path in scan_roots:
    if not path.is_dir():
        missing_roots.append((label, str(path)))
        repo_records.append({
            "label": label, "path": str(path), "exists": "NO",
            "git_root": "", "head": "", "branch": "", "status": ""
        })
        continue

    git_root, head, branch, status = git_info(path)
    repo_records.append({
        "label": label, "path": str(path), "exists": "YES",
        "git_root": git_root, "head": head, "branch": branch,
        "status": status or "CLEAN"
    })

    for base, dirs, files in os.walk(path, followlinks=False):
        dirs[:] = [
            d for d in dirs
            if d not in skip_dirs and not (Path(base) / d).is_symlink()
        ]

        for name in files:
            file_path = Path(base) / name
            try:
                if file_path.is_symlink():
                    continue
                size = file_path.stat().st_size
                if size > max_file_size:
                    large_skips += 1
                    continue
                data = file_path.read_bytes()
                if b"\x00" in data:
                    binary_skips += 1
                    continue
                visited_files += 1
            except Exception as exc:
                read_errors.append((str(file_path), str(exc)))
                continue

            found = []
            for pattern_name, regex in patterns:
                for match in regex.finditer(data):
                    line_no = data.count(b"\n", 0, match.start()) + 1
                    line_start = data.rfind(b"\n", 0, match.start()) + 1
                    line_end = data.find(b"\n", match.start())
                    if line_end < 0:
                        line_end = len(data)
                    excerpt = data[line_start:line_end].decode(
                        "utf-8", errors="replace"
                    ).strip()
                    found.append((pattern_name, line_no, excerpt[:500]))

            if found:
                digest = hashlib.sha256(data).hexdigest()
                relative = str(file_path.relative_to(root))
                for pattern_name, line_no, excerpt in found:
                    records.append({
                        "root_label": label,
                        "file": relative,
                        "line": line_no,
                        "pattern": pattern_name,
                        "sha256": digest,
                        "excerpt": excerpt,
                    })

# Stable, deterministic output order.
records.sort(key=lambda x: (x["root_label"], x["file"], x["line"], x["pattern"]))

csv_path = out / "source-matches.csv"
with csv_path.open("w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(
        f,
        fieldnames=[
            "root_label", "file", "line", "pattern", "sha256", "excerpt"
        ],
    )
    writer.writeheader()
    writer.writerows(records)

repo_path = out / "repository-baseline.txt"
with repo_path.open("w", encoding="utf-8") as f:
    f.write("TITAN_M2_GSC_KERNEL_REPOSITORY_BASELINE_V1\n\n")
    for item in repo_records:
        f.write(f"[{item['label']}]\n")
        for key in ("path", "exists", "git_root", "head", "branch", "status"):
            f.write(f"{key}: {item[key]}\n")
        f.write("\n")

report_path = out / "REPORT.md"
with report_path.open("w", encoding="utf-8") as f:
    f.write("# Titan M2 / GSC kernel interface audit\n\n")
    f.write(f"- Generated: {out.name}\n")
    f.write("- Mode: read-only source inspection\n")
    f.write("- Reference ioctl: `GSC_IOC_GSA_NOS_CALL`\n")
    f.write("- Reference device: `/dev/gsc0`\n\n")

    f.write("## Scan scope\n\n")
    for item in repo_records:
        f.write(f"### {item['label']}\n\n")
        f.write(f"- Path: `{item['path']}`\n")
        f.write(f"- Exists: **{item['exists']}**\n")
        if item["exists"] == "YES":
            f.write(f"- Git root: `{item['git_root'] or 'not detected'}`\n")
            f.write(f"- HEAD: `{item['head'] or 'not detected'}`\n")
            f.write(f"- Branch: `{item['branch'] or '(detached or unavailable)'}`\n")
            f.write(f"- Status: `{item['status']}`\n")
        f.write("\n")

    f.write("## Scan statistics\n\n")
    f.write(f"- Text files inspected: {visited_files}\n")
    f.write(f"- Files with matching lines: {len(set(r['file'] for r in records))}\n")
    f.write(f"- Matching records: {len(records)}\n")
    f.write(f"- Binary files skipped: {binary_skips}\n")
    f.write(f"- Files over size limit skipped: {large_skips}\n")
    f.write(f"- Read errors: {len(read_errors)}\n\n")

    f.write("## Match counts\n\n")
    counts = {}
    for r in records:
        counts[r["pattern"]] = counts.get(r["pattern"], 0) + 1
    if counts:
        for key, count in sorted(counts.items()):
            f.write(f"- `{key}`: {count}\n")
    else:
        f.write("- No matching source lines found in the scanned roots.\n")

    f.write("\n## High-value candidate files\n\n")
    unique_files = sorted(set(r["file"] for r in records))
    if unique_files:
        for filename in unique_files:
            f.write(f"- `{filename}`\n")
    else:
        f.write("- None identified.\n")

    f.write("\n## Initial interpretation\n\n")
    exact = [
        r for r in records
        if r["pattern"] in {"GSC_IOCTL_EXACT", "GSA_NOS_CALL", "GSA_NOS_CALL_LOWER"}
    ]
    if exact:
        f.write(
            "The scan found exact or near-exact NOS-call references. "
            "These are candidate source locations, not yet proof of a complete "
            "kernel execution path. Inspect the matching definitions, ioctl "
            "numbers, handler registration, device node creation, and buffer "
            "copy semantics before classifying the interface as implemented.\n"
        )
    else:
        f.write(
            "No exact NOS-call symbol was found in the scanned roots. "
            "This does not prove the driver is absent: the implementation may "
            "be in another repository, use a different symbol name, or reside "
            "in a separately imported kernel tree. Do not infer implementation "
            "from the Rust caller alone.\n"
        )

    f.write("\n## Required trace points\n\n")
    for item in [
        "UAPI definition of `GSC_IOC_GSA_NOS_CALL` and its numeric ioctl encoding.",
        "Kernel ioctl handler and the file_operations or equivalent registration.",
        "Registration and lifetime of `/dev/gsc0` (miscdevice, cdev, or other mechanism).",
        "Request descriptor layout, field widths, alignment, and compat-ioctl behavior.",
        "User/kernel buffer ownership and copy_from_user/copy_to_user semantics.",
        "GSC or Trusty transport call path, locking, timeout, and error propagation.",
        "Kernel response length validation and applet status propagation.",
        "Device-tree, Kconfig, and Makefile integration for the driver.",
        "Whether the local Husky/Zuma kernel tree contains this implementation or only the client UAPI.",
    ]:
        f.write(f"- [ ] {item}\n")

    f.write("\n## Limitations\n\n")
    f.write(
        "This is lexical source discovery. It does not prove compilation, "
        "linkage, runtime device registration, ioctl success, Titan M2 "
        "firmware behavior, or physical hardware equivalence. The scan is "
        "limited to the four repository roots listed above and skips binary "
        "files and files larger than 2 MiB.\n"
    )

    f.write("\n## Safety\n\n")
    f.write(
        "No source files were changed. No build, test, device access, "
        "flash, reboot, wipe, commit, or push was performed.\n"
    )

errors_path = out / "read-errors.txt"
with errors_path.open("w", encoding="utf-8") as f:
    for path, error in read_errors:
        f.write(f"{path}: {error}\n")

print(f"TEXT_FILES_INSPECTED: {visited_files}")
print(f"MATCHING_RECORDS: {len(records)}")
print(f"MATCHING_FILES: {len(set(r['file'] for r in records))}")
print(f"BINARY_SKIPS: {binary_skips}")
print(f"LARGE_FILE_SKIPS: {large_skips}")
print(f"READ_ERRORS: {len(read_errors)}")
print(f"REPORT: {report_path}")
print(f"CSV: {csv_path}")
print(f"BASELINE: {repo_path}")
PY

echo
echo "Output checksums:"
sha256sum "$OUT/REPORT.md" \
          "$OUT/source-matches.csv" \
          "$OUT/repository-baseline.txt" \
          "$OUT/read-errors.txt"

echo
echo "Git status:"
git -C "$ROOT" status --short -- \
    "manifests/$(basename "$OUT")"

echo
echo "RESULT: GSC kernel source discovery completed."
echo "Interpretation remains source-level only; inspect candidate matches before claiming a driver path."
echo "No imported source trees or submodules modified."
echo "No builds, tests, device access, commits, pushes, flashing, rebooting, or wipes."
echo "OUTPUT: $OUT"
echo "LOG: $LOG"
