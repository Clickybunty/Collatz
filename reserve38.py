"""Independent exact controls. Positions are zero based. Python standard library only."""
from fractions import Fraction as Q
from itertools import product, combinations, accumulate
from math import prod, ceil, floor, isqrt
from collections import Counter
from functools import lru_cache
import json
from pathlib import Path
if not __debug__: raise RuntimeError("Enable assertions")
out=Path('research/round38')
old=Path('research/round37')

def grids(w,n):
    k=len(w);h=k//8;q=k-h
    fixed={0:n,k:n}
    for i in range(h):
        fixed[i+1]=Q(3*fixed[i]+1,2**w[i])
        fixed[k-i-1]=Q(fixed[k-i]*2**w[k-i-1]-1,3)
    assert all(v==int(v) and v%2 and v%3 for v in fixed.values())
    assert len(set(fixed.values()))==2*h+1 and min(fixed.values())==n
    S=list(accumulate(w,initial=0));X=[]
    for i,a in enumerate(w):
        low=n+2;high=None
        if i in fixed:low=high=int(fixed[i])
        else:
            for j in (0,h,q):
                ends=sorted(Q(fixed[j])*r**(i-j)*Q(2)**(S[j]-S[i]) for r in (Q(3),Q(3*n+1,n)))
                low=max(low,ceil(ends[0]))
                high=min(floor(ends[1]),high) if high else floor(ends[1])
        X.append([x for x in range(low,high+1) if x%2 and
                  (3*x+1)%(2<<a)==1<<a and (x*2**w[i-1])%3==1])
        assert X[-1]
    return X

def f(x):return Q(3*x+1,x)
def D(w,i,x):return 1+(3-2**w[i-1])*x

def hull(points,side):
    # side +1 lower, -1 upper. Compare slopes after exponentiating.
    unique={}
    for d,p in points:
        if d not in unique or side*p<side*unique[d]:unique[d]=p
    H=[]
    for c in sorted(unique):
        r=unique[c]
        while len(H)>=2:
            (a,p),(b,q)=H[-2:]
            if side*(q/p)**(c-b)<side*(r/q)**(b-a):break
            H.pop()
        H.append((c,r))
    return H

def mix(w,X,J,side):
    H=[(0,Q(1,2**sum(w)))]
    for i,G in enumerate(X):
        H=hull(((d+D(w,i,x),p*f(x)) for d,p in H for x in ([J[i]] if i in J else G)),side)
    if H[0][0]>0 or H[-1][0]<0:return False
    for a,p in H:
        if a==0:return side*p<=side
    for (a,p),(b,q) in zip(H,H[1:]):
        if a<0<b:return side*p**b*q**(-a)<=side
    raise AssertionError

@lru_cache(None)
def factors(x):
    d=Counter()
    for p in range(2,isqrt(x)+1):
        while x%p==0:x//=p;d[p]+=1
    if x>1:d[x]+=1
    return d

def valuation(x,p):return factors(3*x+1)[p]-factors(x)[p]
def primes(X):return sorted({p for g in X for x in g for u in (x,3*x+1) for p in factors(u) if p>3})

def zero(X,P):
    # Suffix bounds prune the vector DP. Return one concrete witness.
    z=(0,)*len(P)
    rows=[{tuple(valuation(x,p) for p in P):x for x in G} for G in X]
    lo=list(z);hi=list(z)
    states={z:[]}
    for G in rows:
        for j,c in enumerate(zip(*G)):
            lo[j]+=min(c);hi[j]+=max(c)
    for G in rows:
        for j,c in enumerate(zip(*G)):
            lo[j]-=min(c);hi[j]-=max(c)
        nxt={}
        for a,path in states.items():
            for b,x in G.items():
                c=tuple(i+j for i,j in zip(a,b))
                if all(l<=-v<=h for l,v,h in zip(lo,c,hi)):nxt[c]=path+[x]
        if not nxt:return None
        states=nxt
    return states.get(z)

def minimal(X):
    P=primes(X)
    singles={p:zero(X,[p]) for p in P}
    bad=[p for p,x in singles.items() if not x]
    if bad:return dict(single=bad)
    for a,b in combinations(P,2):
        if not zero(X,[a,b]):
            return dict(pair=[a,b],witness=singles)
    return dict(pair=None,witness=singles)

def test(w,X,j,m):
    P=primes(X)
    assert sum(map(len,X))==len(set().union(*X))
    @lru_cache(None)
    def assess(items):
        J=dict(items)
        G=[[J[i]] if i in J else g for i,g in enumerate(X)]
        ratios=[prod(f(g[t]) for g in G)/2**sum(w) for t in (-1,0)]
        pure=ratios[0]<=1<=ratios[1]
        mixed=pure and mix(w,X,J,1) and mix(w,X,J,-1)
        bad=[p for p in P if not zero(G,[p])]
        return dict(matching=True,pure=pure,mixed=mixed,bad=bad)
    rows=[]
    for path in product(*X[j:j+m+1]):
        e=[(path[i+1]<<w[j+i])-3*path[i]-1 for i in range(m)]
        if sum(e) or any(w[j+i]==w[j+l] and e[i]!=e[l] for i,l in combinations(range(m),2)):continue
        items=tuple(enumerate(path,j))
        rows.append(dict(path=path,e=e,singles=[assess((v,)) for v in items],joint=assess(items),
            exact=not any(e),before=any(3*t+1==path[0]<<w[j-1] for t in X[j-1]),
            after=(3*path[-1]+1)>>w[j+m] in X[j+m+1]))
    return rows

def controls():
    out.mkdir(exist_ok=True,parents=True)
    records=json.loads((old/'pilot.json').read_text())['46']['rest']
    report={}
    for i,r in enumerate(json.loads((old/'checks.json').read_text())):
        if i not in (17,21) and r[0]!='section':continue
        n=records[i][0];w=r[-1];X=grids(w,n);j=r[1];m=2 if r[0]=='pair' else 3
        paths=test(w,X,j,m)
        x=n
        for t,a in enumerate(w):
            if (3*x+1)%(2<<a)!=1<<a:break
            x=(3*x+1)>>a
        report[i]=dict(n=n,w=w,X=X,start=j,m=m,paths=paths,direct=t,prime=minimal(X))
        print(i,len(paths),str(report[i]['prime'])[:28],flush=True)
        if i==21:
            assert sum(map(len,X))==122
            report[i]['edge']=test(w,X,25,1)
    (out/'controls.json').write_text(json.dumps(report,separators=(',',':'))+'\n')

if __name__=='__main__': controls()
