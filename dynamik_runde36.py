"""Layered price bounds over all depth words, including nonprimitive ones."""
from anker_runde36 import anchors,forward,grid
from naht_runde36 import save,Counter
from math import prod,gcd
from functools import lru_cache

def hit(X,a,Y):
    # solve 3x+1 = 2^a y for intersecting arithmetic progressions
    g=3*X.step;d=Y.step<<a
    l=3*X[0]+1;r=Y[0]<<a
    m=gcd(g,d)
    if (r-l)%m:return False
    s=l+g*((r-l)//m*pow(g//m,-1,d//m)%(d//m))
    period=g*d//m
    lo=max(l,r);hi=min(3*X[-1]+1,Y[-1]<<a)
    return lo+(s-lo)%period<=hi

def compute(k,n,A,stats):
    h=k//8
    v=forward(n,h)
    if not v:return
    stats['prefix']+=1
    w,p=v
    s0=sum(w);x=p[-1]
    aa=prod(3*u+1 for u in p[:-1]);bb=prod(p[:-1])
    layer={(s0,w[-1] if h else 0,None):(aa,bb,aa,bb)}
    before=[]
    for j in range(h,k):
        nxt={}
        @lru_cache(None)
        def options(s,a):
            l=max(n+2,1+(x*3**(j-h)-1)//(1<<(s-s0))) if j>h else x
            r=x*(3*n+1)**(j-h)//(n**(j-h)<<(s-s0))
            if l>r:return []
            choices=[]
            for b in range(1,min(A-s-k+j+1,(3*r+1).bit_length()-1)+1):
                if j==k-1 and s+b!=A:continue
                Y=grid(l,r,a,b) if j else (range(n,n+1) if b==1 else [])
                if Y and (j!=k-1 or hit(Y,b,range(n,n+1))):choices.append((s+b,b,Y))
            return choices
        for (s,a,X),(l,m,u,v) in layer.items():
            for key in options(s,a):
                Y=key[2]
                if X and not hit(X,a,Y):continue
                i,t=Y[-1],Y[0]
                low,b,high,c=l*(3*i+1),m*i,u*(3*t+1),v*t
                if key in nxt:
                    L,B,H,C=nxt[key]
                    if L*b<low*B:low,b=L,B
                    if H*c>high*C:high,c=H,C
                nxt[key]=low,b,high,c
        if not nxt:return
        before.append(layer)
        layer=nxt
        stats['states']+=len(layer)
    stats['path']+=1
    if any(l<=m<<A and v<<A<=u for l,m,u,v in layer.values()):
        stats['open']+=1
        stats.setdefault('example',[n,A])
        def backward(key,depth,y,P,Q):
            s,b,Y=key
            z,r=divmod((y<<b)-1,3)
            if r or z not in Y:return False
            P*=3*z+1;Q*=z
            for prev,(l,m,u,v) in before[-depth].items():
                t,a,X=prev
                if t!=s-b or not hit(X,a,range(z,z+1)):continue
                if depth==h:
                    if l*P<=m*Q<<A and v*Q<<A<=u*P:
                        cand.add((s-b,z,b,P,Q))
                        found.append(prev)
                        return False
                elif backward(prev,depth+1,z,P,Q):return True
            return False
        cand=set();found=[]
        if h:
            for key in layer:backward(key,1,n,1,1)
        if cand:
            stats['survivors']=stats.get('survivors',[])+[[n,A]]
            stats['suffixes']+=len(cand)
            for S,Z,B,P,Q in sorted(cand):
                q=k-h
                @lru_cache(None)
                def tighter(j,key):
                    s,a,X=key
                    t=q-j
                    D=Z<<(S-s+a)
                    lo=max(X[0],1+(D*n**t-1)//(3*n+1)**t)
                    hi=min(X[-1],D//3**t)
                    U=range(lo+(X[0]-lo)%X.step,hi+1,X.step)
                    if not U:return
                    if j==h:return U,aa*(3*x+1),bb*x,aa*(3*x+1),bb*x
                    values=None
                    for prev in before[j-h]:
                        if prev[0]!=s-a:continue
                        z=tighter(j-1,prev)
                        if not z or not hit(z[0],prev[1],U):continue
                        _,l,m,u,v=z
                        if values:
                            L,M,H,V=values
                            if L*m<l*M:l,m=L,M
                            if H*v>u*V:u,v=H,V
                        values=l,m,u,v
                    if values:
                        l,m,u,v=values
                        return U,l*(3*U[-1]+1),m*U[-1],u*(3*U[0]+1),v*U[0]
                def split(j,key,y,N,D,U,V,path):
                    val=tighter(j,key)
                    if not val or not hit(val[0],key[1],y):return
                    G,l,m,u,v=val
                    if l*N>m*D<<A or u*U<v*V<<A:return
                    stats['split']+=1
                    if stats['split']>300000:raise OverflowError
                    if j==h:
                        stats['rest']=stats.get('rest',[])+[[n,A,[key[1]]+path]]
                        return
                    for prev in before[j-h]:
                        if prev[0]==key[0]-key[1]:
                            split(j-1,prev,G,N*(3*G[-1]+1),D*G[-1],U*(3*G[0]+1),V*G[0],[key[1]]+path)
                for prev in before[-h]:
                    if prev[0]!=S:continue
                    res=tighter(q-1,prev)
                    if not res or not hit(res[0],prev[1],range(Z,Z+1)):continue
                    _,l,m,u,v=res
                    if l*P<=m*Q<<A and v*Q<<A<=u*P:
                        stats['v2']=stats.get('v2',[])+[[n,A,S,Z,B]]
                        split(q-1,prev,range(Z,Z+1),P,Q,P,Q,[])
                tighter.cache_clear()

if __name__=='__main__':
    out={}
    for k in range(2,42):
        stats=Counter()
        for n,A in anchors(k):compute(k,n,A,stats)
        out[k]=dict(stats)
        print(k,out[k],flush=True)
    save('dynamic',out)
