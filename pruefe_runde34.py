"""Independent Cartesian verification of the published certificates."""
import json,sys
from fractions import Fraction as F
from itertools import product,accumulate,groupby
from math import floor,ceil,prod,lcm
from pathlib import Path
from collections import Counter

root=Path('research/round34')
if not __debug__: raise RuntimeError('Assertions required')

def check(kind):
    t=json.loads((root/(kind+'.json')).read_text())
    w,n,i,s,H=[t[k] for k in ('w','n','i','s','H')]
    S=list(accumulate(w,initial=0))
    k=len(w)
    assert k==306 and S[k]==485 and min(w)>0 and S[i]==s and w[i-1:i+5]==H
    assert n>900 and n%2 and n%3 and 1<F(2**485,3**306)<=(1+F(1,3*n))**306
    assert w[-1]==3 and (8*n-1)%9 in (3,6)
    assert all(w!=w[j:]+w[:j] for j in range(1,k))
    x=n
    for j,a in enumerate(w):
        y=3*x+1
        if y%(2<<a)!=1<<a: break
        x=y>>a
        assert x>n
    fail=j
    assert 12<=fail<i-1
    for p in (5,7):
        x=n
        for a in w: x=(3*x+1)*pow(2**a,-1,p)%p
        assert x==n%p
    T=[F(3**j,2**S[j]) for j in range(k)]
    U=[floor(n*tj*(1+F(1,3*n))**j) for j,tj in enumerate(T)]
    M=max(U)
    assert min(T)==1 and M==t['M']
    back=n
    for rev,a in enumerate(reversed(w)):
        back,r=divmod((back<<a)-1,3)
        if r or back%3==0: break
    assert rev==(1 if kind=='A' else 2)
    starts=[j for j in range(k) if w[j]==1 and w[j-1]>1]
    assert starts==[row[0] for row in t['starts']]
    for j,r,y,z in t['starts']:
        assert 1<=r<=6 and w[j:j+r]==[1]*r and w[j+r]>1
        assert (y+1)%(4<<r)==2<<r and (z+1)<<r==(y+1)*3**r
        assert n<=y<z<=M and (j or y==n)
    best=0
    for l in range(k):
        c=Counter(tuple(w[(j+b)%k] for b in range(l)) for j in range(k))
        if len(c)==k: break
        for seq,num in c.items():
            for m in range(l+1):
                best=max(best,(2<<sum(seq[m:]))*3**m*((3*(num-1))//2))
    assert best==t['cost'][0]<=M-n
    A=w[i:i+4]
    assert len(set(A[:2]))==2 and set(A[:2])==set(A[2:])
    X=[]
    Q=3*2**(S[i+4]+max(w[i:i+5])+1)
    for j in range(i,i+5):
        assert floor(T[j]*(n+F(j,3)))==U[j] and n*T[j]>=n+2
        assert (Q*T[j])%(3*(2<<w[j]))==0
        X.append([x for x in range(ceil(n*T[j]),U[j]+1)
                  if (3*x+1)%(2<<w[j])==1<<w[j] and (x*2**w[j-1])%3==1])
    def errors(path,a):
        return [(y<<d)-3*x-1 for x,y,d in zip(path,path[1:],a)]
    halves=[[p for p in product(*X[j:j+3]) if errors(p,A[j:j+2])==[0,0]] for j in (0,2)]
    assert all(halves)
    paths=[]
    positive=[]
    removed={}
    split=None
    for p in product(*X):
        e=errors(p,A)
        if min(e)>=0:
            positive.append(e)
            if not split: split=p
        a,b=[e[A.index(d,2)] for d in A[:2]]
        tests=[e[0]==a,e[1]==b,min(e[0],a)>=0,min(e[1],b)>=0]
        if sum(tests)==3: removed.setdefault(str(tests.index(False)),(p,e))
        if all(tests[:2]): paths.append((p,e[:2]))
    assert split and paths
    front=[min(X[0])]
    for a,Y in zip(A,X[1:]):
        front.append(min(y for y in Y if y<<a>3*front[-1]))
    rear=[max(X[-1])]
    for a,Y in zip(reversed(A),reversed(X[:-1])):
        rear.append(max(y for y in Y if 3*y<rear[-1]<<a))
    rear.reverse()
    assert tuple(front)==split
    if kind=='B':
        assert front[2]==rear[2]==32017 and 4*rear[2]-3*front[1]-1==0
        assert min(4*u-3*front[2]-1 for u in X[3] if 4*u>3*front[2])==24
    assert len(positive)==(78 if kind=='A' else 2)
    if kind=='A': assert len(removed)==4
    else: assert positive==[[36,0,24,24],[0,0,24,24]]
    for j in range(4):
        for l in range(j+1,5):
            W=[3**(l-1-b)*2**sum(A[j:b]) for b in range(j,l)]
            B=2**sum(A[j:l])*X[l][-1]-3**(l-j)*X[j][0]-sum(W)
            costs=Counter()
            for v,a in zip(W,A[j:l]): costs[a]+=v*6*2**a
            assert B>=max(costs.values())
    E=sorted(set(tuple(v) for _,v in paths))
    assert all(max(col)>=0 for col in zip(*E)) and all(min(v)<0 for v in E)
    if kind=='A': assert max(a+b for a,b in E)==-24
    else: assert E==[(-12,72),(48,-72)] and all(sum(col)>=0 for col in zip(*E))
    steps=0
    for x in X[0]:
        for a,Y in zip(A,X[1:]):
            steps+=1
            x,r=divmod(3*x+1,2**a)
            if r or x not in Y: break
        else: raise AssertionError
    return dict(X=X,halves=halves,split=split,rear=rear,errors=errors(split,A),paths=paths,positive=len(positive),
                drop=removed,first_failure=fail,cartesian=prod(map(len,X)),
                triples=prod(map(len,X[:3])),direct_steps=steps,Q=Q)

def controls():
    assert 2*11==3*7+1 and 3*37+1==16*7
    assert not any(2*z>33 and 27*z<16*37 and z%12==11 for z in range(1,38))
    for (x,y,z),ds in [((1,1,1),(4,4,4)),((F(19,5),F(31,5),F(49,5)),(2,2,8))]:
        for v,u,D in zip((x,y,z),(y,z,x),ds):
            assert 3*v+1==D*u
    for n,j,q in [(31,20,10),(671,54,44)]:
        x=n
        for _ in range(j): x=3*x+1 if x%2 else x//2
        assert x==n*q
    assert max(a+b for a,b in [(-24,12),(12,-24)])==-12
    assert list(map(sum,zip((-12,12),(12,-12))))==[0,0]
    W=[(5111,7703,11591),(5141,7721,11591),(5139,7715,11579),
       (5147,7739,11627),(5147,7727,11597),(5147,7723,11587)]
    def test(x,y,z):
        return [x>=5139,x%4==3,x%3==2,z<=11623,z%4==3,z%3==2]
    for j,(x,y,z) in enumerate(W):
        assert 0<x<y<z and x*y*z%2 and 2*y-3*x==2*z-3*y>0
        assert test(x,y,z)==[k!=j for k in range(6)]
    for D,h,m in product([2,4,8,16,32],range(1,14),range(41)):
        L,U=7,7+m*h
        q=lcm(h,D+3)
        d=(U-L)//q*q
        pred=(D-3)*(L if D<3 else U)+(D*D if D<3 else 9)*d//(D+3)
        assert pred==max((D*D*z-9*x)//(D+3) for x in range(L,U+1,h)
                         for z in range(L,U+1,h) if (3*x+D*z)%(D+3)==0)
    # Full middle box. x is bounded by the sign, z then forced.
    drops={}
    for y in range(7715,7749,12):
        for x in range(1,(2*y-1)//3+1,2):
            z=(5*y-3*x)//2
            if z%2==0: continue
            key=''.join(str(j) for j,b in enumerate(test(x,y,z)) if not b)
            drops.setdefault(key,(x,y,z))
    return {k:v for k,v in drops.items() if not any(set(h)<set(k) for h in drops)}

if __name__=='__main__':
    data={kind:check(kind) for kind in 'AB'}
    data['middle']=controls()
    file=root/'certificates.json'
    if '--save' in sys.argv: file.write_text(json.dumps(data,indent=2)+'\n')
    assert json.loads(file.read_text())==json.loads(json.dumps(data))
    for k,r in data.items(): print(k,r)
