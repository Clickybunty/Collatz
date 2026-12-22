"""Reverse traversal, integral numerators, exact rational comparisons."""
from collections import defaultdict
from bisect import bisect_right
from pathlib import Path
from fractions import Fraction as F
import json
assert __debug__
k,A=47468,75235
G=(1<<A)-3**k
def model(m):
    def s(i):
        t,r=divmod(i*A,k)
        return t-int((m==1 and i==35) or (m==2 and 13*k<=100*r<=54*k))
    w=bytes(s(i+1)-s(i) for i in range(k))*2
    # Reverse sum with independent powers
    z=0;c=1
    for i in reversed(range(k)):
        z+=c<<s(i);c*=3
    N=z
    x=[0]*k
    u=v=r=0
    scale=10**19
    for i in reversed(range(k)):
        z,t=divmod((z<<w[i])-G,3)
        assert not t and z%2 and z%3 and N<=z<3*N
        x[i]=z*scale//G
        u+=z>=2*N
        y2=z if z>=2*N else 2*z
        v+=10*y2<=21*N
        r+=z>=2*N and 10*y2<=21*N
    assert z==N and len(set(t%scale for t in x))==k
    assert (u,r,8*k-5*A-v+r)==([0,1,19462][m],0,227)
    order=sorted(range(k),key=x.__getitem__)
    tab=[]
    for b in range(1,21):
        grid=2*3**b*scale
        groups=defaultdict(list)
        for i in order:groups[w[k+i-b:k+i]].append(i)
        hits=matched=0
        used=set()
        for ids in groups.values():
            vals=[x[i] for i in ids]
            hits+=sum(j-bisect_right(vals,t-grid,0,j) for j,t in enumerate(vals))
            j=len(ids)-1
            while j>0:
                if vals[j]-vals[j-1]<grid:
                    assert not used.intersection(ids[j-1:j+1])
                    used.update(ids[j-1:j+1])
                    matched+=1;j-=2
                else:j-=1
        if b==20:
            assert hits==sum(len(a)*(len(a)-1)//2 for a in groups.values())
            assert matched==sum(len(a)//2 for a in groups.values())
        tab.append(dict(b=b,groups=len(groups),pairs=hits,disjoint=matched))
    first=next(t['b'] for t in tab if t['pairs'])
    assert (first,hits,matched)==[(9,68752400,23728),(9,68689113,23719),(8,23773460,23708)][m]
    if m==2:
        assert abs(x[40]-x[52])//scale==29069423
        assert w[20:40]==w[32:52]
    print(m,first,hits,matched)
    return dict(Nfloor=N//G,u=u,r=r,v=v,table=tab)
def log(n):
    z=F(n-1,n+1)
    y=sum(2*z**i/i for i in range(1,161,2))
    return y,y+2*z**161/(161*(1-z*z))
from math import gcd
p,q=217976794617,137528045312
a,b=log(2);c,d=log(3)
assert gcd(p,q)==1 and 898<10**15*(p*a-q*d)<10**15*(p*b-q*c)<900
assert 4*3**20<10**11<(10**15-900)//5400
Path('research/round48/models.json').write_text(json.dumps(list(map(model,range(3))),indent=2)+'\n')
