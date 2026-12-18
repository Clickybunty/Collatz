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

from fractions import Fraction
import time, json, tracemalloc, gc
from pathlib import Path
if not __debug__: raise RuntimeError("Enable assertions")

def tick(stats):
    if stats['edges']>=1000000 or time.monotonic()-start>=1800:raise TimeoutError
    stats['edges']+=1

def two(X,a,Y,Z):
    # x -> y -> z. Constrain y by two congruences, including the inverse.
    l=max(Y[0],(3*X[0]+(1<<a))>>a,((Z[0]<<a)+1)//3)
    r=min(Y[-1],(3*X[-1]+1)>>a,((Z[-1]<<a)-1)//3)
    if l>r:return False
    # only a few candidates in small grids, otherwise solve in index coordinates
    t=Y[0];d=Y.step
    for A,B,M in [(1<<a,3*X[0]+1,3*X.step),(3,(Z[0]<<a)-1,Z.step<<a)]:
        g=gcd(A*d,M)
        if (B-A*t)%g:return False
        t+=d*((B-A*t)//g*pow(A*d//g,-1,M//g)%(M//g))
        d*=M//g
    return l+(t-l)%d<=r

def merge(parts,stats):
    res=[]
    for a,b in sorted(parts):
        if res and res[-1][1]>=a:res[-1]=(res[-1][0],max(b,res[-1][1]))
        else:res.append((a,b))
    stats['components']+=len(res)
    stats['peakComponents']=max(stats['peakComponents'],len(res))
    if len(res)>32:
        stats['coarsened']+=1
        return [(res[0][0],res[-1][1])]
    return res

def compute(k,n,A,stats,*,suffix_check=None):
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
                tick(stats)
                Y=key[2]
                if X and not hit(X,a,Y):continue
                i,t=Y[-1],Y[0]
                low,b,high,c=l*(3*i+1),m*i,u*(3*t+1),v*t
                if key in nxt:
                    L,B,H,C=nxt[key]
                    if L*b<low*B:low,b=L,B
                    if H*c>high*C:high,c=H,C
                stats["linked"]+=1
                stats["bits"]=max(stats["bits"],low.bit_length(),high.bit_length())
                nxt[key]=low,b,high,c
        if not nxt:return
        before.append(layer)
        layer=nxt
        stats['states']+=len(layer)
    stats['path']+=1
    if any(l<=m<<A and v<<A<=u for l,m,u,v in layer.values()):
        stats['open']+=1
        stats.setdefault('example',[n,A])
        def backward(key,depth,y,P,Q,tail):
            tick(stats)
            s,b,Y=key
            z,r=divmod((y<<b)-1,3)
            if r or z not in Y:return False
            if z<=n or z%3==0 or z in p or z in tail:return False
            tail=(z,)+tail
            P*=3*z+1;Q*=z
            for prev,(l,m,u,v) in before[-depth].items():
                t,a,X=prev
                if t!=s-b or not hit(X,a,range(z,z+1)):continue
                if depth==h:
                    if l*P<=m*Q<<A and v*Q<<A<=u*P:
                        cand.add((s-b,z,b,P,Q,tail))
                        found.append(prev)
                        return False
                elif backward(prev,depth+1,z,P,Q,tail):return True
            return False
        cand=set();found=[]
        if h:
            for key in layer:backward(key,1,n,1,1,())
        if cand:
            stats['survivors']=stats.get('survivors',[])+[[n,A]]
            stats['suffixes']+=len(cand)
            if suffix_check is not None:
                return suffix_check(sorted(cand))
            for S,Z,B,P,Q,tail in sorted(cand):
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
                    if j==h:
                        r=Fraction(aa*(3*x+1),bb*x)
                        return U,[(r,r)]

                    parts=[]
                    for prev in before[j-h]:
                        if prev[0]!=s-a:continue
                        z=tighter(j-1,prev)
                        if not z:continue
                        tick(stats)
                        if not hit(z[0],prev[1],U):continue
                        parts.extend(z[1])
                    if parts:
                        low=Fraction(3*U[-1]+1,U[-1]);high=Fraction(3*U[0]+1,U[0])
                        return U,merge([(l*low,u*high) for l,u in parts],stats)
                def split(j,key,y,L,R,path,after=None,depth=None):
                    val=tighter(j,key)
                    if not val:return
                    tick(stats)
                    G,parts=val
                    if not hit(G,key[1],y):return
                    if after is not None and depth==key[1] and not two(G,depth,y,after):
                        stats['M3']+=1
                        return
                    if parts[0][0]>R or parts[-1][1]<L:return
                    if not any(l<=R and L<=u for l,u in parts):
                        stats['gap']+=1
                        return
                    stats['split']+=1
                    if j==h:
                        stats.setdefault('rest',[]).append([n,A,w+path,list(tail)])
                        return
                    L=L*G[0]/(3*G[0]+1);R=R*G[-1]/(3*G[-1]+1)
                    for prev in before[j-h]:
                        if prev[0]==key[0]-key[1]:
                            split(j-1,prev,G,L,R,[prev[1]]+path,y,key[1])
                for prev in before[-h]:
                    if prev[0]==S:
                        goal=Fraction(Q<<A,P)
                        split(q-1,prev,range(Z,Z+1),goal,goal,[prev[1]])
                tighter.cache_clear()

def run():
    global start
    dest=Path('research/round37')
    dest.mkdir(exist_ok=True,parents=True)
    records={}
    for k in range(2,51):
        gc.collect()
        tracemalloc.start()
        start=time.monotonic()
        stats=Counter()
        batch=list(anchors(k))
        for index,(n,A) in enumerate(batch):
            try:compute(k,n,A,stats)
            except TimeoutError:
                stats['pending']=batch[index:]
                break
        stats['inputs']=len(batch)
        stats['ms']=round(1000*(time.monotonic()-start))
        stats['bytes']=tracemalloc.get_traced_memory()[1]
        tracemalloc.stop()
        records[k]=dict(stats)
        print(k,stats['edges'],stats['M3'],len(stats.get('rest',[])),stats['ms'],flush=True)
        (dest/'pilot.json').write_text(json.dumps(records,indent=1)+'\n')
if __name__=='__main__':run()
