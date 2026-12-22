"""Exhaust all remaining minima of the specified pair with short parity cylinders."""
import numpy as np
from pathlib import Path
import json
assert __debug__
out=Path('research/round47')
limit=json.loads((out/'windows.json').read_text())['paired']
d=20
M=2**d
start=np.arange(3,M,4,dtype=np.uint64)
x=start.copy()
slope=np.ones_like(start)
groups=[]
for j in range(1,d+1):
    odd=x%2
    x=(x+odd*(2*x+1))//2
    slope*=1+2*odd
    keep=x>=start
    assert (slope[~keep]<2**j).all()
    groups.append(int((~keep).sum()))
    x=x[keep];start=start[keep];slope=slope[keep]
assert sum(groups)+start.size==M//4
count=0;worst=0;peak=0;remaining=0
for h in range((limit-1)//M+1):
    n=start+M*h
    y=x+slope*h
    active=(n<limit)&(y>=n)
    count+=int((n<limit).sum())
    n=n[active];y=y[active]
    j=d
    while n.size:
        peak=max(peak,int(y.max()))
        if peak>=2**62:
            # exact Python fallback before any possible overflow
            for z,t in zip(y,n):
                z=int(z);i=j
                while z>=int(t):
                    z=(3*z+1)//2 if z%2 else z//2
                    i+=1
                    assert i<2000
                worst=max(worst,i)
            remaining+=int(n.size)
            break
        y=(y+(y%2)*(2*y+1))//2
        j+=1
        assert j<2000
        active=y>=n
        n=n[active];y=y[active]
    worst=max(worst,j)
res=dict(exclusive=limit,bits=d,removed=groups,openResidues=int(start.size),individual=count,
    maxSteps=worst,peakVector=peak,fallback=remaining,numpy=np.__version__)
print(res)
(out/'coverage.json').write_text(json.dumps(res,indent=2)+'\n')
