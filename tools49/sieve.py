"""Cover all hypothetical minima below 2^39 with r=0, using two 12-step blocks."""
from pathlib import Path
import numpy as np
import json
assert __debug__
P=2**19
blocks=[]
for x in range(3,2*P,4):
    y=x
    s=0
    for j in range(1,13):
        z=3*y+1
        y=z//(z&-z)
        s+=(z&-z).bit_length()-1
        if 2**s>3**j:break
    else:
        if s==19:blocks.append((x,y))
assert len(blocks)==2652
# The second 12-block must obey its own prefix ceilings, checked without logs.
n=4000000
R=3*n+1
for j in range(1,13):
    assert R**(12+j)<2**(19+(3**j).bit_length())*n**(12+j)
a,b=np.array(blocks,dtype=np.int64).T
inv=pow(3**12,-1,P)
x=np.concatenate([v+2*P*((((a-y)//2)*inv)%P) for v,y in blocks])
assert x.min()>0 and x.max()<2*P*P
x=x[(x>=n)&(x%3!=0)]
start=len(x)
y=x.copy()
hits=set(t['i'] for t in json.loads(Path('research/round49/prefix.json').read_text())['hits'])
counts={}
for i in range(1,666):
    assert y.max()<(2**63-2)//3
    z=3*y+1
    y=z//(z&-z)
    keep=y>x
    if i in hits:
        assert y.max()<2**63//20
        keep &= 20*y<=21*x
    x=x[keep];y=y[keep]
    counts[i]=len(x)
    if not len(x):break
print(start,i,len(x),x[:5])
assert not len(x)
Path('research/round49/sieve.json').write_text(json.dumps(dict(start=start,limit=2*P*P,counts=counts),indent=2)+'\n')
