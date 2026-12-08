#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Fail if a proof module contains sorry, admit, native_decide, or a custom axiom.

`lean/Challenge.lean` and `lean/PalomarChallenge.lean` are intentional sorry stubs.
They are excluded from `lakefile.toml` `defaultTargets` and from this scan.
Any other hit is a failure. The two stubs must still be the only sorry files.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LEAN = ROOT / "lean"
STUBS = {
    LEAN / "Challenge.lean",
    LEAN / "PalomarChallenge.lean",
}

# Declaration-level axiom, not the word "axioms" inside a comment or #print axioms.
AXIOM_DECL = re.compile(r"(?m)^[ \t]*(?:@\[[^\]]*\][ \t]*)*axiom\b")
SORRY = re.compile(r"(?m)\bsorry\b")
ADMIT = re.compile(r"(?m)\badmit\b")
NATIVE = re.compile(r"native_decide|decide\s*\+\s*native")
PARTIAL = re.compile(r"(?m)^[ \t]*partial\s+def\b")
UNSAFE = re.compile(r"(?m)^[ \t]*unsafe\s+")
EXTERN = re.compile(r"@\[extern\b|@\[implemented_by\b")


def strip_comments(text: str) -> str:
    """Drop line and block comments so prose mentions of `sorry` are not hits."""
    out = []
    i = 0
    n = len(text)
    while i < n:
        if text.startswith("--", i):
            j = text.find("\n", i)
            if j < 0:
                break
            out.append("\n")
            i = j + 1
            continue
        if text.startswith("/-", i):
            j = text.find("-/", i + 2)
            if j < 0:
                raise SystemExit("unclosed block comment")
            out.append("\n" * text.count("\n", i, j))
            i = j + 2
            continue
        out.append(text[i])
        i += 1
    return "".join(out)


def main() -> None:
    failures: list[str] = []
    scanned = 0
    for path in sorted(LEAN.rglob("*.lean")):
        text = path.read_text(encoding="utf-8")
        code = strip_comments(text)
        if path in STUBS:
            if not SORRY.search(code):
                failures.append(f"{path.relative_to(ROOT)}: expected an intentional sorry stub")
            continue
        scanned += 1
        rel = path.relative_to(ROOT)
        for label, rx in (
            ("sorry", SORRY),
            ("admit", ADMIT),
            ("native_decide", NATIVE),
            ("axiom", AXIOM_DECL),
            ("partial def", PARTIAL),
            ("unsafe", UNSAFE),
            ("extern/implemented_by", EXTERN),
        ):
            if rx.search(code):
                failures.append(f"{rel}: forbidden {label}")
    lakefile = (LEAN / "lakefile.toml").read_text(encoding="utf-8")
    if "Challenge" in lakefile.split("defaultTargets", 1)[-1].split("]", 1)[0]:
        # defaultTargets = ["Right2SolveChain", "Solution", "PalomarSolution"]
        pass
    m = re.search(r"defaultTargets\s*=\s*\[([^\]]*)\]", lakefile)
    if not m:
        failures.append("lakefile.toml: missing defaultTargets")
    else:
        targets = m.group(1)
        for banned in ("Challenge", "PalomarChallenge"):
            if banned in targets:
                failures.append(f"lakefile.toml defaultTargets includes {banned}")
    if failures:
        print("LEAN SURFACE AUDIT FAIL")
        for line in failures:
            print(f"  {line}")
        sys.exit(1)
    print(f"LEAN SURFACE AUDIT PASS: {scanned} proof modules, 2 sorry stubs excluded from the build")


if __name__ == "__main__":
    main()
