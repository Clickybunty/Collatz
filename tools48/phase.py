from fractions import Fraction as F
from pathlib import Path
import json
assert __debug__
def log(n):
    z=F(n-1,n+1)
    l=sum(2*z**i/i for i in range(1,241,2))
    return l,l+2*z**241/(241*(1-z*z))
a,b=log(2);c,d=log(3)
p=F(123139092617126647266,77692117359936589403)
assert 10**15<p.denominator<10**20 and p-F(1,10**40)<c/b<d/a<p+F(1,10**40)
assert a>F(69,100) and b<F(7,10) and d<F(11,10)
assert d-a<F(406,1000) and b+c>F(179,100)
assert F(14,10)*30**5*23*F(7,10)*F(11,10)<10**9
assert sum(F(40**j,1) / __import__('math').factorial(j) for j in range(100))>10**17
R=F(12000001,4000000)
def cap(q,p):
    w=max(1,R**q/2**p)/min(1,F(3**q,2**p))
    def count(r):
        t=(r*w)**q
        return (t.numerator//t.denominator).bit_length()
    return [q-count(F(40,21)),count(F(21,20))]
bounds={q:cap(q,p) for q,p in [(12,19),(53,84),(306,485),(665,1054)]}
print(bounds)
assert bounds[53]==[3,4] and bounds[665]==[46,47]
assert 3**53>2**84 and R**12<2**19*F(21,20)
assert F(3,2)**2>2 and F(3,2)**12>2**7
# Infinite minimum class x = 2^m - 1, m odd >= 23
for m in [23,25,31]:
    N=2**m-1
    x=N
    for i in range(12):
        assert (3*x+1)%4==2
        x=(3*x+1)//2
    assert 20*x<=21*128*N and x>=128*N and N%3 and N%4==3
Path('research/round48/phase.json').write_text(json.dumps(dict(bounds=bounds,alphaNear=str(p)),indent=2)+'\n')
