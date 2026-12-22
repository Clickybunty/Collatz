"""Two exact checks of first collisions. Run from repository root with assertions."""
import numpy as np
from pathlib import Path
import json
assert __debug__
out=Path('research/round48')
N0=4000000
def limit(j):
    u=21*(3*N0+1)**j//(20*N0**j)
    assert 20*u <= 21*3**j < 20*(u+1) or u.bit_length()==(21*3**j//20).bit_length()
    return u.bit_length()-1
def walk(x,d):
    vals=[x];w=[]
    for _ in range(d):
        y=3*x+1
        a=(y&-y).bit_length()-1
        x=y>>a
        vals.append(x);w.append(a)
    return vals,w
def recover(B):
    x=(-B*pow(3**21,-1,2**33))%2**33
    _,w=walk(x,21)
    s=b=0
    for i,a in enumerate(w):
        assert s<=limit(i)
        b=3*b+2**s
        s+=a
    assert b==B
    return dict(B=B,mask=x,prefix=w[:-1],S17=sum(w[:17]),S20=sum(w[:20]))
def forward():
    layer={0:np.array([0],dtype=np.int64)}
    rows=[]
    for d in range(1,22):
        assert (21*d*3**d)<2**63
        blocks=[3*x+(1<<s) for s,x in layer.items()]
        z=np.concatenate(blocks)
        r=z%(3**d)
        i=np.argsort(r)
        ix=np.flatnonzero(np.diff(r[i])==0)
        pairs=sorted(sorted([int(z[i[j]]),int(z[i[j+1]])]) for j in ix)
        assert not len(ix) or (d==21 and len(ix)==3 and min(np.diff(ix))>1)
        rows.append(dict(depth=d,prefixes=len(z),limit=limit(d),pairs=pairs))
        del z,r,i
        if d<21:layer={s:np.concatenate(blocks[:s-d+1]) for s in range(d,limit(d)+1)}
    return rows
# Alternative enumeration by final prefix sum and recursive splitting.
# Check all shorter depths simultaneously by extending with ones to depth 21.
def second():
    ceilings=[(21*3**j//20).bit_length()-1 for j in range(21)]
    def back(j,m):
        if j==0:return np.array([1],dtype=np.int64)
        return np.concatenate([3*back(j-1,s-1)+(1<<s) for s in range(j,min(m,ceilings[j])+1)])
    # vector blocks with memoization of smaller segment
    from functools import lru_cache
    raw=back
    cached=lru_cache(None)(raw)
    def back(j,m):
        return cached(j,m) if j<=16 else raw(j,m)
    z=back(20,ceilings[20])
    # Sort B, test B+2t*3^21 by exact membership, no residue bucketing
    z.sort()
    assert np.all(z[1:]>z[:-1])
    pairs=[]
    for gap in range(2*3**21,int(z[-1]-z[0])+1,2*3**21):
        a=z[:np.searchsorted(z,z[-1]-gap,side='right')]
        b=a+gap
        h=a[z[np.searchsorted(z,b)]==b]
        pairs.extend([[int(x),int(x)+gap] for x in h])
    return len(z),sorted(pairs)
assert 21*(3*N0+1)**21<40*(3*N0)**21
assert (3*N0+1)**17<2**27*N0**17
rows=forward()
n,pairs=second()
assert n==rows[-1]['prefixes'] and pairs==rows[-1]['pairs']
data=[[recover(x) for x in pair] for pair in pairs]
for a,b in data:
    print(a,b)
    assert a['S20']!=b['S20'] and a['S17']<27 and b['S17']==27
    def offset(r):
        z=s=0
        for e in r['prefix'][:17]:
            z=3*z+2**s
            s+=e
        return z
    assert 4*3**17+offset(a)-offset(b)==136314880
    assert b['B']-a['B']==4*3**21
x=1927118587;N=1840000003
assert N%4==3 and N%3 and x%3 and (x+4)%3 and 20*(x+4)<=21*N
v,w=walk(x,21);u,t=walk(x+4,21)
assert min(v+u)>=N and len(set(v+u))==43 and v[-1]==u[-1]
assert sum(t)==sum(w)==33
for i in range(22):
    assert (1<<sum(w[:i]))*N<=3**i*x
    assert (1<<sum(t[:i]))*N<=3**i*(x+4)
assert all(2**limit(j)*N0**j*2*20>21*(3*N0+1)**j for j in range(22))
print(n,pairs,v[-1])
(out/'depth.json').write_text(json.dumps(dict(rows=rows,reverseCount=n,masks=data,N=N,paths=[v,u],words=[w,t]),indent=2)+'\n')
