"""Exact simultaneous residue coverage for the relaxed branch A. Python 3.10+."""
from itertools import combinations
from math import gcd, isqrt
import sys

K, S = 190537, 301994
P, Q = 15661, 714517
M = P * Q
D = (1 << S) - 3**K
F = [i*S//K for i in range(K+1)]
J = [i*S % K for i in range(K+1)]


def sieve(limit):
    prime = bytearray(b'\1') * (limit+1)
    for p in range(2, isqrt(limit)+1):
        if prime[p]:
            prime[p*p::p] = bytes((limit-p*p)//p+1)
    return [p for p in range(5, limit+1, 2)
            if prime[p] and pow(2, S, p) == pow(3, K, p)]


def order(a, p):
    x = 1
    for t in range(1, p):
        x = x*a % p
        if x == 1:
            return t
    raise ValueError(p)


def weight(i):
    # Change in C on raising one level from zero to one.
    return -pow(3, K-1-i, M)*pow(2, F[i]-1, M) % M


def collision(group):
    seen = {}
    for option in combinations(group, 6):
        value = sum(map(weight, option)) % M
        key = value % P
        if key in seen:
            old, other = seen[key]
            if old != value:
                return other, option
        seen[key] = value, option


def cover(p, stream):
    # Bit j records reachability of j by changes from the first options.
    rows = [1]
    mask = (1 << p)-1
    choices = []
    for left, right in stream:
        d = (sum(map(weight, right))-sum(map(weight, left))) % M
        if p == Q:
            assert d % P == 0
        r = d % p
        b = rows[-1]
        rows.append(b | ((b << r) & mask) | (b >> (p-r)))
        choices.append((left, right, d))
        if rows[-1] == mask:
            return choices, rows
    raise ValueError('incomplete coverage')


def numerator(a):
    if len(a) == 1:
        return 1, a[0]
    mid = len(a)//2
    b, t = numerator(a[:mid])
    c, u = numerator(a[mid:])
    return b*3**(len(a)-mid) + (c << t), t+u


def main():
    assert __debug__
    assert numerator([1, 1, 1, 4]) == (65, 7) and gcd(65, 47) == 1
    assert D % M == 0 and gcd(D//M, M) == 1
    assert sieve(100_000_000 if '--scan' in sys.argv else Q) == [P, Q]
    for p in P, Q:
        print(p, 'orders', order(2, p), order(3, p))
    assert gcd(K, S) == 1 and 0 < D*10**7 < 1 << S
    assert 2*D*10**8 > 1 << S
    h = [int(0 < j < 20000) for j in J]
    eligible = [i for i in range(K-1500, K) if 20000 <= J[i] < 79080]
    pool = iter(sorted(reversed(eligible), key=lambda i: weight(i)**2 % M))
    # Bound every completion by monotonicity in the individual heights.
    for level in (1, 0):
        for i in eligible:
            h[i] = level
        a = [F[i+1]-F[i]+h[i]-h[i+1] for i in range(K)]
        assert set(a) == {1, 2}
        bound, total = numerator(a)
        assert total == S and (1 << 33)*D < bound <= 691374249164*D
        print('endpoint floor', bound//D)
        if level:
            low = bound//D
        else:
            high = bound//D
    b, t = numerator(a[:21])
    m = 1 << (t+1)
    r = ((1 << t)-b)*pow(3, -21, m) % m
    assert t == 33 and low+(r-low) % m > high
    print('prefix residue', r, 'next integer', low+(r-low) % m)
    b, t = numerator(a[:25])
    m = 1 << (t+1)
    r = ((1 << t)-b)*pow(3, -25, m) % m
    assert (t, b, r) == (39, 4834229433647, 1007494094843)
    assert K*(1 << S) < 3*D*r
    print('25 steps', r, 'ceiling cap', K*(1 << S)//(3*D))
    first = cover(P, (((i,), (next(pool),)) for i in pool))
    second = cover(Q, (pair for i in pool
                       if (pair := collision([i]+[next(pool) for _ in range(12)]))))
    from pathlib import Path
    lean = Path(__file__).with_name('CoverA.lean').read_text('utf8')
    for label, (choices, _) in [('one', first), ('two', second)]:
        rows = ',\n  '.join(str((list(l), list(r))) for l,r,_ in choices)
        assert f'def {label} : List Pair := [\n  {rows}]' in lean
    used = set()
    for choices, rows in (first, second):
        print('switches', len(choices), 'residues', rows[-1].bit_count())
        for left, right, d in choices:
            assert len(left) == len(right)
            indices = set(left) | set(right)
            assert used.isdisjoint(indices)
            used.update(indices)
            for i in left:
                h[i] = 1
    assert min(used) == 189038 and sum(h) == 20160
    print('first reserved height', min(used), 'raised', sum(h))
    c = sum(weight(i)*(h[i]-2) for i in range(1, K)) + pow(3, K-1, M)
    for p, (choices, rows) in ((P, first), (Q, second)):
        for (left, right, d), before in zip(reversed(choices), reversed(rows[:-1])):
            if not (before >> (-c % p)) & 1:
                for i in left:
                    h[i] = 0
                for i in right:
                    h[i] = 1
                c += d
        assert c % p == 0
    a = [F[i+1]-F[i]+h[i]-h[i+1] for i in range(K)]
    assert set(a) == {1, 2} and sum(h) >= 10735 and h[0] == h[K] == 0
    C, s = numerator(a)
    assert s == S and C % M == 0 and gcd(C, D) == M
    assert (1 << 33)*D < C <= 691374249164*D
    print('floor(C/D)', C//D, 'gcd', gcd(C, D))


if __name__ == '__main__':
    main()
