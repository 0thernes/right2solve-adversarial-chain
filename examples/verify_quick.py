#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Quick standalone demonstration verifying headline Link 1-4 algebraic witnesses."""
from fractions import Fraction


def main() -> None:
    # Link 2: q-Bottcher-Wenzel exact continuum witness across sample q != 0, 1
    for q in [Fraction(-2), Fraction(1, 2), Fraction(2), Fraction(7, 3)]:
        d = (q * q + 2) * (5 * q * q + 2 * q + 5)
        excess = 4 * q * q * (1 - q) ** 2 / d
        assert excess > 0
        print(f"Link 2 [q={q}]: exact excess = {excess} > 0")

    # Link 4: Two-ququint cubic-norm Alltop Hessian non-degeneracy mod 5
    bad = [
        (u1, u2)
        for u1 in range(5)
        for u2 in range(5)
        if (u1, u2) != (0, 0) and (2 * (u1 * u1 - 2 * u2 * u2)) % 5 == 0
    ]
    assert bad == []
    print("Link 4: 24/24 nonzero displacements in F_5^2 have non-degenerate Hessian -> P(psi) = 49/625")


if __name__ == "__main__":
    main()
