#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
# Fail if headline modules depend on axioms outside {propext, Quot.sound},
# or if a proof source contains sorry / admit / native_decide / a custom axiom.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/lean"
AXIOM_AUDIT_REF="v0.1.2"
AXIOM_AUDIT_SHA="46024e005996495c65ef609368e11ab39c4222e3"
WORKDIR="$(mktemp -d "${RUNNER_TEMP:-/tmp}/axiom-audit.XXXXXX")"
cleanup() { rm -rf "$WORKDIR"; }
trap cleanup EXIT
git clone --depth 1 --branch "$AXIOM_AUDIT_REF" https://github.com/leanprover-community/axiom-audit.git "$WORKDIR/axiom-audit"
got="$(git -C "$WORKDIR/axiom-audit" rev-parse HEAD)"
if [ "$got" != "$AXIOM_AUDIT_SHA" ]; then
  echo "axiom-audit $AXIOM_AUDIT_REF resolved to $got, expected $AXIOM_AUDIT_SHA" >&2
  exit 1
fi
cp lean-toolchain "$WORKDIR/axiom-audit/lean-toolchain"
( cd "$WORKDIR/axiom-audit" && lake build )
BIN="$WORKDIR/axiom-audit/.lake/build/bin/axiom-audit"
audit() {
  echo "axiom-audit $*"
  lake env "$BIN" --allow propext,Quot.sound "$@"
}
audit --root Right2SolveChain --modules Right2SolveChain
audit --root Solution --modules Solution
audit --root PalomarSolution --modules PalomarSolution
cd "$ROOT"
python3 scripts/lean_surface_audit.py
python3 scripts/audit_axioms.py --skip-build
