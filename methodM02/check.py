"""Reproduce the finite M02 controls with the Python standard library."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, prod
from pathlib import Path
import json
assert __debug__
root=Path(__file__).resolve().parent
def T(x): return (3*x+1)//2 if x%2 else x//2
def U(x):
    y=3*x+1
    return y//(y&-y)
def walk(x,l):
    w=0
    j=0
    for i in range(l):
        w+= (x%2)<<i
        j+=x%2
        x=T(x)
    return x,w,j
def rad(n,scale=10**14):
    lo,hi=0,scale+1
    top=scale**n
    while hi-lo>1:
        m=(lo+hi)//2
        if n*m**n<=top: lo=m
        else: hi=m
    assert n*lo**n<=top<n*hi**n
    return lo,hi
def model(X):
    Y=list(map(U,X))
    W=sum(abs(x-y) for x,y in zip(sorted(X),sorted(Y)))
    c=Counter(X)
    c.subtract(Y)
    d=area=0
    last=0
    for z in sorted(c):
        area+=abs(d)*(z-last)
        d+=c[z]
        last=z
    assert W==area and not d
    collision=2*sum(v*v//4 for v in Counter(Y).values())
    assert len(set(X))==len(X) and W>=collision
    delta=sum(2**x for x in X)-sum(2**x for x in Y)
    rev=sum(2**(max(c)-x)*v for x,v in c.items())
    assert (delta==0)==(rev==0)==(W==0)
    intervals={n:rad(n) for n,v in c.items() if v}
    lo=sum(min(-c[n]*a for a in b) for n,b in intervals.items())
    hi=sum(max(-c[n]*a for a in b) for n,b in intervals.items())
    assert not W or lo>0 or hi<0
    return dict(X=X,Y=Y,W=W,collision=collision,product=prod(X)==prod(Y),
        moments=[sum(v*z**i for z,v in c.items()) for i in (1,2)],
        equal_mod=[m for m in (3,5,8,24) if Counter(x%m for x in X)==Counter(y%m for y in Y)],
        Euler14=[lo,hi],injective=len(set(Y))==len(X))
models={k:model(v) for k,v in dict(
    X17=[47,55,71,73,83,107,125,169,343,499,535,665,667,889,1133,1241,1265],
    X10=[7,11,37,49,95,107,143,215,289,713],
    X5a=[7,65,1801,2123,2401],X5b=[7,73,737,1027,1265],
    grid=[7,11,17,13],fiber=[7,29,117,469],fixed=[1]).items()}
assert [r['W'] for r in models.values()][:5]==[1092,420,1576,560,2]
for a,b in [([19,31,49],5),([227,347,527,797,601],13)]:
    for x,y in zip(a,a[1:]+a[:1]):
        t=3*x+b
        assert t//(t&-t)==y
def cycle(x,c):
    seen=[]
    while x not in seen:
        seen.append(x)
        x=x//2 if x%2==0 else 3*x+c
    return seen[seen.index(x):]
assert [min(cycle(x,5)) for x in (1,2,3)]==[1,1,19]
assert [min(cycle(x,-1)) for x in range(1,6)]==[1,1,1,1,5]
for t in range(1000):
    assert U(16*t+11)==24*t+17 and U(24*t+17)==18*t+13
    assert U(4*t+3)==6*t+5
for y in range(1,400,2):
    if y%3:
        p=(2**(2 if y%3==1 else 1)*y-1)//3
        fam=[p]
        for j in range(81): fam.append(4*fam[-1]+1)
        assert all(U(x)==y for x in fam)
        assert len({x%81 for x in fam[:81]})==81 and fam[81]%81==p%81
caps=[]
for h in (24,96,960,9600,96000):
    xs=range(1,h+1,2)
    a=len(set(map(U,xs)))
    b=len({U(x) for x in xs if x%3})
    assert a==sum(x%8!=5 for x in xs)
    assert b==sum(x%8!=5 and (x%3!=0 or 4*x+1<=h) for x in xs)
    caps.append([h,a,b])
# Reverse paths for every unit start up to 60, verifying forward hits.
ap=[]
for d in range(2,13):
    worst=0
    for x in range(1,61):
        if not x%3: continue
        reached=set()
        front={x}
        for t in range(50):
            for y in front:
                if y%d not in reached:
                    assert walk(y,t)[0]==x
                    reached.add(y%d)
            if len(reached)==d: break
            front={2*y for y in front}|{(2*y-1)//3 for y in front if y%3==2}
        assert len(reached)==d
        worst=max(worst,t)
    ap.append([d,worst])
images=[]
assert 3**3<2**5 and F(5,2)**5<2**5*F(3,2)**3
assert 2*3**300+F(5,2)**500/F(3,2)**300<F(2**500,3)-2
for l in range(1,17):
    N=2**l
    A=sum(min(comb(l,j),2*3**j-1) for j in range(l+1))
    tighter=1+sum(min(comb(l,j),4*3**(j-1)) for j in range(1,l+1))
    row=[l,A]
    for base in (0,10**20):
        rows=[walk(base+i,l) for i in range(1,N+1)]
        assert len({w for x,w,j in rows})==N
        assert all(0<=N*x-3**j*(base+i)<N*3**j for i,(x,w,j) in enumerate(rows,1))
        count=len({x for x,w,j in rows})
        assert count<=tighter<=A
        counts=Counter(x for x,w,j in rows)
        for h in (0,1,2):
            assert sum(min(m,2**h) for m in counts.values())<=2**h*A
        row.append(count)
    images.append(row)
for M in range(1,129):
    for l in (1,5,32,128):
        x=2**(l+1)*M-1
        for i in range(1,l+1):
            y=U(x)
            assert y==T(x)==3**i*2**(l+1-i)*M-1>x and (y+1)%M==0
            x=y
z=27
path=[]
while z!=1:
    path.append(z)
    z=T(z)
assert len(path)==len(set(path))
P=F(1)
j=0
for i,x in enumerate(path,1):
    if x%2:
        P*=F(3*x+1,3*x)
        j+=1
    assert F(2**i*T(x),3**j)==27*P
assert sum(F(1,x) for x in path)<sum(F(sum(min(comb(l,j),2*3**j-1) for j in range(l+1)),2**(l-1)) for l in range(1,max(path).bit_length()+1))
digits=[]
for q in range(2,10):
    for k in range(1,q+2):
        lists=list(combinations_with_replacement(range(4),k))
        codes=Counter(sum(q**x for x in xs) for xs in lists)
        assert (len(codes)==len(lists))==(k<=q)
        assert all(codes[sum(q**x for x in xs)]==1 for xs in lists if max(Counter(xs).values())<q)
        digits.append([q,k,len(lists)-len(codes)])
A={(F(i,3)+F(2*j,9))%1 for i in range(3) for j in range(9)}
d=len(A)
assert d==9
bound=F(1,3**(2*d))*F(d-1,2*d)**(d-1)
gap=F(rad(9)[0]-rad(3)[1],10**14)
assert gap>0 and gap**2>bound and rad(2)==rad(4)
for x in range(1,60):
    for y in range(1,x):
        assert (x**y==y**x)==((x,y)==(4,2))
for n,t,m in [(4173263,20,6775967),(4015387,3,6775967)]:
    for _ in range(t): n=U(n)
    assert n==m
a,b=4173263,4015387
for i in range(26):
    assert a!=b
    a,b=U(a),U(b)
res=dict(models=models,capacities=caps,ap=ap,images=images,digits=digits,
         degree=d,boundSquared=str(bound),gapLower=str(gap),path27=path)
(root/'results.json').write_bytes((json.dumps(res,indent=2)+'\n').encode())
print(caps,ap,images[-1],len(path))
