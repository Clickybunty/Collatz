from fractions import Fraction as F
from pathlib import Path
from itertools import product
from collections import Counter
import json, math
assert __debug__
def U(x):
    y=3*x+1
    while y%2==0:y//=2
    return y
out={}
for n in range(1,10001):
    if n%3==0:continue
    a={1:6,2:5,4:4,5:7,7:2,8:3}[n%9]
    x=(2**a*n-1)//3
    for j in range(4):
        assert x>n and x%6==3 and 3*x+1==2**(a+6*j)*n
        assert (U(x)==n)==bool(n%2)
        x=64*x+21
    assert U(3*n)!=n
def affine(w):
    b=s=0
    for a in w:
        b=3*b+2**s
        s+=a
    return b,s
words=solutions=0
for k in range(1,8):
    for w in product(range(1,6),repeat=k):
        words+=1
        b,s=affine(w)
        d=2**s-3**k
        for j in range(k+1):
            c,t=affine(w[:j])
            e,u=affine(w[j:])
            assert b==3**(k-j)*c+2**t*e and s==t+u
        if d<0 or b%d:continue
        n=x=b//d
        for a in w:
            assert x%2 and U(x)*2**a==3*x+1
            x=U(x)
        assert x==n==1
        solutions+=1
out.update(words=words,returns=solutions)
for name,r in json.loads(Path('research/round51/models.json').read_text()).items():
    x=r['X']
    y=list(map(U,x))
    assert y==r['Y'] and math.prod(x)==math.prod(y)==r['product']
    assert [sum(a**j-b**j for a,b in zip(x,y)) for j in range(1,5)]==r['delta']
    l=sorted(set(x+y))
    z=[sum(a<=t for a in x)-sum(a<=t for a in y) for t in l]
    assert sum(abs(a-b) for a,b in zip(sorted(x),sorted(y)))==r['W']==sum((b-a)*abs(c) for a,b,c in zip(l,l[1:],z))
    assert sum((b-a)*c*c for a,b,c in zip(l,l[1:],z))==r['E']
    assert Counter(a%5 for a in x)!=Counter(a%5 for a in y)
    out[name]=[r['W'],r['delta'][0],r['delta'][1]]
for x,t in [(4173263,20),(4015387,3)]:
    for _ in range(t):x=U(x)
    assert x==6775967
for x,y,a in [(19,31,1),(31,49,1),(49,19,3)]:assert 3*x+5==2**a*y
def bounds(n):
    z=F(n-1,n+1)
    l=sum(2*z**(2*i+1)/(2*i+1) for i in range(120))
    return l,l+2*z**241/(241*(1-z*z))
a,k=123139092617126647266,77692117359936589403
l,h=bounds(2)
p,q=bounds(3)
out['floor']=[int((a*l-k*q)*10**40),int((a*h-k*p)*10**40)]
assert out['floor']==[34044390980673233025]*2
n=2**73-1
assert 1+1/(3*n)==1 and float(n)==float(n+2) and 2.**-1075==0
out['float']=a*math.log(2)-k*math.log(3)
print(out)
Path('v01/test.json').write_text(json.dumps(out,indent=2))
