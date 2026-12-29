"""Ablation on every raw tuple. The chosen intervals have at most three edges."""
from reserve38 import *
from phases38 import support

def compare(d):
    w=d['w'];X=d['X'];a=d['start'];b=a+d['m'];P=primes(X)
    assert sum(map(len,X))==len(set().union(*X))
    # For single prime feasibility compact equal contributions of the local tuple.
    outside={}
    for p in P:
        S={0}
        for i,G in enumerate(X):
            if a<=i<=b:continue
            S={x+valuation(y,p) for x in S for y in G}
        outside[p]=S
    single={p:support(X,p) for p in P}
    small=[]
    def side(items):
        J=dict(items)
        return all(s*prod(f(J.get(i,g[t])) for i,g in enumerate(X))<=s*2**73
                   for t,s in [(-1,1),(0,-1)])
    @lru_cache(None)
    def prices(items):
        J=dict(items)
        pure=side(items)
        return pure,pure and mix(w,X,J,1) and mix(w,X,J,-1)
    def paths(i):
        return {(x,(3*x+1)>>w[i]) for x in X[i] if (3*x+1)>>w[i] in X[i+1]}
    E=[paths(i) for i in range(45)]
    missing=[i for i in range(5,40) if not ({y for x,y in E[i]}&{x for x,y in E[i+1]})]
    assert all(E) and missing
    for t in product(*X[a:b+1]):
        items=tuple(enumerate(t,a))
        e=[(y<<w[i])-3*x-1 for (i,x),y in zip(items,t[1:])]
        same=all(w[a+i]!=w[a+j] or e[i]==e[j] for i,j in combinations(range(len(e)),2))
        A,B=zip(*(prices((item,)) for item in items))
        C,Dual=prices(items)
        viable=all(x in single[p][i] for i,x in items for p in P)
        bad=next((p for p in P if -sum(valuation(x,p) for x in t) not in outside[p]),0)
        small.append([t,int(same and not sum(e)),int(all(A)),int(all(B)),int(C),int(Dual),
                      int(viable),bad,int(not any(e)),int(all(x in {y for _,y in E[i-1]} and
                          x in {z for z,_ in E[i]} for i,x in items))])
    return dict(missing=missing,rows=small)

if __name__=='__main__':
    data=json.loads((out/'controls.json').read_text())
    res={}
    for i,d in data.items():
        res[i]=compare(d)
        print(i,len(res[i]['rows']),flush=True)
    (out/'comparison.json').write_text(json.dumps(res,separators=(',',':'))+'\n')
