"""Independent circuit checks for Signals and Systems, Sessions 7 and 8."""
from fractions import Fraction as F
from itertools import product
from math import exp, isclose


def compare(actual, expected):
    if actual != expected:
        raise ValueError(f"Expected {expected}, got {actual}")


def check_resistors():
    # Unit source. The load branch is in parallel with R2.
    for r1, r2, r3, r4 in product(map(F, [1, 2, 5, 10]), repeat=4):
        load = 1 / (1 / r2 + 1 / (r3 + r4))
        direct = load / (r1 + load) * r4 / (r3 + r4)
        thevenin = r2 * r4 / (r1 * r2 + (r1 + r2) * (r3 + r4))
        compare(direct, thevenin)
    # Three 1-ohm sources in parallel, with a fourth 1-ohm load.
    va = F(12 + 7 + 5, 4)
    norton = 24 * F(1, 3) / (F(1, 3) + 1)
    compare(va, norton)
    compare(norton, 6)


def check_switch():
    # At 0+, node A has equal resistances to 6 V, ground, and a 2 V capacitor.
    vc = F(4, 2)
    va = (6 + vc) / 3
    i1, i2, i3 = 6 - va, va, va - vc
    compare((i1, i2, i3), (F(10, 3), F(8, 3), F(2, 3)))
    compare(i1, i2 + i3)


def check_steps():
    # Compare superposition with an exact constant-input update per 10 ms.
    changes = [(0, 2), (100, -1), (300, -1)]
    for tau in (0.15, 1.5, 15.0):
        decay = exp(-0.01 / tau)
        output = 0.0
        for k in range(501):
            expected = sum(
                0.5 * delta * (1 - exp(-(k - edge) * 0.01 / tau))
                for edge, delta in changes if edge <= k
            )
            if not isclose(output, expected, abs_tol=2e-13, rel_tol=1e-12):
                raise ValueError(f"Response mismatch at sample {k}, tau={tau}")
            source = 2 if k < 100 else 1 if k < 300 else 0
            output = decay * output + (1 - decay) * source / 2


if __name__ == "__main__":
    check_resistors()
    check_switch()
    check_steps()
    print("Passed 256 divider cases, Norton and switching checks, and 1,503 RC samples.")
