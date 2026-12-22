"""Exhaustion by adaptive shortcut parity cylinders, Python integers only."""
from pathlib import Path
import json
from collections import Counter
assert __debug__
H=1500000000
assert (3*H+1)**47468 < 2**75235 * H**47468
assert (3*H+1)**63069 < 2**99962 * H**63069
assert 2**50508 < 3**31867
assert 31867*75235-50508*47468==99962*47468-63069*75235==1
assert 20863*79335>357*4625740
# For N=r+2^j t the current value is y+p t, p odd.
# Count the entire residue class on strict descent, otherwise split t by parity.
stack=[(3,4,8,9)]   # 3 -> 5 -> 8
drops=Counter()
largest=0
last=0
count=0
while stack:
    r,m,y,p=stack.pop()
    if r>=H:continue
    if y<r:
        assert p<m
        drops[m.bit_length()-1]+=(H-1-r)//m+1
        continue
    if m>=H:
        j=m.bit_length()-1
        count+=1
        while y>=r:
            largest=max(largest,y)
            y=(3*y+1)//2 if y%2 else y//2
            j+=1
            assert j<5000
        drops[j]+=1
        last=max(last,j)
        continue
    if y%2:
        stack.append((r,2*m,(3*y+1)//2,3*p))
        stack.append((r+m,2*m,(y+p)//2,p))
    else:
        stack.append((r,2*m,y//2,p))
        stack.append((r+m,2*m,(3*(y+p)+1)//2,3*p))
assert sum(drops.values())==H//4
res=dict(exclusive=H,classes=sum(drops.values()),singletonRuns=count,maxSteps=last,largestAfterSplit=largest,steps=dict(sorted(drops.items())))
Path('v01/descent.json').write_text(json.dumps(res,indent=2))
print(list(res.items())[:5])
