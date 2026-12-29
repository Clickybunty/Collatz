"""Propagation followed by exact minimization of prime conflicts."""
from reserve38 import *

def support(G,p):
    V=[{valuation(x,p) for x in g} for g in G]
    front=[{0}]
    for v in V:front.append({a+b for a in front[-1] for b in v})
    back={0}
    H=[]
    for g,v,fwd in reversed(list(zip(G,V,front))):
        H.append([x for x in g if any(-a-valuation(x,p) in back for a in fwd)])
        back={a+b for a in back for b in v}
    return H[::-1]

def propagate(X,P):
    G=X;steps=[]
    while True:
        count=sum(map(len,G))
        for p in P:
            T=support(G,p)
            if T!=G:
                steps.append([p,[(i,x) for i,g in enumerate(G) for x in g if x not in T[i]]])
                G=T
            if not all(G):return steps,True
        if sum(map(len,G))==count:return steps,False

def run():
    data=json.loads((out/'controls.json').read_text())
    res={}
    for i,d in data.items():
        X=d['X']
        P=primes(X)
        steps,empty=propagate(X,P)
        ans=dict(steps=steps,empty=empty)
        res[i]=ans
        if empty:
            core=sorted(set(p for p,r in steps))
            for p in core[:]:
                if propagate(X,[t for t in core if t!=p])[1]:core.remove(p)
            if len(core)<=12:
                for p in core[:]:
                    if not zero(X,[t for t in core if t!=p]):core.remove(p)
                assert not zero(X,core)
                drops={p:zero(X,[t for t in core if t!=p]) for p in core}
                assert all(drops.values())
                ans.update(core=core,drops=drops)
            print(i,core,flush=True)
    (out/'propagation.json').write_text(json.dumps(res)+'\n')
if __name__=='__main__':run()
