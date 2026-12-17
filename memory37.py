"""Reproduce the coarse table, refine its unique ambiguous V2 anchor at k=29."""
from dynamik_runde36 import compute,anchors
from collections import Counter
import json,time,tracemalloc
from pathlib import Path
from verify37 import boxes,factor
if not __debug__: raise RuntimeError
root=Path('research/round37')
old=json.loads(Path('research/round36/dynamic.json').read_text())
for k in range(2,42):
    if k==29:
        start=time.perf_counter()
        tracemalloc.start()
    stats=Counter()
    for n,A in anchors(k):compute(k,n,A,stats)
    assert dict(stats)==old[str(k)]
    if k==29:
        print('old 29',time.perf_counter()-start,tracemalloc.get_traced_memory()[1])
        tracemalloc.stop()
assert old['29']['v2']==[[103,46,36,3893,5]]
from fractions import Fraction as F
from math import ceil,floor,prod
from functools import lru_cache
n=103
p=[103,155,233,175]
q=[3893,365,137,103]
def mul(x):return F(3*x+1,x)
B=F(310,309)
@lru_cache(None)
def visit(j,s,a):
 if j==26:
  return [(q[0],(5,3,2),prod(map(mul,q[:-1])),prod(map(mul,q[:-1])))] if s==36 and (3893*2**a-1)%3==0 else []
 P=F(175*3**(j-3),2**(s-4))
 R=F(3893*2**(36-s),3**(26-j))
 lo=max(105,ceil(F(103*3**j,2**s)),ceil(P),ceil(R/B**(26-j)))
 hi=min(floor(F(103*3**j,2**s)*B**j),floor(P*B**(j-3)),floor(R))
 out=[]
 for b in range(1,36-s-(25-j)+1):
  X=[x for x in range(lo,hi+1) if x%2 and (x*2**a-1)%3==0 and (3*x+1)%2**(b+1)==2**b]
  if not X:continue
  for Y,W,l,u in visit(j+1,s+b,b):
   if isinstance(Y,int):Y=[Y]
   if any((3*x+1)//2**b in Y for x in X):
    out.append((X,(b,)+W,mul(X[-1])*l,mul(X[0])*u))
  assert len(out)<5000
 return out
D=[]
for X,W,l,u in visit(3,4,2):
 w=(1,1,2)+W
 m=prod(map(mul,p[:-1]))/2**46
 D.append((''.join(map(str,w)),m*l,m*u))

for w,l,u in D:
 X=boxes(103,list(map(int,w)))
 assert (l,u)==tuple(prod(factor(g[z]) for g in X)/2**46 for z in (-1,0))
 assert u<1 or 1<l
pairs=[(w,v) for w,l,u in D for v,a,b in D if u<1<a]
def common(w,v):
 return next(i for i in range(len(w)) if w[-1-i]!=v[-1-i])
assert len(D)==5 and max(common(*p) for p in pairs)==8
(root/'memory.json').write_text(json.dumps(D,default=str,indent=1)+'\n')
print('histories',len(D),'opposite pairs',len(pairs),'minimum',1+max(common(*p) for p in pairs))
