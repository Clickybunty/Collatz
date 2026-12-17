"""Exact maximum cost injection on finite arithmetic progressions."""
from collections import defaultdict

def optimum(R,W):
    n=len(R)
    order=[s if w<=0 else s[::-1] for s,w in zip(R,W)]
    V=defaultdict(int)
    U=[w*s[0] for w,s in zip(W,order)]
    match={}
    x=[None]*n
    for start in range(n):
        S={start}
        T={}
        while True:
            # At most n-1 occupied prices. The first n values in cost order suffice.
            delta,i,y=min((U[i]+V.get(y,0)-W[i]*y,i,y) for i in S
                          for y in order[i][:n] if y not in T)
            assert delta>=0
            for j in S:U[j]-=delta
            for z in T:V[z]+=delta
            T[y]=i
            if y not in match:
                while y is not None:
                    j=T[y];match[y]=j
                    x[j],y=y,x[j]
                break
            S.add(match[y])
    cert=dict(x=x,u=U,v=[[y,c] for y,c in V.items() if c])
    verify(R,W,cert)
    return cert

def verify(R,W,cert):
    x=cert['x'];u=cert['u'];v=dict(cert['v'])
    assert len(set(x))==len(x)==len(u)==len(R)==len(W)
    assert all(c>=0 for c in v.values())
    for i,(r,w) in enumerate(zip(R,W)):
        assert x[i] in r
        s=r if w<=0 else r[::-1]
        # Check all priced edges, then the best zero-price edge.
        for y,c in v.items():
            if y in r:assert u[i]+c>=w*y
        for y in s:
            if y not in v:
                assert u[i]>=w*y
                break
    total=sum(u)+sum(v.values())
    assert total==sum(w*y for w,y in zip(W,x))
    return total

def objectives(w):
    b=[4-2**w[j-1] for j in range(len(w))]
    return {'negF':[-1]*len(w),'C':b,'D':[t-1 for t in b],'negD':[1-t for t in b]}

def solve(w,R):
    return {key:optimum(R,W) for key,W in objectives(w).items()}

def check(w,R,cert):
    vals={key:verify(R,W,cert[key]) for key,W in objectives(w).items()}
    k=len(w)
    return [-vals['negF']-k,vals['C'],k-vals['negD'],k+vals['D']]
