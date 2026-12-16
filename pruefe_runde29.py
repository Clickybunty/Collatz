"""Exact finite checks for Runde 29. No floating point or outside data."""
from fractions import Fraction as F


def check(ok, *data):
    if not ok:
        raise ArithmeticError(data)


def log_bounds(n, terms=100):
    t = F(n-1, n+1)
    lo = 2*sum(t**(2*i+1)/(2*i+1) for i in range(terms))
    return lo, lo + 2*t**(2*terms+1)/((2*terms+1)*(1-t*t))


def certificate():
    a, b = log_bounds(2)
    c, d = log_bounds(3)
    check(F(2, 3) < a < b < F(7, 10) and 1 < c < d < F(11, 10))
    check(F(7, 5)*30**5*23*b*d < 10**9)
    check(2*10**13 < 2**45 and 45*b < 32)
    lo, hi = c/b, d/a
    for j in range(14, 26):
        p, q = ((lo + hi)/2).limit_denominator(10**j).as_integer_ratio()
        if 10**13 < q and hi < F(p, q) < lo + F(1, q*q):
            break
    if F(p, q) <= hi:
        raise ArithmeticError("need upper convergent")
    check(10**13 < q <= 10**25 and hi < F(p, q) < lo + F(1, q*q))
    check(2*10**38 < 3**81)
    check(F(p, q).denominator == q)
    check(F(1539, 971).denominator == 971)
    check(hi < F(1539, 971) < lo + F(1, 500*971))
    print("upper p, Q:", p, q)


def small_minima():
    # A finite descent witness for every eligible minimum below 400.
    steps = []
    for n in range(7, 400, 4):
        if n % 3 == 0:
            continue
        x = n
        for t in range(1, 101):
            y = 3*x+1
            x = y//(y & -y)
            if x < n:
                steps.append(t)
                break
        check(x < n, n)
    print("descent witnesses, longest:", len(steps), max(steps))
    check(len(steps) == 66 and max(steps) == 35)


def bounds():
    # Rational cross-checks for the two branches of P2.
    def update(r, k, w):
        return 2+w*(r*r/F(k)+r/1200)

    check(F(22, 9)**3 < 4**2)
    check(1/(1-F(1606, 3603)) < F("1.81"))
    check(update(F(4), 100, 2) < F("2.33"))
    check(F("2.05")**2*F("1.81") < 8)
    check(1/(1-2*F("2.33")/60) < F("1.09"))
    check(F("2.33")**2*F("1.09") < 8)
    check(update(F("2.33"), 100, 1) < F("2.06"))
    check(F("1.15")*803/1201 < F("0.45")+F(1, 3))
    check(F("2.06")**2*F("1.15")/4 < F("1.23"))
    check(4/(F("2.06")*F("1.15")) > F("1.68"))
    check(F(1200, 1101) < F("1.09"))
    check(update(F(4), 41, 2) < F("2.79"))
    check(update(F("2.79"), 41, 2) < F("2.39"))
    check(F("2.39")**2*F("1.09") < 8)
    check(update(F("2.39"), 41, 1) < F("2.15"))
    for r, rho in [(F("2.06"), F("1.15")), (F("2.15"), F("1.09"))]:
        check(1+r*(rho*r-1) < 4)
    check(16**6 < 3**5*7**6)


def short_check():
    # Independent small table, no iterative rounding or bit_length.
    table = {}
    for k in range(5, 100):
        d, e = 3**k, 1
        while e <= d:
            e *= 2
        u = (k*e-1)//(3*(e-d))
        if k <= 7 or u >= 400:
            table[k] = u
    print("short table:", table)
    check(table == {5: 32, 6: 6, 7: 5, 41: 1199, 70: 651, 82: 1205,
                    87: 401, 94: 3357, 99: 553})
    check(115*3357 < 200*3**7)
    check(106*500*971 < 400*3**11)


def finite():
    counts = [0]*3
    for k in range(5, 10001):
        D = 3**k
        A = D.bit_length()
        E = 1 << A
        # N < k E / (3 G).  E is the smallest admissible power of 2.
        if k*E <= 1200*(E-D):
            counts[0] += 1
            continue
        check(k >= 8)
        # Exact safe upper bounds rounded UP to multiples of 1/100000.
        scale = 100000
        rho = F((scale*E+D-1)//D, scale)
        U = (k*E-1)//(3*(E-D))
        R = F(4)
        weight = 2
        for _ in range(6):
            if R*R*rho < 8:
                weight = 1
            f = 2+weight*(R*R/k+R/1200)
            R = min(R, F(-(-scale*f//1), scale))
        z = 1+R*(weight*R*rho-1)
        b = 1
        while 2*3**b <= (R-1)*U:
            b += 1
        check(k > (2+z//1)*(b+1), k, A, U, R, rho, z, b)
        counts[weight] += 1
    print("eliminated by minimum, half weight, full weight:", counts[:3])
    check(counts == [331, 9583, 82])


if __name__ == "__main__":
    certificate()
    small_minima()
    bounds()
    short_check()
    finite()
