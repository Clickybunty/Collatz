"""Independent forward pass for k=58 after the exact suffix enumeration."""
from pilot39 import dp, out, tick
from rest37 import pair
from functools import lru_cache
from collections import Counter
from itertools import product
import json

@lru_cache(200000)
def joint(X,a,Y,b,Z):
    if not dp.hit(Y,b,Z):
        return False
    if a==b:
        return dp.two(X,a,Y,Z)
    return len(Y)>150 or pair(X,Y,Z,a,b) is not None

@lru_cache(200000)
def triple(H,e,X,c,Y,a,G):
    if len(H)*len(X)*len(Y)>3000:return True
    for h,x,y in product(H,X,Y):
        i=(x<<e)-3*h-1
        j=(y<<c)-3*x-1
        z,r=divmod(3*y+1-i-j,1<<a)
        if r or z not in G or len({h,x,y,z})<4:continue
        if e==c and i!=j or c==a and j!=-i-j or e==a and i!=-i-j:continue
        return True
    return False

def solve(S,Z,B,P,Q,tail,deep=False):
    n=47
    w,p=dp.forward(n,7)
    s0=sum(w)
    # Before processing j: assigned through j-1, two grids of history.
    d={(s0,w[-1],None,None,None,None,None):(1,1,1,1)}
    edges=0
    for j in range(7,52):
        r=j-7
        t=51-j
        nxt={}
        @lru_cache(None)
        def options(s,a):
            if j==51:
                return [(B,range(Z,Z+1))] if s==S else []
            F=Z<<(S-s)
            l=max(49,-(-(p[-1]*3**r)//(1<<(s-s0))),-(-(F*n**t)//(3*n+1)**t),
                  -(-(n*3**j)//(1<<s)))
            u=min((p[-1]*(3*n+1)**r)//(n**r<<(s-s0)),F//3**t,
                  n*(3*n+1)**j//(n**j<<s))
            if l>u:return []
            res=[]
            for b in range(1,min(S-s-t+1,(3*u+1).bit_length()-1)+1):
                G=dp.grid(l,u,a,b)
                if G:res.append((b,G))
            return res
        for (s,a,Y,c,X,e,H),(l,m,u,v) in d.items():
            for b,G in options(s,a):
                edges+=1
                if X and not joint(X,c,Y,a,G):continue
                if Y and not X and not dp.hit(Y,a,G):continue
                if H and not triple(H,e,X,c,Y,a,G):continue
                if j==51:
                    if l*p[-1]<=m*Z<<(S-s0) and v*Z<<(S-s0)<=u*p[-1]:
                        return [j,edges,True]
                    continue
                key=(s+b,b,G,a,Y,c if deep else None,X if deep else None)
                low,den,hi,dhi=l*(3*G[-1]+1),m*G[-1],u*(3*G[0]+1),v*G[0]
                if key in nxt:
                    L,M,top,V=nxt[key]
                    if L*den<low*M:low,den=L,M
                    if top*dhi>hi*V:hi,dhi=top,V
                nxt[key]=(low,den,hi,dhi)
        if not nxt:return [j,edges,False]
        d=nxt

def run():
    dp.tick=tick
    stat=Counter()
    cand=dp.compute(58,47,92,stat,suffix_check=lambda c:c)
    assert len(cand)==310
    rows=[]
    for i,c in enumerate(cand):
        ans=solve(*c)
        extra=solve(*c,deep=True) if ans[-1] else None
        rows.append([c[-1],ans,extra])
        if extra:print('deep',extra)
        if i%20==0 or ans[-1]:print(i,ans,flush=True)
    assert all(not (extra or ans)[2] for tail,ans,extra in rows)
    (out/'forward.json').write_text(json.dumps(rows)+'\n')
    print(Counter(r[1][0] for r in rows),sum(r[1][1] for r in rows))

if __name__=='__main__':run()
