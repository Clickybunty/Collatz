"""Independent finite regression tests. No imports from mathematical project scripts."""
from fractions import Fraction as Q
from itertools import combinations
from math import gcd
from catalog44 import dump

def step(n):
    v=3*n+1
    return v//(v & -v)

def path(n,k):
    for _ in range(k):
        n=step(n)
    return n

def verify():
    if not __debug__: raise RuntimeError
    # Verify affine words for all t>=0 by computing intercept and slope exactly.
    def word(a,b,w):
        for d in w:
            x,y=3*a+1,3*b
            assert x%(2**(d+1))==2**d and y%(2**(d+1))==0
            a,b=x>>d,y>>d
        return a,b
    cases=[(79,128,[1,1,1,3],67,108,[1]),
           (1731,2916,[1],1215,2048,[1]*5+[2,3]),
           (7,4096,[1,1,2,3,4],3,4096,[1,4,2,2,2])]
    for a,b,w,c,d,v in cases:
        assert 0<c<a and 0<d<=b and word(a,b,w)==word(c,d,v)
    sets=[{n for n in range(144) if n%m==r and (i not in (2,3) or n%2)}
          for i,(m,r) in enumerate([(2,0),(4,1),(3,2),(9,4),(16,3)])]
    covers={''.join('ABCDE'[i] for i in idx):len(set.union(*(sets[i] for i in idx)))
            for size in range(1,6) for idx in combinations(range(5),size)}
    assert covers['ABCD']==124 and covers['ABCDE']==129
    # Independent exhaustive enumeration of all smaller odd seeds for small CRT cases.
    checks=[]
    for u in range(2,6):
        for I in range(u,8):
            for R in range(1,5):
                mod=2**(I+2)*3**R
                def accepts(n):
                    for j in range(1,I+1):
                        v=3*n+1
                        if v & -v != 2**(1+(j==u)): return False
                        n=step(n)
                    return True
                roots=[n for n in range(1,mod,2*3**R) if accepts(n)]
                assert len(roots)==1
                n=roots[0]
                first={}
                for z in range(1,n,2):
                    for b in range(I+R+1):
                        first[z]=min(first.get(z,b),b)
                        z=step(z)
                assert all(first.get(path(n,i),I+R+1)>i+R for i in range(I+1))
                checks.append((u,I,R,n))
    # Count distinct fibres and test the centred rank inequality on all prefixes.
    for N in range(4,61):
        seen=set()
        predicted=0
        prod=Q(1)
        k=0
        for x in range(N,601):
            if gcd(x,6)!=1: continue
            seen.add(step(x))
            predicted+=1
            for m,r,b in [(4,1,1),(16,5,5)]:
                p=(x-b)//m
                predicted-=int(p>=N and p%6==r and m*p+b==x)
            assert predicted==len(seen)
            k+=1
            prod*=Q(3*x+1,3*x)
            assert prod**9*(N-3)<=N+6*((k+1)//2)-3
    a,b,c=Q(892,1000),Q(887,1000),Q(243,1024)
    assert 3*Q(27,32)**20<a**20 and Q(2,3)*Q(3125,3456)**20<b**20
    def H(u,v,j):
        return 32*u**j/(1-u)+c**j/(1-c)+31*v**j/(1-v)
    comparison={str(j):[str(H(u,v,j)) for u,v in [(Q(27,32),Q(3125,3456)),(a,b)]]
                for j in [0,12,30,40,50,60]}
    assert H(a,b,50)<Q(1661,1000)<2<H(Q(27,32),Q(3125,3456),50)
    dump('checks.json',dict(shell=comparison,affine=cases,unions=covers,adaptive=checks,
        fibreIntervals='4 <= N <= 60, N <= X <= 600',rank='all coprime-to-six prefixes'))
    print(len(checks),covers)

if __name__=='__main__': verify()
