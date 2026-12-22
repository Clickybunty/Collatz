from fractions import Fraction as F
import json
from pathlib import Path
assert __debug__
R=F(60001,20000)
for W in (F(21,20),F(1051,1000)):
    assert [(d,s) for d in range(1,30) for s in range(49) if 3**d<W*2**s and 2**s<=W*R**d]==[(12,19),(17,27),(24,38),(29,46)]
    assert W*R**24<2**39 and W*3**17>2**27 and R**29<2**46 and W*R**29<2**49
W=F(21,20)
R=F(12000001,4000000)
a,b,c=[(F(3**d,2**s),R**d/2**s) for d,s in [(12,19),(17,27),(29,46)]]
def step(l,h,s):
    if s=='A':h=min(h,W/a[0])
    if s=='B':l=max(l,1/b[1])
    if s=='C':l=max(l,W/a[1]);h=min(h,1/b[0])
    if l>h:return
    g,j={'A':a,'B':b,'C':c}[s]
    x,y=max(1,l*g),min(W,h*j)
    if x<=y:return x,y
runs=[]
def visit(l,h,w):
    assert len(w)<=22
    if step(l,h,'C'):runs.append(w)
    for s in 'AB':
        t=step(l,h,s)
        if t:visit(*t,w+s)
visit(*step(1,W,'C'),'')
print(runs)
w,t=F(10001,10000),F(1001042869,1000000000)
assert t**665<2 and w*(1-t**-665)/(1-1/t)<480
assert 2**1054<3**665<R**665<w*2**1054
assert (W*w)**665<2**47 and (2*w/W)**665<2**619
Path('research/round47/returns.json').write_text(json.dumps(runs,indent=2)+'\n')
