"""Independent finite H check. Backward traversal and rational product bounds."""
from fractions import Fraction as F
from math import ceil,floor,prod
from functools import lru_cache
from collections import Counter
import json
from pathlib import Path
if not __debug__: raise RuntimeError("Assertions required")

def connect(a,L,b,R):
    # Solve both directed 2-adic classes at x directly. R is the next interval.
    x,y=L;l,r=R
    x=max(x,ceil(F(l*2**a-1,3)))
    y=min(y,(r*2**a-1)//3)
    if x>y:return False
    # Residue of 3u+1 modulo the outgoing power of the successor
    d=2**(b+1)
    u=pow(3,-1,d)*(2**b-1)%d
    m=d<<a
    t=pow(3,-1,m)*((u<<a)-1)%m
    t+=m*((L[0]-t)*m%3)
    return x+(t-x)%(3*m)<=y

def case(n,A,k,stats):
    h=k//8;q=k-h
    p=n;s0=0;initial=F(1)
    for _ in range(h):
        initial*=F(3*p+1,p)
        p=3*p+1;last=0
        while p%2==0:
            s0+=1;last+=1;p//=2
        if p<=n:return
    # Build a graph storing all possible predecessors, without merging paths in the final check.
    edges={};bounds={}
    states=[(s0,last if h else 1,None)]
    for j in range(h,k):
        nxt=set()
        @lru_cache(None)
        def options(s,a):
            l=max(n+2,ceil(F(p*3**(j-h),2**(s-s0)))) if j>h else p
            r=floor(p*F(3*n+1,n)**(j-h)/2**(s-s0))
            if l>r:return []
            ans=[]
            for b in range(1,A-s-(k-j-1)+1):
                d=2**(b+1)
                z=pow(3,-1,d)*(2**b-1)%d
                z=next(u for u in [z,z+d,z+2*d] if u%3==(-1)**a%3)
                f=l+(z-l)%(3*d);g=r-(r-z)%(3*d)
                if j==0:
                    if b!=1:continue
                    f=g=n
                if f<=g:ans.append((s+b,b,(f,g)))
            return ans
        for s,a,X in states:
            for t,b,Y in options(s,a):
                if X and not connect(a,X,b,Y):continue
                key=(j,t,b,Y);prev=(j-1,s,a,X)
                if X:l,u=bounds[prev]
                else:l=u=initial
                l*=F(3*Y[1]+1,Y[1]);u*=F(3*Y[0]+1,Y[0])
                if key in bounds:
                    L,U=bounds[key];l=min(l,L);u=max(u,U)
                bounds[key]=l,u
                edges.setdefault(key,[]).append(prev)
                nxt.add((t,b,Y))
        if not nxt:return
        states=nxt
    def trace(key,y,L,U,anchor):
        j,s,b,Y=key
        if j<h:
            assert not L*initial<=2**A<=U*initial,(k,n,A)
            return
        l,u=bounds[key]
        if not l*L<=2**A<=u*U:return
        if j>=q:
            z,r=divmod((y<<b)-1,3)
            if r or not Y[0]<=z<=Y[1] or (z-Y[0])%(6<<b):return
            if j==q:anchor=(s-b,z)
            T=(z,z)
        elif anchor:
            S,Z=anchor
            D=Z*2**(S-s+b)
            f=max(Y[0],ceil(D*F(n,3*n+1)**(q-j)))
            g=min(Y[1],D//3**(q-j))
            step=6<<b
            T=(f+(Y[0]-f)%step,g-(g-Y[0])%step)
            if T[0]>T[1]:return
        else:T=Y
        if isinstance(y,tuple) and not connect(b,T,y[0],y[1]):return
        if j==k-1 and h==0 and not connect(b,T,1,(n,n)):return
        stats['branches']+=1
        for prev in edges[key]:
            trace(prev,T[0] if j>q else (b,T),L*F(3*T[1]+1,T[1]),U*F(3*T[0]+1,T[0]),anchor)
    for t,b,Y in states:
        if t==A and ((n<<b)-1)%3==0:trace((k-1,t,b,Y),n,F(1),F(1),None)

if __name__=='__main__':
    stats=Counter()
    for k in range(2,42):
        for A in range(1,2*k):
            if 2**A<=3**k:continue
            n=3
            while (3*n+1)**k>=2**A*n**k:
                if n%3:
                    stats['inputs']+=1
                    case(n,A,k,stats)
                n+=4
        print(k,dict(stats),flush=True)
