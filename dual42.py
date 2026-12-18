"""Independent dual upper bound for common image counts, at the two critical minima."""
from fractions import Fraction as F
import json
from pathlib import Path
if not __debug__:
    raise RuntimeError("Enable assertions")
data=json.loads(Path('research/round42/bounds.json').read_text())
for row in data:
    j=row['binaryExponent']
    if j not in (62,71): continue
    L=row['stop']
    total=0
    for s in range(1,L):
        a=max(2**j,3**s)
        b=2*3**s+(3**s-1)//2**s
        if b<a: continue
        slots=(b-a+1)-(b//3-(a-1)//3)
        # For a price of 2^-h per slot, pay additional positive parts
        # of the shell weights times the unconstrained word counts.
        best=slots<<(L-max(j,s))
        count=weighted=0
        coefficient=1
        for h in range(s,L):
            if h>=j:
                price=1<<(L-h)
                best=min(best,weighted+(slots-count)*price)
                count+=coefficient
                weighted+=coefficient*price
            coefficient=coefficient*h//(h-s+1)
        total+=min(best,weighted)
    tail=sum(F(w*d*n**(L//5),(d-n)*d**(L//5)) for w,n,d in
             [(32,27,32),(1,243,1024),(31,3125,3456)])
    bound=F(total,2**L)+tail
    assert bound<2 and -(-bound*10**9//1)==row['sharedCeiling']
    print(j,row['sharedCeiling'],'/ 10^9')
