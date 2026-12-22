"""Exact rational orbits with the same k,A. No rounding of the orbit."""
from collections import Counter
import json
from pathlib import Path
assert __debug__
k,A=47468,75235
D=2**A-3**k
def model(mode):
    S=[i*A//k-int((mode==1 and i==35) or (mode==2 and 13*k<=100*((i*A)%k)<=54*k)) for i in range(k+1)]
    a=[t-s for s,t in zip(S,S[1:])]
    assert min(a)>=1
    B=0
    for s in S[:-1]: B=3*B+2**s
    z=B
    assert D>0 and B%D
    hits=[];seen=set();high=0;mx=B
    first={};example=None
    for i in range(k):
        assert B<=z<3*B and (z<2*B or 10*z>21*B)
        seen.add(z%1000000000000000003)
        mx=max(mx,z)
        high+=int(z>=2*B)
        if 20*z<=21*B:hits.append(i)
        if i>=20:
            w=tuple(a[i-20:i])
            if w in first and example is None:
                j,y=first[w]
                assert 0<abs(z-y)<2*3**20*D
                example=[j,i,list(w),abs(z-y)//D]
            if len(first)<200:first[w]=(i,z)
        z,t=divmod(3*z+D,2**a[i])
        assert t==0
    assert z==B and len(seen)==k and example
    gaps=Counter(j-i for i,j in zip(hits,hits[1:]+[k]))
    assert set(gaps)=={12,17,29}
    return dict(mode=mode,Nfloor=B//D,peakFloor=mx//B,gaps=gaps,E=8*k-5*A-len(hits),u=high,r=0,collision=example)
data=list(map(model,range(3)))
print(data)
Path('research/round47/models.json').write_text(json.dumps(data,indent=2)+'\n')
