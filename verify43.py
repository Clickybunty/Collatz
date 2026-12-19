"""Check one full period by actual orbits and inverse trees."""
from collections import Counter
import json
from pathlib import Path
if not __debug__: raise RuntimeError('Assertions required')
def tree(n,y,k):
    if y<n: return True
    if not k or y%3==0: return False
    p=((2 if y%3==2 else 4)*y-1)//3
    while (p+1)*2**(k-1)<=n*3**(k-1):
        if tree(n,p,k-1): return True
        p=4*p+1
    return False

def orbit(n):
    v=[n]
    for _ in range(7):
        a=3*v[-1]+1
        while not a%2: a//=2
        v.append(a)
        if a<n and len(v)<=7: return 'direct','direct'
    old=next((('inverse' if i==0 else 'side') for i,y in enumerate(v[:7]) if tree(n,y,6)),'open')
    new='direct' if v[-1]<n else next((('inverse' if i==0 else 'side') for i,y in enumerate(v) if tree(n,y,7)),'open')
    return old,new

data=json.loads(Path('research/round43/results.json').read_text())
got=Counter()
rests=Counter()
for n in range(7001,7001+4096*2187,2):
    a,b=orbit(n)
    got[a,b]+=1
    if b=='open': rests[str(n%9)]+=1
print(got,rests)
assert rests==data['seven']['openBy9']
expected=Counter()
for key,v in data['seven']['pairs'].items():
    expected[key if ',' not in key else 'inverse' if key.startswith('0,') else 'side']+=v
for k,t in dict(direct=326592,inverse=21440,side=5122,open=20094).items():
    assert sum(v for (a,b),v in got.items() if a==k)==t*12
    assert sum(v for (a,b),v in got.items() if b==k)==expected[k]
    assert k=='open' or not got[k,'open']
for m in (36,144):
    d=data['m'+str(m)]
    assert sorted(sum(d.values(),[]))==list(range(m))
    for key,seq in d.items():
        for n in seq:
            assert ('-' if n%4==3 and n%9 in (0,1,3,6,7) and (m==36 or n%16!=3) else '+')==('-' if key=='-' else '+')
