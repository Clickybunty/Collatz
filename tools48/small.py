from itertools import combinations
from collections import defaultdict
from pathlib import Path
import json
assert __debug__
x=[227,347,527,797,601]
a=[1,1,1,2,3]
assert all(3*x[i]+13==(x[(i+1)%5]<<a[i]) for i in range(5))
assert len(set(x))==5 and all(v%2 and v%3 and v%13 for v in x)
pairs=[]
for i,j in combinations(range(5),2):
    p=f=0
    while a[(i-p-1)%5]==a[(j-p-1)%5]:p+=1
    while a[(i+f)%5]==a[(j+f)%5]:f+=1
    m=min(a[(i+f)%5],a[(j+f)%5])
    z=13*3**p*2**(sum((a+a)[i:i+f])+m)
    assert abs(x[i]-x[j])>=z
    pairs.append([i,j,abs(x[i]-x[j]),z])
for p in range(6):
    for f in range(6-p):
        groups=defaultdict(list)
        for i in range(5):
            groups[tuple((a*3)[5+i-p:5+i+f])].append(x[i])
        for w,g in groups.items():
            n=len(g)-1
            if len(w)==5:assert not n
            assert max(g)-min(g)>=13*3**p*2**(1+sum(w[p:]))*(3*(n//2)+n%2)
Path('research/round48/small.json').write_text(json.dumps(pairs,indent=2)+'\n')
