"""Two exact realizations of the R49 relaxation, with endpoint and capacity controls."""
from itertools import combinations
from fractions import Fraction as F
import json
from pathlib import Path
assert __debug__
def rows(N,x,t,s):
    for w in combinations(range(1,s),t-1):
        if all((2**j*N**(i+1)<=(3*N+1)**i*x and 3**(t-i)<2**(s-j)) for i,j in enumerate(w,1)):
            d=(0,)+w+(s,)
            B=sum(3**(t-1-i)*2**d[i] for i in range(t))
            yield B,tuple(b-a for a,b in zip(d,d[1:]))
def table(N,x,t,s,M):
    # recurrence indexed by last prefix sum and offset residue
    T={(0,0):(0,0,1)}
    for j in range(1,t+1):
        H={}
        for (u,r),(lo,hi,num) in T.items():
            for v in range(u+1,s+1):
                if j==t:
                    if v!=s:continue
                elif 2**v*N**(j+1)>(3*N+1)**j*x or 3**(t-j)>=2**(s-v):continue
                z=(v,(3*r+2**u)%M)
                L,A,c=H.get(z,(3*hi+2**u,0,0))
                H[z]=min(L,3*lo+2**u),max(A,3*hi+2**u),num+c
        T=H
    return {r:v for (_,r),v in T.items()}
def walk(x):
    y=3*x+1
    return (y&-y).bit_length()-1,y//(y&-y)
def endpoint(N,x,w):
    a,z=walk(x)
    b=w[-1]
    y,m=divmod(2**b*N-1,3)
    if a!=w[0] or m or y%3==0 or min(z,y)<=N or len({N,x,z,y})!=4:return False
    # interior even sources must still be free and >= 2N
    t=len(w)-2
    s=sum(w[1:-1])
    target=F(2**s*(y+1),3**t*(z+1))
    cap=F(1)
    v=2*N
    reserved={2**i*u for d,u in [(a,z),(b,N)] for i in range(1,d)}
    for _ in range(s-t):
        while v%3==0 or v in reserved:v+=2
        cap*=F(v+2,v+1)
        v+=2
    return 1<=target<=cap and (s==t or target>1)
def analyze(N,x,t,s,b,p):
    R=2**s*N-3**t*x
    W=dict(rows(N,x,t,s))
    T={}
    for M in [1,2**b,3**p,2**b*3**p]:
        H=table(N,x,t,s,M)
        for r,v in H.items():
            A=[z for z in W if z%M==r]
            assert (min(A),max(A),len(A))==v
        assert sum(v[2] for v in H.values())==len(W)
        T[M]=H.get(R%M)
    V={z:w for z,w in W.items() if (z-R)%(2**b*3**p)==0}
    H=[z for z,w in V.items() if endpoint(N,x,w)]
    return dict(data=[N,x,t,s,b,p],R=R,tests=T,joint=V,chain=H,
        delta=min((abs(z-R) for z in V),default=None),full=min((abs(z-R) for z in W),default=None))
if __name__=='__main__':
    A=analyze(7,113,5,12,3,2)
    assert sorted(A['joint'])==[421,493,565,709,781,925] and A['delta']==288
    B=analyze(7+243*120000,113+4096*120000,5,12,3,2)
    assert A['tests']==B['tests']
    more=[]
    for n,z,R,dev in [(1051,17713,637,72),(295,4969,853,72),(43,721,925,0)]:
        for i in [0,1,10000]:
            d=analyze(n+2916*i,z+49152*i,5,12,3,2)
            assert d['tests']==A['tests'] and d['R']==R and d['delta']==dev
            assert len(d['chain'])==6
            more.append(d)
    for d in [A,B]+more:
        z=d['data'][1]
        path=[z]
        for j in range(5):path.append(walk(path[-1])[1])
        d['actual']=path
        if d['R']==925:assert path[-1]==d['data'][0]==min(path) and len(set(path))==6
    print(A,more[6])
    Path('research/round50/rest.json').write_text(json.dumps([A,B]+more,indent=2)+'\n')
