#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Generate deterministic SHA-256 manifests (`CHECKSUMS.sha256` == `MANIFEST.sha256`)
over all tracked repository artifacts (Build Standard v1.2.0 B37).
"""
from __future__ import annotations

import hashlib
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SKIP = {"CHECKSUMS.sha256", "MANIFEST.sha256", "MANIFEST.sha256.tsq", "MANIFEST.sha256.tsr"}


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with p.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def main() -> None:
    p = subprocess.run(
        ["git", "ls-files", "-co", "--exclude-standard"],
        cwd=str(ROOT),
        capture_output=True,
        text=True,
        check=True,
    )
    rels = sorted(r.strip() for r in p.stdout.splitlines() if r.strip() and r.strip() not in SKIP)
    lines = []
    for rel in rels:
        fp = ROOT / rel
        if fp.is_file():
            lines.append(f"{sha256_file(fp)}  {rel}")
    body = "\n".join(lines) + "\n"
    (ROOT / "CHECKSUMS.sha256").write_text(body, encoding="utf-8", newline="\n")
    (ROOT / "MANIFEST.sha256").write_text(body, encoding="utf-8", newline="\n")
    print(f"Generated CHECKSUMS.sha256 == MANIFEST.sha256 ({len(lines)} files, sha256={hashlib.sha256(body.encode()).hexdigest()[:16]}...)")


if __name__ == "__main__":
    main()
