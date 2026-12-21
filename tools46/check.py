"""Independent replay of band and graph certificates, no import of generators."""
import json
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
assert __debug__
root=Path('research/round46')
def load(f):return json.loads((root/(f+'.json')).read_text(encoding='utf8'))
b=load('bounds')
for row in b['witnesses']:
    xs=row['states']; n=min(xs)
    assert len(set(xs))==len(xs)==row['d']+1
    assert all(x%6 in (1,5) for x in xs)
    for x,y,a in zip(xs,xs[1:],row['word']):
        assert 3*x+1==y*2**a
    assert max(xs[0],xs[-1])*20<=21*n<20*min(xs[1:-1])
    assert sum(a-1 for a in row['word'][:-1])==row['delta']
# Recompute the grid by the affine endpoint mask, no forward orbits.
z=set()
def walk(i,s,c):
    if i==7:
        m=2**(s+1)
        r=(2**s-c)*pow(3**7,-1,m)%m
        z.update(x for x in range(r,12288,m) if x%3)
        return
    for a in range(1,12-s):
        if 2**(s+a)<3**(i+1):walk(i+1,s+a,3*c+2**s)
walk(0,0,0)
assert sorted(z)==load('Z') and len(z)==452
# Direct descent in classical time
for n in range(3,4000000,4):
    x=n
    for j in range(500):
        x=x//2 if x%2==0 else 3*x+1
        if x<n:break
    else: raise AssertionError(n)
for k in range(20001,31202):
    # independent via iterated upper ratio relative to 3
    if k==20001:v=3**k
    else:v*=3
    assert (1<<v.bit_length())-v>v*k//(618535158-k)
# Check graph reachability without SCC implementation.
for cap,data in load('graph').items():
    adj={int(k):set(map(int,r)) for k,r in data['graph'].items()}
    rev={x:set() for x in adj}
    for x in adj:
        for y in adj[x]:rev[y].add(x)
    if cap=='1':
        todo=[x for x in rev if not rev[x]]
        for x in todo:
            for y in adj[x]:
                rev[y].remove(x)
                if not rev[y]:todo.append(y)
        assert len(todo)==2000
    else:
        for links in (rev,adj):
            todo=[40000];seen=set(todo)
            for x in todo:
                todo.extend(links[x]-seen);seen.update(links[x])
            assert len(todo)==2000
        path=data['summary']['cycle']
        assert path[0]==path[-1]
        pairs=[data['graph'][str(x)][str(y)] for x,y in zip(path,path[1:])]
        assert list(map(sum,zip(*pairs)))==[665,1054]
assert sum(Q(10001,10000)*Q(1000000000,1001042869)**i for i in range(665))<480
kernel=load('kernel')
assert kernel['positive'][0]==0 and kernel['negative'][0]!=0
logs=(root/'axioms.txt').read_text(encoding='utf8').splitlines()
assert len(logs)==818 and not any('sorryAx' in x for x in logs)
assert set(kernel['roots'])=={x.split("'")[1] for x in logs if x.startswith("'Collatz.R46.")}
print('OK',len(z),len(logs),len(kernel['roots']))
