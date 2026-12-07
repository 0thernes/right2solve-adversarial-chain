#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Compile `paper/main.tex` with Tectonic, enforce zero undefined refs/citations and 0.00 pt hboxes,
freeze `dist/Donahue_2026_right2solve_adversarial_chain.pdf`, and build clean-room `dist/arxiv_submission.tar.gz`.
"""
from __future__ import annotations

import re
import shutil
import subprocess
import tarfile
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PAPER = ROOT / "paper"
BUILD = PAPER / "build"
DIST = ROOT / "dist"
DIST.mkdir(parents=True, exist_ok=True)
BUILD.mkdir(parents=True, exist_ok=True)

TECTONIC = shutil.which("tectonic") or str(Path.home() / ".local" / "bin" / "tectonic.exe")


def compile_dir(tex_path: Path, out_dir: Path) -> str:
    cmd = [
        TECTONIC,
        "-X",
        "compile",
        str(tex_path),
        "--outdir",
        str(out_dir),
        "--keep-intermediates",
        "--keep-logs",
    ]
    p = subprocess.run(cmd, cwd=str(tex_path.parent), capture_output=True, text=True)
    if p.returncode != 0:
        raise RuntimeError(f"Tectonic failed (rc={p.returncode}):\n{p.stdout}\n{p.stderr}")
    log_path = out_dir / "main.log"
    return log_path.read_text(encoding="utf-8", errors="replace") if log_path.exists() else (p.stdout + p.stderr)


def audit_log(log_txt: str) -> None:
    bad_patterns = [
        r"LaTeX Warning: Reference .* undefined",
        r"LaTeX Warning: Citation .* undefined",
        r"There were undefined references",
        r"Overfull \\hbox",
        r"Underfull \\hbox",
    ]
    issues = []
    for pat in bad_patterns:
        hits = re.findall(pat + r".*", log_txt)
        issues.extend(hits)
    if issues:
        raise AssertionError("LaTeX typography/reference issues detected:\n" + "\n".join(issues[:20]))


def main() -> None:
    log_txt = compile_dir(PAPER / "main.tex", BUILD)
    audit_log(log_txt)
    pdf_src = BUILD / "main.pdf"
    assert pdf_src.exists() and pdf_src.stat().st_size > 20_000
    pdf_dst = DIST / "Donahue_2026_right2solve_adversarial_chain.pdf"
    shutil.copy2(pdf_src, pdf_dst)
    print(f"[1/2] Tectonic compile + typography audit (0 undefined refs, 0.00 pt hboxes): PASS ({pdf_dst.stat().st_size:,} bytes)", flush=True)

    # Build clean-room arXiv tarball & test-compile in an isolated temp directory
    tar_path = DIST / "arxiv_submission.tar.gz"
    with tarfile.open(tar_path, "w:gz") as tf:
        tf.add(PAPER / "main.tex", arcname="main.tex")
        tf.add(PAPER / "references.bib", arcname="references.bib")
        for fig in sorted((PAPER / "figures").glob("*.pdf")):
            tf.add(fig, arcname=f"figures/{fig.name}")

    with tempfile.TemporaryDirectory() as tmp:
        tmp_p = Path(tmp)
        with tarfile.open(tar_path, "r:gz") as tf:
            tf.extractall(tmp_p, filter="data")
        clean_out = tmp_p / "out"
        clean_out.mkdir()
        clean_log = compile_dir(tmp_p / "main.tex", clean_out)
        audit_log(clean_log)
    print(f"[2/2] Clean-room arXiv tarball verified ({tar_path.stat().st_size:,} bytes): PASS", flush=True)


if __name__ == "__main__":
    main()
