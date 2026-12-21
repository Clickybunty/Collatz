"""Independent forward test of the spaced-word paper extension."""
from control import path,v
import json
rows={}
for a in (1,3,9):
    cases=0
    repeat=[]
    for n in range(a+3,18000):
        if n%4!=3 or (n-a)%3: continue
        R=min(v(n-a,3),4)
        if n-a<a*3**R or R<=v(a,3): continue
        y=list(path(n,11))
        special=[]
        for j in range(11):
            depth=v(3*y[j]+1,2)
            if depth==2 and (not special or j-special[-1]>=3): special.append(j)
            elif depth!=1: break
        else: j=11
        if len(special)<2: continue
        assert min(y[:j+1])==n
        deadlines={x:i+R for i,x in enumerate(y[:j+1])}
        for z in range(1,n,2):
            for b,x in enumerate(path(z,j+R)):
                assert b>deadlines.get(x,-1),(a,n,z,b,x)
        cases+=1
        if len(special)>len(repeat):
            repeat=special.copy()
            record=[n,j,R,[s+1 for s in special],y[:j+1]]
    rows[a]=[cases,record]
print(json.dumps(rows,indent=2))
