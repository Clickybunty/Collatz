"""Fixed-width independent descent, no data imported from the adaptive tree."""
import json
from pathlib import Path
assert __debug__
H=1500000000
w=20
m=1<<w
def step(x):return x//2 if not x&1 else x+(x+1)//2
fast=slow=peak=longest=0
for r in range(3,m,4):
 x=r
 slope=1
 for i in range(w):
    if x&1:slope*=3
    x=step(x)
 z=r+m
 for j in range(w):z=step(z)
 assert z==x+slope
 t=(H-1-r)//m
 if max(x-r,x+t*slope-r-t*m)<0:
    fast+=t+1
    continue
 for q in range(t+1):
    y=x+q*slope
    n=r+q*m
    j=w
    slow+=1
    while y>=n:
        if y>peak:peak=y
        y=step(y)
        j+=1
        assert j<5000
    if j>longest:longest=j
assert fast+slow==375000000
out=dict(exclusive=H,width=w,bulk=fast,scalar=slow,peakAfterWindow=peak,maxSteps=longest)
print(out)
Path('v01b/height.json').write_text(json.dumps(out,indent=2))
