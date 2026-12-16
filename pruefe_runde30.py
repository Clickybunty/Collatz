"""Finite witnesses for Runde 30. Run without external packages."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd


def require(condition):
    if not condition:
        raise ArithmeticError("certificate mismatch")


def inspect(word, shift, hits, maxima, expected):
    w = tuple(map(int, word))
    k = len(w)
    D = 2**sum(w)-3**k
    # Compute rotations independently by the affine recurrence.
    x = []
    for i in range(k):
        a, b = 0, 0
        for depth in w[i:]+w[:i]:
            b = 3*b+2**a
            a += depth
        x.append(b)
    require(min(x) == x[0] > D > 0 and len(set(x)) == k)
    require(all((x[(i+1) % k] << w[i]) == 3*x[i]+D for i in range(k)))
    t = x.index(max(x))
    profile = [sum((w+w)[t:t+j])-sum(w[:j]) for j in range(k)]
    require(sum(d >= 2 for d in profile) == hits)
    W = Fraction(max(x)-min(x), D)
    print(word, x, D, W, profile)
    multi = 0
    for length in range(k):
        for pat, count in Counter((w+w)[i:i+length] for i in range(k)).items():
            n = count-1
            base = max(3**j*2**sum(pat[j:]) for j in range(length+1))
            multi = max(multi, 2*(3*(n//2)+n%2)*base)
    print("M02 maximum", multi)
    if k == 10:
        require(multi <= W)
    for s in range(1, k):
        g = gcd(k, s)
        cols, caps, covered = [], [], []
        for b in range(k):
            if w[b-1] == w[(b+s-1) % k]:
                continue
            end = b
            while w[end % k] == w[(end+s) % k]:
                end += 1
            m = min(w[end % k], w[(end+s) % k])
            cs = [3**(i-b)*2**(m+sum((w+w)[i:end])) for i in range(b, end+1)]
            diffs = [x[(i+s) % k]-x[i % k] for i in range(b, end+1)]
            n = Fraction(diffs[0], cs[0])
            require(n.denominator == 1 and n.numerator % 2 == 1)
            require(all(n*c == d for c, d in zip(cs, diffs)))
            covered.extend(i % k for i in range(b, end+1))
            caps.append(max(cs))
            cols.append(tuple((1 if n > 0 else -1)*sum(c for j, c in enumerate(cs)
                              if (b+j) % g == row) for row in range(g)))
        require(sorted(covered) == list(range(k)))
        require(max(caps) == maxima[s-1] <= W)
        if s == shift:
            require(cols == expected)
    if k == 10:
        # Enumerate just the three independent variables up to width 88.
        solutions = []
        for a, b, d in product(range(1, 5, 2), range(1, 4, 2), range(1, 12, 2)):
            c, rem = divmod(26*a+24*b-6*d, 4)
            e = 4*d-6*a-17*b
            if rem or min(c, e) <= 0 or not c % 2 or not e % 2:
                continue
            solutions.append((max(18*a, 24*b, 4*c, 8*d, 2*e), a, b, c, d, e))
        require(min(solutions) == (88, 3, 1, 9, 11, 9))
        # All disjoint equal contracting edges.
        pairs = []
        for i in range(k):
            for j in range(i+1, k):
                for l in range(1, min(j-i, k+i-j)+1):
                    pat = (w+w)[i:i+l]
                    if pat != (w+w)[j:j+l] or 2**sum(pat) <= 3**l:
                        continue
                    gaps = [w[i+l:j], (w+w)[j+l:i+k]]
                    require(any(z and 2**sum(z) < 3**len(z) for z in gaps))
                    pairs.append((i, j, l))
        require(len(pairs) == 6 and all(l == 1 for _, _, l in pairs))
        print("min", min(solutions), "pairs", pairs)


def family_example():
    p, l, m, a = 347, 277, 28, 541
    w = [1]*p+[2]+[1]*(p-3)+[m]+[1]*l+[a]
    k = len(w)
    D, E = 3**k, 2**sum(w)
    G = E-D
    require(k == 971 and 1000*G < D < 10000*G)
    b, s = 0, 0
    for i in w:
        b, s = 3*b+2**s, s+i
    y = [b]
    for i in w:
        z, r = divmod(3*y[-1]+G, 2**i)
        require(r == 0)
        y.append(z)
    require(y[0] == y[-1] == min(y) and y[-2] == max(y))
    require(len(set(y)) == k and b//G == 1021)
    width = Fraction(max(y)-b, G)
    require(1000*width//3**p == 673 and 2**m*3**l < width)
    require(2*3**(p-1) <= width)
    require(3*width < 2*(3**p-2**p+3**(p-3)-2**(p-3)))
    require(min(a-i for i in w[:-1]) >= 2)
    print("family example: k, h, floor(N), floor(1000 W/3^p)", k, k-1, b//G,
          1000*width//3**p)


if __name__ == "__main__":
    family_example()
    inspect("11132122", 3, 6, [18, 8, 18, 6, 18, 8, 18],
            [(2,), (-2,), (-20,), (-46,), (2,)])
    inspect("1111212232", 2, 7, [54, 24, 8, 6, 18, 6, 8, 24, 54],
            [(26, 12), (24, 34), (-4, 0), (-6, -8), (0, 2)])
