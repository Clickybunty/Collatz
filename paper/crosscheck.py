"""Independent exact checks and rounded display values for the paper."""
from collections import Counter
from decimal import Decimal as Dec, localcontext
from fractions import Fraction as F
from pathlib import Path
import math
import re

ROOT = Path(__file__).resolve().parents[1]


def phase():
    R, band = F(60001, 20000), F(21, 20)
    options = [(d, a) for d in range(1, 30) for a in range(49)
               if 3**d < band*2**a <= band*band*R**d]
    assert options == [(12,19), (17,27), (24,38), (29,46)]
    assert 3**12 > 2**19 and band*R**12 < 2**20 and band*R**24 < 2**39
    assert band*3**17 > 2**27 and R**29 < 2**46 and band*R**29 < 2**49
    assert 20*3**48 > 21*2**76 and 3**53 > 2**84
    assert 21*R**58 < 20*2**92 and R**5 < 2**8
    print('Band candidates:', options)
    k, s = 190537, 301994
    times = [i for i in range(k) if i*s % k <= 13411]
    table = Counter((b-a, b*s//k-a*s//k) for a,b in zip(times,times[1:]+[k]))
    assert table == {(12,19):9687, (17,27):2811, (29,46):914}
    print('A: virtual gaps', sorted(table.items()))
    assert 8-F(5*11025,6956)-F(47,665) == F(20863,4625740)
    # Certify rank mean with a rational enclosure of the common ratio.
    scale = 10**18
    lo, hi = 0, scale
    target = scale**665
    while hi-lo > 1:
        m = (lo+hi)//2
        if 2*m**665 < target:
            lo = m
        else:
            hi = m
    def mean(x):
        r = F(x,scale)
        w = F(10001,10000)
        assert w*r < 1
        return (1 + w*r*(1-r**664)/(1-r))/665
    assert F(72179554757,10**11) < mean(lo) < mean(hi) < F(72179554759,10**11)
    print('0.72179554757 < D0 < 0.72179554759')


def abc():
    # Display decimals only. Strict quality comparisons use integer powers.
    with localcontext() as ctx:
        ctx.prec = 45
        for k,s in [(17,27),(306,485),(47468,75235),(94936,150470),(190537,301994)]:
            v = 6*(2**s-3**k)
            b = v.bit_length()
            if k == 17:
                assert v**10001 < 2**(10000*s)
            elif k in (306,47468):
                assert b*10001 < 10000*s
            else:
                assert (b-1)*10001 > 10000*s
            print('q lower bound', k,s,format(s*Dec(2).ln()/Dec(v).ln(), '.9f'))
    for A,m,j,B,rad in [(7,1,1,11,462),(5,1,4,1,30),(23,2,4,13,1794),
                         (3125,1,5,293,8790)]:
        c = 1+3**m*A
        assert c == 2**j*B
        n = 6*A*B
        result = 1
        for p in range(2,math.isqrt(n)+1):
            if n%p == 0:
                result *= p
                while n%p == 0:
                    n //= p
        assert result*n == rad
        assert (c**10000 > rad**10001) == (A == 3125)
    print('Four primitive block triples OK')


def records():
    doc = (ROOT/'research/ausschluss/KRITERIEN.md').read_text(encoding='utf8')
    assert list(map(int,re.findall(r'^\| (\d+) \|',doc,re.M))) == list(range(1,34))
    x = 31
    for _ in range(20):
        x = 3*x+1 if x%2 else x//2
    assert x == 310
    print('33 criteria, classical orbit of 31 OK')


def paths():
    def path(x, length):
        steps = [x]
        for _ in range(length):
            y = 3*x+1
            x = y // (y & -y)
            steps.append(x)
        return steps
    a, b = path(4173263, 25), path(4015387, 25)
    assert min(a+b) >= 4000003 and 20*max(a[0], b[0]) <= 21*4000003
    assert all(x != y for x, y in zip(a, b)) and a[20] == b[3] == 6775967
    assert path(7, 2) == [7, 11, 17] and path(91, 2) == [91, 137, 103]
    assert path(792225515, 3)[-1] == 668440279
    assert path(600000000007, 4)[-1] == 379687500005
    print('R46 four gaps, R51 shifted collision, block paths and two descents OK')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    phase()
    abc()
    records()
    paths()
