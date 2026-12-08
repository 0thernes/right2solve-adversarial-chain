# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
# One-word task runner for right2solve-adversarial-chain (Build Standard v1.2.0)

set shell := ["pwsh", "-NoProfile", "-Command"]

default:
  @just --list

lean:
  python scripts/verify_lean_six_kernels.py

axioms:
  python scripts/audit_axioms.py

refutations:
  python scripts/build_refutation_catalog.py
  python scripts/headline_numbers.py

oracles:
  python scripts/run_polyglot_oracles.py

quantum:
  python scripts/run_quantum_stack.py

test:
  pytest -q

paper:
  python scripts/generate_figures.py
  python scripts/compile_paper.py

audit:
  pwsh -NoProfile -File scripts/Audit-Repo.ps1 -Path .
  python scripts/check_readme_axioms.py
  python scripts/harden_3x1000.py

# Report-only static analysis, sanitizers, fuzzing, and bounded model checking targets (Build Standard v1.2.0 B15-B18, B23, B25)
lint:
  ruff check scripts tests examples || true
  cargo clippy --manifest-path oracles/rust/Cargo.toml -- -D warnings || true

sanitize:
  clang -std=c11 -Wall -Wextra -fsanitize=address,undefined -O1 oracles/c_asm/fuzz_chain.c -DSTANDALONE_SMOKE -o oracles/c_asm/fuzz_smoke || gcc -std=c11 -Wall -Wextra -O2 oracles/c_asm/fuzz_chain.c -DSTANDALONE_SMOKE -o oracles/c_asm/fuzz_smoke

fuzz:
  clang -std=c11 -g -O1 -fsanitize=fuzzer,address,undefined oracles/c_asm/fuzz_chain.c -o oracles/c_asm/fuzz_chain

tla:
  @echo "TLA+ governance specification: docs/formal/ProposalVote.tla (check with tlc / apalache-mc)"

kani:
  cargo kani --manifest-path oracles/rust/Cargo.toml

reproduce:
  python scripts/verify_all.py

all: reproduce
