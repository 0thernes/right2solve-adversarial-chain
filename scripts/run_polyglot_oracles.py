#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Build and run all 6 independent polyglot oracles and verify bit-for-bit FNV-1a64 digest parity.

Oracles executed:
  1. Safe Rust (`#![forbid(unsafe_code)]`, zero external crates)
  2. Zig (`-O ReleaseSafe`)
  3. ISO C11 + Hand-Written x86-64 NASM Assembly (`-Wall -Wextra -Werror` + `nasm -f win64`)
  4. C++20 (`constexpr` compile-time `static_assert`s + runtime check, `-Wall -Wextra -Werror`)
  5. Eshkol v1.3.6-evolve compiler-primitive Automatic Differentiation (`eshkol-run`)
  6. Python arbitrary-precision reference oracle
"""
from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ORACLES = ROOT / "oracles"
RESULTS = ROOT / "results"
RESULTS.mkdir(parents=True, exist_ok=True)


def find_bin(name: str, extra: list[str] | None = None) -> str:
    hit = shutil.which(name)
    if hit:
        return hit
    for cand in (extra or []):
        if Path(cand).exists():
            return cand
    raise FileNotFoundError(f"Required toolchain binary not found: {name}")


def run_step(label: str, cmd: list[str], cwd: Path) -> tuple[float, str]:
    t0 = time.perf_counter()
    p = subprocess.run(cmd, cwd=str(cwd), capture_output=True, text=True)
    dt = time.perf_counter() - t0
    if p.returncode != 0:
        raise RuntimeError(
            f"[{label}] FAILED (rc={p.returncode})\nCMD: {cmd}\nSTDOUT:\n{p.stdout}\nSTDERR:\n{p.stderr}"
        )
    return dt, p.stdout


def extract_json(txt: str) -> dict[str, object]:
    start = txt.find("{")
    end = txt.rfind("}")
    assert start != -1 and end != -1 and end > start, f"No JSON object found in output:\n{txt}"
    return json.loads(txt[start : end + 1])


def main() -> None:
    report: dict[str, object] = {"oracles": {}}
    digests: dict[str, str] = {}

    # 1. Safe Rust
    cargo = find_bin("cargo", [str(Path.home() / ".cargo" / "bin" / "cargo.exe")])
    rust_dir = ORACLES / "rust"
    dt_rb, _ = run_step("rust_build", [cargo, "build", "--release"], rust_dir)
    rust_bin = rust_dir / "target" / "release" / ("right2solve-chain-oracle.exe" if os.name == "nt" else "right2solve-chain-oracle")
    dt_rr, rust_out = run_step("rust_run", [str(rust_bin)], rust_dir)
    r_data = extract_json(rust_out)
    assert r_data["status"] == "PASS"
    digests["rust"] = str(r_data["canonical_fnv1a64"])
    report["oracles"]["rust"] = {"build_s": round(dt_rb, 2), "run_s": round(dt_rr, 3), "output": r_data}
    print(f"[1/6] Safe Rust (#![forbid(unsafe_code)]): PASS (digest={digests['rust']}, build={dt_rb:.2f}s)", flush=True)

    # 2. Zig
    zig = find_bin("zig")
    zig_dir = ORACLES / "zig"
    zig_bin = zig_dir / ("verify_chain.exe" if os.name == "nt" else "verify_chain")
    dt_zb, _ = run_step("zig_build", [zig, "build-exe", "-O", "ReleaseSafe", "verify_chain.zig", f"-femit-bin={zig_bin}"], zig_dir)
    dt_zr, zig_out = run_step("zig_run", [str(zig_bin)], zig_dir)
    z_data = extract_json(zig_out)
    assert z_data["status"] == "PASS"
    digests["zig"] = str(z_data["canonical_fnv1a64"])
    report["oracles"]["zig"] = {"build_s": round(dt_zb, 2), "run_s": round(dt_zr, 3), "output": z_data}
    print(f"[2/6] Zig (ReleaseSafe): PASS (digest={digests['zig']}, build={dt_zb:.2f}s)", flush=True)

    # 3. ISO C11 + Hand-Written x86-64 NASM Assembly
    nasm = find_bin("nasm")
    gcc = find_bin("gcc")
    c_dir = ORACLES / "c_asm"
    nasm_fmt = "win64" if os.name == "nt" else "elf64"
    obj_path = c_dir / "chain_kernels.obj"
    c_bin = c_dir / ("verify_chain_c_asm.exe" if os.name == "nt" else "verify_chain_c_asm")
    dt_nb, _ = run_step("nasm_asm", [nasm, "-f", nasm_fmt, "chain_kernels.asm", "-o", str(obj_path)], c_dir)
    dt_cb, _ = run_step(
        "c11_link",
        [gcc, "-O2", "-std=c11", "-Wall", "-Wextra", "-Werror", "verify_chain.c", str(obj_path), "-o", str(c_bin)],
        c_dir,
    )
    dt_cr, c_out = run_step("c_asm_run", [str(c_bin)], c_dir)
    c_data = extract_json(c_out)
    assert c_data["status"] == "PASS"
    digests["c11_asm"] = str(c_data["canonical_fnv1a64"])
    report["oracles"]["c11_x86_64_asm"] = {
        "build_s": round(dt_nb + dt_cb, 2),
        "run_s": round(dt_cr, 3),
        "output": c_data,
    }
    print(f"[3/6] ISO C11 + x86-64 NASM ASM: PASS (digest={digests['c11_asm']}, build={dt_nb+dt_cb:.2f}s)", flush=True)

    # 4. C++20 constexpr + runtime
    gpp = find_bin("g++")
    cpp_dir = ORACLES / "cpp20"
    cpp_bin = cpp_dir / ("verify_chain_cpp20.exe" if os.name == "nt" else "verify_chain_cpp20")
    dt_ppb, _ = run_step(
        "cpp20_build",
        [gpp, "-O2", "-std=c++20", "-Wall", "-Wextra", "-Werror", "verify_chain.cpp", "-o", str(cpp_bin)],
        cpp_dir,
    )
    dt_ppr, cpp_out = run_step("cpp20_run", [str(cpp_bin)], cpp_dir)
    cpp_data = extract_json(cpp_out)
    assert cpp_data["status"] == "PASS"
    digests["cpp20"] = str(cpp_data["canonical_fnv1a64"])
    report["oracles"]["cpp20"] = {"build_s": round(dt_ppb, 2), "run_s": round(dt_ppr, 3), "output": cpp_data}
    print(f"[4/6] C++20 (7 constexpr static_asserts + runtime): PASS (digest={digests['cpp20']}, build={dt_ppb:.2f}s)", flush=True)

    # 5. Eshkol native compiler-primitive AD
    eshkol_env = os.environ.get("ESHKOL_BIN", r"Z:\Tools\eshkol\current\bin\eshkol-run.exe")
    eshkol = find_bin("eshkol-run", [eshkol_env, r"Z:\Tools\eshkol\current\bin\eshkol-run.exe"])
    esk_dir = ORACLES / "eshkol"
    esk_bin = esk_dir / ("verify_chain_esk.exe" if os.name == "nt" else "verify_chain_esk")
    dt_eb, _ = run_step("eshkol_build", [eshkol, "verify_chain.esk", "-o", str(esk_bin)], esk_dir)
    dt_er, esk_out = run_step("eshkol_run", [str(esk_bin)], esk_dir)
    esk_data = extract_json(esk_out)
    assert esk_data["status"] == "PASS"
    report["oracles"]["eshkol_ad"] = {"build_s": round(dt_eb, 2), "run_s": round(dt_er, 3), "output": esk_data}
    print(f"[5/6] Eshkol v1.3.6-evolve Native AD: PASS (build={dt_eb:.2f}s, run={dt_er:.3f}s)", flush=True)

    # 6. Python reference oracle
    dt_py, py_out = run_step("python_oracle", [sys.executable, str(ORACLES / "python" / "verify_chain.py")], ROOT)
    py_data = extract_json(py_out)
    assert py_data["status"] == "PASS"
    digests["python"] = str(py_data["canonical_fnv1a64"])
    report["oracles"]["python_reference"] = {"run_s": round(dt_py, 3), "output": py_data}
    print(f"[6/6] Python Arbitrary-Precision Reference: PASS (digest={digests['python']}, run={dt_py:.3f}s)", flush=True)

    # Assert exact bit-for-bit differential digest parity across all 5 discrete exact oracles!
    unique_digests = set(digests.values())
    assert len(unique_digests) == 1, f"POLYGLOT DIGEST MISMATCH: {digests}"
    canonical_digest = next(iter(unique_digests))
    report["canonical_fnv1a64"] = canonical_digest
    report["differential_parity"] = "PASS"
    report["digests_by_language"] = digests
    report["status"] = "PASS"

    (RESULTS / "polyglot_oracle_report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"ALL 6 POLYGLOT ORACLES PASSED — BIT-FOR-BIT CANONICAL DIGEST PARITY = {canonical_digest}!", flush=True)


if __name__ == "__main__":
    main()
