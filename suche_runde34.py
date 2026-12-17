"""Deterministic discovery, integer arithmetic throughout."""
from random import Random
from itertools import product
from collections import Counter
import json
from pathlib import Path

def prefix(n):
    x=n
    a=[]
    for _ in range(12):
        t=3*x+1
        b=(t&-t).bit_length()-1
        x=t>>b
        if x<=n: return
        a.append(b)
    if '1111111' not in ''.join(str(min(b,9)) for b in a): return a

def box(n,j,s,p,a):
    low=max(n+2,((3**j*n-1)>>s)+1)
    high=(n*(3*n+1)**j//n**j)>>s
    d=2<<a
    r=pow(3,-1,d)*(d//2-1)%d
    r+=d*(((-1)**p-r)*d%3)
    return range(low+(r-low)%(3*d),high+1,3*d)

def exact(X,A):
    for x in X[0]:
        path=[x]
        for a,Y in zip(A,X[1:]):
            y,r=divmod(3*path[-1]+1,1<<a)
            if r or y not in Y: break
            path.append(y)
        else: yield path

def greedy(X,A):
    path=[X[0][0]]
    for a,Y in zip(A,X[1:]):
        z=next((x for x in Y if x<<a>3*path[-1]),None)
        if z is None: return
        path.append(z)
    return path

def joint(X,A):
    for x,y,z in product(*X[:3]):
        e=(y<<A[0])-3*x-1
        f=(z<<A[1])-3*y-1
        g,h=(e,f) if A[2]==A[0] else (f,e)
        u,r=divmod(3*z+1+g,1<<A[2])
        if r or u not in X[3]: continue
        v,r=divmod(3*u+1+h,1<<A[3])
        if not r and v in X[4]: yield (e,f),(x,y,z,u,v)

def classify(S):
    if any(min(t)>=0 for t in S) or any(max(c)<0 for c in zip(*S)): return
    # positive first and positive second determine incompatible slopes
    if any(x*v>=y*u for x,y in S if x>0 for u,v in S if v>0): return 'B'
    return 'A'

def discover():
    rng=Random(3401)
    ns=[n for n in range(901,50002,2) if prefix(n)]
    count=Counter()
    for trial in range(200000):
        n=rng.choice(ns)
        i=rng.randint(40,240)
        s=(3**i).bit_length()-1-rng.randrange(3)
        a,b=rng.sample([1,2,3],2)
        A=[a,b]+rng.choice([[a,b],[b,a]])
        H=[rng.randint(1,4)]+A+[rng.randint(1,4)]
        X=[]
        for j in range(5):
            Y=box(n,i+j,s+sum(A[:j]),H[j],H[j+1])
            if not 0<len(Y)<=35: break
            X.append(Y)
        if len(X)<5: continue
        count['box']+=1
        if not next(exact(X,A[:2]),None) or not next(exact(X[2:],A[2:]),None): continue
        count['half']+=1
        if not greedy(X,A) or next(exact(X,A),None): continue
        count['candidate']+=1
        S=set(dict(joint(X,A)))
        if not S: continue
        kind=classify(S)
        if kind:
            count[kind]+=1
            if count[kind]<=100:
                print(trial,n,i,s,H,kind,len(S),[len(y) for y in X],flush=True)
                yield dict(trial=trial,n=n,i=i,s=s,H=H,kind=kind,count=dict(count))
        if min(count['A'],count['B'])>=100: break
    print(count)

if __name__=='__main__':
    for t in discover(): pass
