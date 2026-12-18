"""Offline exact checks for the inverse fourth-power kinetic limit.

Usage: python3 -I -B verify_pc1128.py [--stress]

Checks algebra and finite instances of estimates. The analytic limits, the
many-body convergence theorem used as input, and its application require the
mathematical argument. No trajectory simulation or network access is used.
"""
from argparse import ArgumentParser
from fractions import Fraction as Rat
from math import comb, factorial


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def product(a, b):
    """Multiply polynomials, lowest coefficient first."""
    p = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            p[i + j] += x * y
    return tuple(p)


def derivative(p):
    return tuple(i * p[i] for i in range(1, len(p)))


def scattering():
    # First derivative matching of the middle cutoff. The negative
    # derivative is a product of nonnegative factors throughout [0,1].
    sq = product((1, -1), (1, -1))
    chi = product(product(sq, (1, -1)), (1, 3))
    require(chi[0] == 1 and sum(chi) == 0, "cutoff endpoints")
    require(derivative(chi) == product((0, -12), sq), "cutoff derivative")
    require(derivative(chi)[0] == sum(derivative(chi)) == 0, "force matching")
    # In r Phi'' + 2 Phi', factor out 4 kappa r^-5.
    # The remainder is 3 chi - (1+eta) chi' in the transition region.
    term = product((1, 1), derivative(chi))
    rem = tuple(3 * a - b for a, b in zip(chi, term))
    positive = product((3, 18, 3), sq)
    require(rem == positive, "repulsiveness inequality")

    # Substitute y = t/sqrt(1+t^2) in the dimensionless impulse integral.
    primitive = (0, 1, 0, -Rat(1, 3))
    require(derivative(primitive) == (1, 0, -1), "impulse primitive")
    require(8 * 2 * sum(primitive) == Rat(32, 3), "impulse coefficient")

    # b = z g^h. Verify speed exponents in flux and deflection bound.
    h = -Rat(1, 2)
    require(1 + 2 * h == -2 - 4 * h == 0, "speed powers")
    lam = Rat(3, 5)
    tail = 1 - 4 * lam
    require(tail < -1 and -1 / (tail + 1) == Rat(5, 2), "angular tail")
    require(lam + lam / 2 == Rat(9, 10) < 1, "analytic radius cost")
    require((Rat(7, 6) + Rat(1, 2)) * lam == 1, "Gevrey endpoint")
    # The two factors in the apsidal integrand are sqrt(1-e)
    # and the weighted integral of (1+e y^2)^(-1/2).
    # Divide the first derivative of the angle at zero by pi.
    slope = -2 * (-Rat(1, 2) * Rat(1, 2) - Rat(1, 2) * Rat(1, 4))
    require(slope == Rat(3, 4) and 4 * slope == 3, "small-angle coefficient")
    require(-Rat(1, 4) - Rat(5, 4) - 1 == -Rat(5, 2), "solid-angle power")
    # Scaling x=R y, time=R s, mass-normalized density multiplied by R^3.
    require(3 + 1 == 2 * 3 - 2, "transport and collision rescaling")
    print("Scattering identities and exponents passed.")


def derivatives(limit):
    # Test the multidimensional Leibniz weights by tensorization from
    # one coordinate, and the translation of velocity derivatives by flow.
    r = Rat(2, 5)
    d = Rat(3, 5)
    t = Rat(1, 3)
    for n in range(1, limit + 1):
        require(n * r ** (n - 1) * (d - r) <= d**n - r**n,
                "radius loss for one derivative")
        weights = [Rat(comb(n, i), factorial(n)) for i in range(n + 1)]
        for i, w in enumerate(weights):
            require(w * factorial(i) * factorial(n - i) == 1, "Leibniz")
        require(sum(w * t**i for i, w in enumerate(weights))
                == (1 + t)**n / factorial(n), "free transport")
    print("Factorial weights through order", limit, "passed.")


def series(limit):
    # m collision vertices. The time integral cancels the factor m
    # from inverse gap, leaving 2/q^(m-1) per vertex before summation.
    catalan = [1]
    for m in range(1, limit + 1):
        q = 1 - Rat(1, 2 * m)
        p = q ** (m - 1)
        require(p >= 1 - Rat(m - 1, 2 * m) >= Rat(1, 2), "Bernoulli")
        require(1 / (m * (1 - q) * p) <= 4, "cost per collision")
        c = sum(catalan[i] * catalan[m - 1 - i] for i in range(m))
        require((m + 1) * c == comb(2 * m, m), "ordered tree count")
        require(c * 4**m <= 16**m, "majorant growth")
        catalan.append(c)
        # Consecutive squared ratios in the negative-part iteration
        # with the fixed exponential prefactor removed.
        require((m + 1)**m <= 3 * m**m, "factorial decay ratio")
    print("Ordered tree bounds through degree", limit, "passed.")


def counts(limit):
    # Exponent bookkeeping for the activity window and the initial tails.
    edge = Rat(7, 8)
    require(Rat(3, 2) - 2 * edge == -Rat(1, 4), "window concentration")
    require(edge - 1 + Rat(1, 16) < 0, "Gaussian weight for extra particles")
    # A tube of radius a along a path of length l is covered by at most
    # 1+l/a balls of radius 2a. With a=R/sqrt(mu), the two resulting
    # volume terms relative to a proposal ball of radius R are of orders
    # N/mu^(3/2) and N/(mu R) for total path length O(N).
    a_power = -Rat(1, 2)
    require(1 + 3 * a_power < 0 and 1 + 2 * a_power == 0, "tube powers")
    # For each possible count m, partition ordered k-tuples of distinct
    # labels by the set of slots occupied by particles from the first m.
    for n in range(1, limit + 1):
        # Square the length rescaling and use a rational test activity.
        mu = Rat(3 * n, 4)
        scale_squared = mu / n
        require(n * scale_squared / mu == 1, "exact kinetic scale")
        for m in range(n + 1):
            for k in range(min(n, 7) + 1):
                total = sum(comb(k, j) * falling(m, j) * falling(n - m, k - j)
                            for j in range(k + 1))
                require(total == falling(n, k), "sampling without replacement")
                require(n * (total - falling(m, k)) <= k * (n - m) * total,
                        "fraction of tuples with any extra label")
    print("Count and label checks through population", limit, "passed.")


def falling(n, k):
    return comb(n, k) * factorial(k)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--stress", action="store_true", help="increase finite bounds")
    args = parser.parse_args()
    scattering()
    derivatives(160 if args.stress else 24)
    series(2048 if args.stress else 96)
    counts(320 if args.stress else 32)
    print("All exact checks passed.")


if __name__ == "__main__":
    main()
