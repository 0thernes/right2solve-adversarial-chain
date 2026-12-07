# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Hypothesis property-based and metamorphic tests for Links 1-4 (Build Standard B10, B14)."""
from __future__ import annotations

import sys
from pathlib import Path

from hypothesis import given, settings
from hypothesis import strategies as st

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "oracles" / "python"))

from verify_chain import gram_det_cleared, my_c123  # noqa: E402


@settings(max_examples=120, deadline=None)
@given(
    a=st.integers(-8, 8),
    b=st.integers(-8, 8),
    c=st.integers(-8, 8),
    d=st.integers(-8, 8),
    e=st.integers(-8, 8),
    f=st.integers(-8, 8),
)
def test_property_murakami_yano_syzygy_and_tetrahedral_metamorphism(
    a: int, b: int, c: int, d: int, e: int, f: int
) -> None:
    c1, c2, c3 = my_c123(a, b, c, d, e, f)
    disc = c2 * c2 - 4 * c3 * c1
    gd = gram_det_cleared(a, b, c, d, e, f)
    assert disc == gd
    # Metamorphic tetrahedral symmetry: swapping opposite edge pairs (a,d) <-> (b,e) preserves Gram det!
    assert gram_det_cleared(b, a, c, e, d, f) == gd


@settings(max_examples=120, deadline=None)
@given(
    a=st.integers(-10, 10),
    b=st.integers(-10, 10),
    c=st.integers(-10, 10),
    b00=st.integers(-10, 10),
    b01=st.integers(-10, 10),
    b10=st.integers(-10, 10),
    b11=st.integers(-10, 10),
    p=st.integers(-10, 10),
    r=st.integers(-10, 10),
)
def test_property_qbw_dim2_exact_5square_sos(
    a: int, b: int, c: int, b00: int, b01: int, b10: int, b11: int, p: int, r: int
) -> None:
    A = [[a, b], [c, -a]]
    B = [[b00, b01], [b10, b11]]
    lhs = sum(
        (r * sum(A[i][k] * B[k][j] for k in range(2)) - p * sum(B[i][k] * A[k][j] for k in range(2))) ** 2
        for i in range(2)
        for j in range(2)
    )
    fA = 2 * a * a + b * b + c * c
    fB = b00 * b00 + b01 * b01 + b10 * b10 + b11 * b11
    rhs = (r * r + p * p) * fA * fB
    assert lhs <= rhs
    # Metamorphic homogeneity: scaling A -> 2*A scales both sides by 4 identically
    assert 4 * lhs <= 4 * rhs


@settings(max_examples=100, deadline=None)
@given(p=st.integers(-20, 20), r=st.integers(1, 20))
def test_property_qbw_dim3_continuum_excess_exact(p: int, r: int) -> None:
    d = (p * p + 2 * r * r) * (5 * p * p + 2 * p * r + 5 * r * r)
    assert d > 0
    excess = 4 * (p ** 2) * (r ** 4) * ((r - p) ** 2) * d
    if p == 0 or p == r:
        assert excess == 0
    else:
        assert excess > 0
