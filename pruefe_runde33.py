"""Exact local certificates. Run without -O. M4 is a separate final option."""
import json
from pathlib import Path
import sys
from matrix32 import W200 as a
from fractions import Fraction as F
from math import ceil, floor, gcd
from itertools import product

def domain(N,i,depth=1,m=1,profile='A'):
    t=F(3**i,2**sum(a[:i]))
    l=max(N+2,ceil(N*t))
    h=floor(N*t*(F(2**sum(a),3**len(a)) if profile=='A' else (1+F(1,3*N))**i))
    d=3**depth
    r=0
    for b in a[i-depth:i]:
        r=(3*r+1)*pow(2,-b,d)%d
    u=0
    for b in a[:i]:
        u=(3*u+1)*pow(2,-b,m)%m
    step=2**(1+a[i])
    first=pow(3,-1,step)*(step//2-1)
    return [x for x in range(l+(first-l)%step,h+1,step) if x%d==r and x%m==u]

def search(profile='A'):
    for N in [4991,1919,2687,4223]:
        for m in [1]+[p for p in range(5,50) if N%p==0]:
            for depth in range(1,6):
                for i in range(depth+1,len(a)-4):
                    if a[i]!=a[i+1]: continue
                    D=2**a[i]
                    X,Y,Z=[domain(N,i+j,depth if j!=1 else 1,m if j!=1 else 1,profile) for j in range(3)]
                    if not (X and Y and Z): continue
                    U=[(x,(3*x+1)//D) for x in X if (3*x+1)//D in Y]
                    V=[(y,(3*y+1)//D) for y in Y if (3*y+1)//D in Z]
                    if U and V and not any((3*x+D*z)%(3+D)==0 and (3*x+D*z)//(3+D) in Y for x in X for z in Z):
                        yield N,m,depth,i,a[i-1:i+3],X,Y,Z,U,V

def path(w):
    b=c=p=s=0
    for v in w:
        b=3*b+(2**s if v==1 else 0)
        c=3*c+(2**s if v==2 else 0)
        p=3*p+2**s
        s+=v
    return 3**len(w),2**s,p,b,c

def pairs(N=4991):
    for m in [5,7,11,13,17,19,23,29,31]:
        rows=[]
        for i in range(2,190):
            for j in range(i+2,i+8):
                if set(a[i:j])!={1,2}: continue
                A,D,P,b,c=path(a[i:j])
                if gcd(b,c)!=1 or not b*c%m:continue
                X,Z=[domain(N,l,1,1,'B') for l in [i,j]]
                if not X or not Z or len(X)*len(Z)>100:continue
                vals={(D*z-A*x-P)*pow(b,-1,m)%m for x in X for z in Z}
                if len(vals)==m:continue
                for h,t,v,s,y in rows:
                    if t<i-1 and v==c*pow(b,-1,m)%m and not s&vals and y!=(b,c) and len(s)>1 and len(vals)>1:
                        return m,h,t,i,j,v,s,vals,y,(b,c)
                rows.append((i,j,c*pow(b,-1,m)%m,vals,(b,c)))


def pos():
 for N in [4991,1919,2687,4223]:
    for i in range(2,197):
        if a[i]!=a[i+1]:continue
        X,Y,Z=[domain(N,j,1,1,'B') for j in [i,i+1,i+2]]
        D=2**a[i]
        L=[(x,y) for x in X for y in Y if D*y==3*x+1]
        R=[(y,z) for y in Y for z in Z if D*z==3*y+1]
        if not L or not R:continue
        join=[(x,y,z,D*y-3*x-1) for x,y,z in product(X,Y,Z) if (D+3)*y==3*x+D*z]
        if join and max(t[-1] for t in join)<0:
            s=next(((x,y,z,D*y-3*x-1,D*z-3*y-1) for x,y,z in product(X,Y,Z) if D*y>3*x and D*z>3*y),None)
            if s: return N,i,D,X,Y,Z,L,R,join,s

def order_check():
    n,i,D,X,Y,Z,Ls,Rs,j,s=pos()
    assert (n,i,D)==(4991,77,2)
    assert j==[(5147,7715,11567,-12),(5159,7727,11579,-24)]
    assert s==(5147,7727,11591,12,0)
    for k in [77,78,79]:
        t=F(3**k,2**sum(a[:k]))
        assert floor(t*(4991+F(k,3)))==floor(t*4991*(1+F(1,14973))**k)
    return dict(i=i,X=X,Y=Y,Z=Z,left=Ls,right=Rs,joined=j,positive_split=s)


def controls():
    from matrix32 import costs
    for hs in [(12,13),(14,12),(10,10,10,10,25),(14,12,12,11,16),(10,10,10,10,35)]:
        w=sum((L*4+H*j for j in hs),())
        g=2**sum(w)-3**len(w)
        b=sum(3**(len(w)-1-i)*2**sum(w[:i]) for i in range(len(w)))
        x=F(b,g)
        heights=[]
        for v in w:
            heights.append(x)
            x=(3*x+1)/2**v
        assert x==heights[0] and g>0 and b%g and min(heights)<900
        width=max(heights)-min(heights)
        assert width<costs(w)[0]
        print(hs,len(w),g%25,b%25,heights.index(min(heights)),floor(min(heights)),floor(width))


def cuts(N,i,depth,m):
    X,Y,Z=[domain(N,i+j,d,t,'B') for j,d,t in [(0,depth,m),(1,1,1),(2,1,m)]]
    assert a[i:i+2]==(1,1) and i+3<len(a)-1 and N%m==0
    left=[(x,y) for x,y in product(X,Y) if 2*y==3*x+1]
    right=[(y,z) for y,z in product(Y,Z) if 2*z==3*y+1]
    assert left and right and max(X)<min(Y) and max(Y)<min(Z)
    assert not {x%5 for x in X}&{z%5 for z in Z}
    split=[(x,y,z,2*y-3*x-1,2*z-3*y-1) for x,y,z in product(X,Y,Z)]
    assert all(l!=r and l%12==r%12==0 for x,y,z,l,r in split)
    assert len({l for *_,l,r in split})>1 and len({r for *_,l,r in split})>1
    return dict(N=N,i=i,depth=depth,m=m,X=X,Y=Y,Z=Z,left=left,right=right,
                split_count=len(split),split_example=split[0])

def mus():
    # Fixed positive odd variables and 5y=3x+2z
    witness=[(13139,19727,29609),(13193,19769,29633),(13159,19739,29609),
             (13175,19739,29585),(13175,19787,29705),(13175,19751,29615),
             (13175,19755,29625)]
    for j,(x,y,z) in enumerate(witness):
        conditions=[x>=13158,x<=13192,x%9==8,z>=29605,z<=29687,z%8==1,z%3==2]
        assert sum(conditions)==6 and not conditions[j] and 5*y==3*x+2*z
        assert x%2==y%2==z%2==1 and 0<x<y<z
    assert [x for x in range(13158,13193) if x%18==17]==[13175]
    assert all(z%5 for z in range(29605,29688) if z%24==17)
    return witness

def prime():
    out=[]
    for l,r in [(1,7),(7,1),(7,7)]:
        X,Y,Z=[domain(4991,j,1,m,'B') for j,m in zip([134,135,136],[l,1,r])]
        sol=[(x,y,z,2*y-3*x-1) for x,y,z in product(X,Y,Z) if 5*y==3*x+2*z]
        assert bool(sol)==(l*r==7)
        out.append([l,r,sol[:1]])
    return out

def matrix(N):
    m,u,v,s,t,c,V,W,b1,b2=pairs(N)
    assert not V&W and m>1 and v+1<s and t+1<len(a)
    out=[]
    for i,j,expected in [(u,v,V),(s,t,W)]:
        A,D,p,b,d=path(a[i:j])
        assert gcd(b,d)==1 and (d-c*b)%m==0
        X,Z=[domain(N,l,1,1,'B') for l in [i,j]]
        R=[D*z-A*x-p for x,z in product(X,Z)]
        assert {r*pow(b,-1,m)%m for r in R}==expected
        e=R[0]*pow(b,-1,d)%d
        f=(R[0]-b*e)//d
        assert b*e+d*f==R[0]
        if N==4991:
            E,F0=(1092,-2952) if i==25 else (9996,-46968)
            assert E%12==F0%24==0 and E*b+F0*d==R[0]
        out.append(dict(i=i,j=j,X=X,Z=Z,b=b,d=d,R=R,res=sorted(expected),point=[e,f]))
    det=b1[0]*b2[1]-b1[1]*b2[0]
    assert det and det%m==0
    return dict(N=N,m=m,c=c,det=det,rows=out)

def act(word,x,m):
    for d in word:
        x=(3*x+1)*pow(2,-d,m)%m
    return x

L,H=(1,1,2),(1,1,3)
def blocks():
    for x,e in product(range(25),repeat=2):
        y=x
        for _ in range(4):
            y=(27*y+19+4*e)*pow(16,-1,25)%25
        assert y==(6*x+20+20*e)%25
        assert act(H*5,x,25)==(x+10)%25
    for hs in [(12,13),(14,12),(10,10,10,10,15),(10,10,10,10,10),(14,12,12,11,16)]:
        w=sum((L*4+H*j for j in hs),())
        h=sum(hs)
        for x in range(25):
            assert (act(w,x,5)-x-2*h)%5==0
            if h%5==0:
                q=sum(sum(hs[:i]) for i in range(len(hs)))
                assert (act(w,x,25)-x-5*len(hs)*x-20*len(hs)-10*q-2*h)%25==0
    assert all(act(a[:43]+(2,),x,5)==x for x in range(5))
    for r in (11,51,101,201,501):
        D,A=2**r,3**r
        w=(1,2)*4+(1,)*(2*r)+(2,)*4
        while 2**sum(w)<2*3**len(w):
            w+=H*5
        assert 256*len(w)+1<D**2 and len(w)<100*r
        assert all(act(w,x,5)==x for x in range(5))
        assert not any(w==w[i:]+w[:i] for i in range(1,len(w)) if len(w)%i==0)
        for X,Y,e in [(2*D,2*A,0),(6*D,6*A,0),(6*D,4*A+2*D,-2*D),
                      (4*A+2*D,6*A,-4*A)]:
            assert D*Y==A*X+(A-D)*e and X<Y and X%2==Y%2==0
    for x in range(7):
        assert act(L*6,x,7)==x and act((1,3),x,7)==(x+6)%7
    for j in [40,41,42]:
        T=F(3**j,2**sum(a[:j]))
        assert floor(T*(4991+F(j,3)))==floor(T*4991*(1+F(1,14973))**j)

if __name__=='__main__':
    if not __debug__: raise RuntimeError("Enable assertions")
    cases=[(1919,20,1,1),(2687,20,1,1),(4223,30,1,1),(4991,40,2,1),(4991,134,1,7)]
    data=dict(order=order_check(),cuts=[cuts(*t) for t in cases],mus=mus(),prime=prime(),
              matrix=[matrix(n) for n,_,_,_ in cases[:4]])
    blocks()
    file=Path('research/round33/witnesses.json')
    if '--save' in sys.argv:
        file.write_text(json.dumps(data,indent=2)+'\n',encoding='utf8')
    assert json.loads(file.read_text())==json.loads(json.dumps(data))
    print('K2, MUS, prime, K3 and blocks OK')
    if '--discover' in sys.argv:
        for profile in ['A','B']:
            print(profile,next(search(profile)))
    if '--reference' in sys.argv:
        controls()
        P=sum(3**(len(a)-1-i)*2**sum(a[:i]) for i in range(len(a)))
        G=2**sum(a)-3**len(a)
        assert P%G and all(G*n!=P for n,*_ in cases)
        print('M4 separately: no integer closure')
