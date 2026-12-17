"""Exact certificates for Runde 31, Python 3.10+, standard library."""
from fractions import Fraction as F
from math import gcd


def require(test):
    if not test:
        raise ArithmeticError("certificate failed")


def affine(w):
    b = a = 0
    for v in w:
        b = 3*b + (1 << a)
        a += v
    return b, (1 << a)-3**len(w)


def log_bounds(x, n):
    # Positive atanh series. Enclose its argument on a short dyadic grid.
    z = (x-1)/(x+1)
    m = 1 << 96
    j = int(m*z)
    l, u = F(j, m), F(j+1, m)
    require(0 < l <= z <= u < 1)

    def partial(t):
        return sum(2*t**i/i for i in range(1, 2*n, 2))
    return partial(l), partial(u)+2*u**(2*n+1)/((2*n+1)*(1-u*u))


def odd_cap(x):
    return max(0, 2*((x+1)//2)-1)


def heights():
    for k, a in [(3, 5), (10, 16), (17, 27), (41, 65), (5055, 8012)]:
        w = tuple((j+1)*a//k-j*a//k for j in range(k))
        require(w[:2] == (1, 2))
        b, g = affine(w)
        rho = F(2**a, 3**k)
        hh = F(b, g)
        l, u = log_bounds(rho, 16)
        p, q = log_bounds(F(2), 32)

        def caps(lam, ln2):
            old = k/(3*lam)
            al = rho*(k/(2*ln2)+F(3*k, 1330)+665)/(3*lam)
            return tuple(odd_cap(h*(3*rho/2-1)/2)
                         for h in (old, min(old, hh), min(old, al), min(old, hh, al)))
        require(caps(l, p) == caps(u, q))
        print("B", k, a, gcd(k, a), caps(l, p), "direct", odd_cap((hh+1)/4))


if __name__ == "__main__":
    heights()

    # Triangle matrix for 12113 in signed variables A,B,C,D,E,F,H.
    # Last row enforces the shift-one sum.
    from itertools import combinations

    def det(mat):
        if not mat:
            return 1
        return sum((-1)**i*v*det([row[:i]+row[i+1:] for row in mat[1:]])
                   for i,v in enumerate(mat[0]) if v)

    matrix = [[2,2,0,0,-4,0,0],[0,2,4,0,-6,0,0],[0,0,10,0,0,-2,0],
              [0,0,6,2,0,0,-8],[2,0,0,2,0,0,-12],[2,2,10,2,0,0,0]]
    divisors = [1]
    for size in range(1,7):
        divisors.append(gcd(*(det([[matrix[i][j] for j in cols] for i in rows])
                          for rows in combinations(range(6),size)
                          for cols in combinations(range(7),size))))
    print("determinantal divisors",divisors)
