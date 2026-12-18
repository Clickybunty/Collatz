"""Prime exponents versus individual power layers. Rebuild inputs from round 37."""
from itertools import combinations, product
from pathlib import Path
from functools import lru_cache
import json
from verify37 import boxes

out=Path('research/round39')
old=Path('research/round37')
if not __debug__:raise RuntimeError('Assertions required')

def grids():
    records=json.loads((old/'pilot.json').read_text())['46']['rest']
    for i,r in enumerate(json.loads((old/'checks.json').read_text())):
        if i not in (17,21) and r[0]!='section':continue
        X=[list(g) for g in boxes(records[i][0],r[-1])]
        assert sum(map(len,X))==len(set().union(*X))
        yield i,X

@lru_cache(None)
def layers(z):
    result=[]
    p=2
    while p*p<=z:
        q=1
        while z%p==0:
            z//=p
            q*=p
            if p>3:result.append((p,q))
        p+=1
    if z>3:result.append((z,z))
    return result

def minimum(X,split):
    vector={}
    for G in X:
        for x in G:
            v={}
            for z,sgn in [(x,-1),(3*x+1,1)]:
                for p,q in layers(z):
                    j=q if split else p
                    v[j]=v.get(j,0)+sgn
            vector[x]=v
    P=set().union(*(v.keys() for v in vector.values()))
    cuts=[]
    def learn(t):
        totals=dict.fromkeys(P,0)
        for x in t:
            for j,d in vector[x].items():totals[j]+=d
        cuts.append({j for j in totals if totals[j]})
        assert cuts[-1]
    def solve(Q):
        rows=[{tuple(vector[x].get(j,0) for j in Q):x for x in G} for G in X]
        states={(0,)*len(Q):[]}
        for row in rows:
            states={tuple(map(int.__add__,a,b)):t+[x] for a,t in states.items() for b,x in row.items()}
        return states.get((0,)*len(Q))
    def visit(Q,free):
        c=min((c for c in cuts if not c&Q),key=len,default=None)
        if c is None:
            t=solve(sorted(Q))
            if t is None:return sorted(Q)
            learn(t)
            c=cuts[-1]
        if len(Q)<size:
            left=free.copy()
            for j in sorted(c&free):
                left.remove(j)
                ans=visit(Q|{j},left)
                if ans:return ans
    learn([g[0] for g in X])
    for size in range(1,6):
        core=visit(set(),P)
        if core:break
    assert core
    # Direct independent upper check using all projected combinations.
    rows=[{tuple(vector[x].get(p,0) for p in core) for x in G} for G in X]
    assert all(any(map(sum,zip(*t))) for t in product(*rows))
    # Every smaller subset misses at least one witnessed violation set.
    masks=[sum(1<<j for j,c in enumerate(cuts) if p not in c) for p in P]
    for group in combinations(masks,len(core)-1):
        m=(1<<len(cuts))-1
        for mask in group:m &= mask
        assert m
    return core

def run():
    report={}
    for i,X in grids():
        report[i]=[minimum(X,s) for s in (False,True)]
        print(i,report[i],flush=True)
    (out/'cores.json').write_text(json.dumps(report,indent=2)+'\n')

if __name__=='__main__':run()
