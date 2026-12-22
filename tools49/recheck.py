"""Alternate certificate via affine offsets and arbitrary precision integers."""
from pathlib import Path
import json
assert __debug__
path=Path('research/round49')
proof=json.loads((path/'sieve.json').read_text())
def words(j,s,b):
    if j==12:
        if s==19:yield b
        return
    for t in range(s+1,min((3**(j+1)).bit_length(),20-(11-j))):
        yield from words(j+1,t,3*b+2**s)
W=list(words(0,0,0))
assert len(set(W))==2652
M=2**39
a=3**24
u=pow(a,-1,M)
starts=0
# Independently recover the virtual visits from exact powers
visits=[i for i in range(25,66) if 20*3**i<=21*2**((3**i).bit_length()-1)]
assert visits==[36,53,65]
counts={j:0 for j in range(24,66)}
right=[(2**19*b,-u*2**19*b%M) for b in W]
for b in W:
    base=3**12*b
    r=(M//2-u*base)%M
    for d,t in right:
        x=(r+t)%M
        if x<4000000 or x%3==0:continue
        starts+=1
        z=a*x+base+d
        assert z%M==M//2
        y=z>>38
        assert x<y and 20*y<=21*x
        counts[24]+=1
        for j in range(25,66):
            y=(3*y+1)//2
            while y%2==0:y//=2
            if y<=x or j in visits and 20*y>21*x:break
            counts[j]+=1
assert starts==proof['start'] and all(proof['counts'][str(i)]==v for i,v in counts.items())
print(starts,counts[65])
(path/'recheck.json').write_text(json.dumps(counts,indent=2)+'\n')
