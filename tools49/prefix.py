"""Exact counts of binary cylinders. One representative per word with exact terminal odd parity."""
from fractions import Fraction as F
from pathlib import Path
import json
assert __debug__
n=4000000
R=F(3*n+1,n)
free={0:1}
fixed={0:1}
hits=[]
def step(dp,e):
    return {i:sum(t for j,t in dp.items() if j<i) for i in range(1,e+1) if i>min(dp)}
for i in range(1,666):
    e=(3**i).bit_length()-1
    assert R**i<2**(e+1)
    free=step(free,e)
    fixed=step(fixed,e)
    if 20*R**i<=21*2**e:
        fixed={e:fixed[e]}
        count=sum(v*2**(e-j) for j,v in free.items())
        hits.append(dict(i=i,e=e,possible=count,zero=fixed[e],fraction=str(F(fixed[e],count))))
    else:assert 20*3**i>21*2**e
print(hits[:2],len(hits),float(F(hits[-1]['fraction'])))
def trail(x,d):
    for _ in range(d):
        x=3*x+1
        x//=x&-x
    return x
examples=[]
cnt=success=0
for x in range(3,2**20,4):
    y=x;s=0
    for j in range(1,13):
        z=3*y+1
        s+=(z&-z).bit_length()-1
        y=z//(z&-z)
        if 2**s>3**j:break
    else:
        cnt+=1
        if s==19:success+=1
        elif len(examples)<5 and x%8192!=8191: examples.append((x,s))
assert (cnt,success)==(hits[0]['possible'],hits[0]['zero'])
print(cnt,success,examples)
data=json.loads(Path('research/round48/depth.json').read_text())
pairs=[]
for big,small in data['masks']:
    assert big['mask']==small['mask']+4 and small['B']-big['B']==4*3**21
    masks=[]
    for S in (32,33):
        x=(-(small['B']) * pow(3**21,-1,2**(S+1))+2**S)%2**(S+1)
        assert trail(x,21)==trail(x+4,21)
        masks.append(x)
    cost=0
    heights=[]
    s=b=0
    for i,a in enumerate(big['prefix']+[5]):
        low=F(1039,1000)*3**i/2**s
        high=F(21,20)*R**i/2**s
        h=int(low).bit_length()-1
        if i==17:h=6
        assert h>=0
        cost+=F(2**h-1,1)/high
        heights.append(h)
        b=3*b+2**s
        s+=a
    assert F(1039,1000)*R**17<2**27
    assert b==big['B'] and heights[17]==6
    print(masks,heights,float(cost))
    pairs.append(dict(masks=masks,heights=heights,costFloor=int(cost*10000)))
restored=next((x,t,j,trail(x,j),trail(t*x,j)) for j in range(2,10) for x in range(1,201,2)
              for t in range(3,101,2) if trail(t*x,j)==t*trail(x,j))
print(restored)
Path('research/round49/prefix.json').write_text(json.dumps(dict(hits=hits,examples=examples,pairs=pairs,restored=restored),indent=2)+'\n')
