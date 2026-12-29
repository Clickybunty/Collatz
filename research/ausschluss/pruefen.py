"""Exact checks for the report. Run abstieg.py 33 separately for H."""
import json
from fractions import Fraction as F
from itertools import product
from math import ceil, gcd
from pathlib import Path

from abstieg import trace

ROOT = Path(__file__).resolve().parents[2]
H = 2**33
k, s = 190537, 301994


def top(word):
    c = t = 0
    for a in word:
        c, t = 3*c + (1 << t), t+a
    return c


def U(x):
    y = 3*x+1
    return y//(y & -y)


def small():
    for width in range(1, 10):
        for r in range(1 << width):
            y, p = trace(r, width)
            for n in (1, 7):
                assert trace(r+(n << width), width) == (y+n*p, p)
    for n in range(1, 8):
        for w in product(range(1, 5), repeat=n):
            d = 2**sum(w)-3**n
            if d <= 0:
                continue
            c = top(w)
            assert all(gcd(c, d) == gcd(top(w[i:]+w[:i]), d) for i in range(n))
            j = n//2
            left = 3**(n-j)*top(w[:j])
            scale = 2**sum(w[:j])
            assert c == left + scale*top(w[j:])
            if d > 1:
                assert (c % d == 0) == ((top(w[j:])+left*pow(scale,-1,d)) % d == 0)
            if c % d == 0:
                assert w == (2,)*n
    print('Lifts and words over 1..4 through length 7 OK')


def interval():
    a, b, c, d = 176251, 111202, 125743, 79335
    assert b*c-a*d == 1 and (b+d, a+c) == (k, s)
    assert k+min(b,d) == 269872 and c*6956 < 11025*d
    assert 3**b > 2**a and (3*H+1)**d < H**d << c
    assert gcd(k, s) == 1
    D = 2**s-3**k
    z = F(D, 2**s)
    assert F(645075, 10**13) < z < F(1, 10**7)
    assert k*z/(1-z) < F(693147, 10**6)
    assert (480*k*2**s)//(665*3*D) == 710669119569
    # Compare (21/20)*(1-z) and (21/20)/(1-z) with grid points.
    assert (21*9999999)**k > (20*10**7)**k << 13411
    assert (21*10**7)**k < (20*9999999)**k << 13412
    v = 13412
    long = 8*k-5*s-v
    mid, rem = divmod(k-12*v-17*long, 5)
    assert rem == 0 and (v-long-mid, mid, long) == (9687, 2811, 914)
    assert 20863*k//4625740+1 == 860
    # Rational rank envelope, rounded outwards.
    loglow = F(693147, 10**6)
    assert sum(F(2, (2*i+1)*3**(2*i+1)) for i in range(6)) > loglow
    cap = F(1000000, 999999)*(1+k/(2*loglow))
    bound = 710669119569
    for expected in [691397830705, 691374249164, 691374249164]:
        P = 17 + (bound-1)//(2*3**16)
        W = F(k-P, 17)
        L = F(999999, 3000000)*(W+loglow*W*(W-1)/(2*k))
        bound = (cap-L)//(3*F(645075, 10**13))
        assert bound == expected
        print('P, W, Nmax:', P, W, bound)
    assert ceil(W) == 10735
    print('Farey, first branch and ranks OK')


def phases():
    assert 2**1054 < 3**665
    assert 10000*12000001**665 < 10001*4000000**665*2**1054
    for a, b, n in [(21,20,47),(40,21,619)]:
        assert (10001*a)**665 < 2**n*(10000*b)**665
    t = F(1001042869, 10**9)
    assert t**665 < 2 and F(10001,10000)*(1-t**-665)/(1-1/t) < 480
    caps = json.loads((ROOT/'research/round49/bounds.json').read_text())['caps']
    assert len(caps) == 8
    for label, n in caps.items():
        den = (10*int(label))**665
        assert den*2**(n-1) <= 30003**665 < den*2**n
    S = 665*10**10
    for j in range(1, 665):
        p = 3**j
        z = 1 << (p.bit_length()-1)
        r, R = F(z,p), 2*z*F(4000000,12000001)**j
        assert r < 1 < R
        S += 2*(665-j)*ceil((1+r*R)*10**10/(r+R))
    assert F(665**2*10**10,S)-1 == F(1111388741901,27982361258099)
    print('665 marks, 8 caps, variance OK')


def counterexamples():
    assert [top(([1,1,1,4]*2)[i:i+4]) for i in range(4)] == [65,121,205,331]
    assert U(7) == 11 and U(11) == 17 and 4*17 == 9*7+5
    assert [top([i,4-i]) for i in (1,2,3)] == [5,7,11]
    assert 20*29 <= 4*21*7 and 29 > 2*7
    w = json.loads((ROOT/'s03/candidate.json').read_text())['w']
    assert (len(w), sum(w)) == (306, 485)
    D = 2**485-3**306
    assert gcd(D,top(w)) == 1
    assert min(top(w[i:]+w[:i]) for i in range(306))//D == 1375
    assert (6*D).bit_length() == 478 and 478*10001 < 485*10000
    assert top([1,1,1,4]) == 65 and 2**7-3**4 == 47 and 6*47 > 128
    assert U(91) == 137 and U(137) == 103 and 1+9*23 == 16*13
    assert 6*23*13 > 208
    assert 3*3125+1 == 32*293 and 9376**10000 > 8790**10001
    assert all(293 % i for i in range(2,18))
    assert 32**10000 > 30**10001 and 6*5*59 > 1024 and 2**10-3**6 == 295
    x = 600000000007
    for expected in [900000000011,1350000000017,1012500000013,379687500005]:
        x = U(x)
        assert x == expected
    print('S03, abc, R49 descent OK')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    small()
    interval()
    phases()
    counterexamples()
