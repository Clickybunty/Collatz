"""Independent check by T-parities in arithmetic progressions, without orbit offsets."""
from pathlib import Path
import json
from collections import Counter
if not __debug__:
    raise RuntimeError("Enable assertions")
out=Path('research/round41')
ref=json.loads((out/'results.json').read_text())
N,at=ref['bound']['maximum']
# Direct test of the claimed upper endpoint using different scaled variables.
a=1
p=1
s=0
for j in range(1,20001):
    s=3*s+a
    p*=3
    a*=2
    if 2*a<=p:
        a*=2
    assert a<=p<2*a
    assert s < (N+1)*(2*a-p)
    if j==at:
        assert N*(2*a-p)<=s
# T is the map with one halving included in every step. Before
# the first strict crossing, the odd-step counter is also the U index.
def shortcut(x, t=0, j=0):
    while t<1000:
        if x%2:
            x=3*x+1
            j+=1
        x//=2
        t+=1
        if 2**t>3**j:
            return t,j,x
    raise AssertionError
def finish(x):
    while x%2==0:
        x//=2
    return x
hist=Counter()
individual=0
for r in range(3,2**17,4):
    # Every integer in the progression shares this T-prefix through t steps.
    x=r
    j=0
    for t in range(1,18):
        if x%2:
            x=3*x+1
            j+=1
        x//=2
        if 2**t>3**j:
            break
    lo=max(0,(7000-r+2**17-1)//2**17)
    hi=(N-r)//2**17
    if 2**t>3**j and x+lo*3**j*2**(17-t)<r+lo*2**17:
        # Count all lifts except multiples of three.
        z=(-r*pow(2**17,-1,3))%3
        hist[j]+=hi-lo+1-((hi-z)//3-(lo-1-z)//3)
    else:
        for i in range(lo,hi+1):
            n=r+i*2**17
            if n%3==0:
                continue
            t1,j1,x1=shortcut(n)
            assert finish(x1)<n
            individual+=1
            hist[j1]+=1
assert hist==Counter({int(k):v for k,v in ref['cuts']['counts'].items()})
print(sum(hist.values()),max(hist),individual)
(out/'replay.json').write_text(json.dumps(dict(total=sum(hist.values()),individual=individual,
    grouped=sum(hist.values())-individual,maxLength=max(hist),limit=N))+'\n')
