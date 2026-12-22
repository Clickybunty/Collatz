"""Bounded exact adversarial checks. No random assumptions."""
from pathlib import Path
import json
from fractions import Fraction as F
from math import gcd,lcm,prod
from residue import walk
assert __debug__
out=Path('research/round50')
def v(x,p):
    assert x
    a=0
    while x%p==0:x//=p;a+=1
    return a
def T(x):return (3*x+1)//2 if x%2 else x//2
def P(r,x):return (3**r-2**(r+2))*x+3**r-2**r
def block(x,r):
    assert x%27==20 and v(x+1,2)==r
    y=x
    for i in range(r+2):
        assert (y%2==1)==(i<r)
        y=T(y)
        assert (y%27==20)==(i==r+1)
    assert y>x and P(r,y)*2**(r+2)==3**r*P(r,x)
    assert v(4*y+1,3)==r+1
    return y
def sample(word):
    # Compose the block affine maps. Odd final state fixes one extra bit.
    a,b,d=1,0,1
    for r in word:
        a,b,d=3**r*a,3**r*b+(3**r-2**r)*d,d*2**(r+2)
    x=20+27*(((d-a*20-b)*pow(27*a,-1,2*d))%(2*d))
    first=x
    path=[x]
    for i,r in enumerate(word):
        y=block(x,r)
        if i+1<len(word) and (s:=word[i+1])!=r:
            for p,k in [(2,0),(3,1)]:
                assert v(P(r,y),p)==min(r,s)+k if p==2 else v(P(s,y),p)==min(r,s)+k
            assert v(P(r,x),2)==r+2+min(r,s)
            assert v(P(s,y),2)>=s+3
        path.append(y)
        x=y
    assert a*first+b==d*x
    return dict(word=word,path=path)
series=[sample([r]*j) for r in range(4,10) for j in range(1,6)]
series.extend([sample([4,5]*8),sample([4+i.bit_count()%2 for i in range(32)]),sample([64,4,50,5,4])])
assert series[1]['path']==[13007,16463,20837]
# Polynomials at a fixed centre, with primes beyond 2 and 3
r=12
D=P(r,1)-P(r,0)
B=P(r,0)
primes=[2,3,5,7,13]
m=prod(primes)**20
mod=m*2**(8*(r+2))
assert gcd(D,mod)==1
x=(-B*pow(D,-1,mod))%mod
features=[]
for j in range(9):
    features.append([x%91]+[v(w,p) for w in [x,x+1,x*x+2*x+5,17*x+65] for p in primes])
    if j<8:x=block(x,r)
assert all(f==features[0] for f in features)
def off(word):
    b=s=0
    for j in word:b=3*b+2**s;s+=j
    return b
def hole(t,b,p):
    n=t-2;d=max(1,b)
    c=1+2*3**(p+t)
    L=2*3**p
    while 2**L<=c:L+=2*3**p
    s=2*n+d+L+2
    low=[2]*n+[d,L+2]
    high=[2]*n+[d+L,2]
    A=off(low);B=off(high)
    R=A+2**(2*n+d)*(c-1)
    M=2**b*3**p
    assert A<R<B and A%M==B%M==R%M
    N=R*pow(2**s,-1,3**t)%3**t
    while N<4000000:N+=3**t*max(1,(4000000-N)//3**t)
    while N%4!=3 or ((2**s*N-R)//3**t)%3==0:N+=3**t
    X=(2**s*N-R)//3**t
    X0=(2**s*N-A)//3**t
    assert X0%M==X%M and 2**s*N-3**t*X==R
    for word in [low,high]:
        S=0
        for i,j in enumerate(word):
            assert 2**S*N**(i+1)<=(3*N+1)**i*X and 3**(t-i)<2**(s-S)
            S+=j
    def path(x):
        trace=[x];w=[]
        for _ in low:
            a,x=walk(x)
            w.append(a);trace.append(x)
        return w,trace
    w0,l=path(X0);w1,q=path(X)
    assert w0==low and l[-1]==N==min(l) and len(set(l))==t+1 and q[-1]!=N
    assert w1[:-1]==low[:-1]
    return dict(t=t,b=b,p=p,d=d,c=c,L=L,s=s,N=N,X=X,X0=X0,A=A,B=B,R=R,word=w1)
holes=[hole(t,b,p) for t,b,p in [(2,0,0),(3,2,1),(5,3,2),(11,6,3),(20,13,4),(40,32,5)]]
# Parity and endpoint loss on open prefixes, also generalized affine maps
for x in range(1,601,2):
    n=x;A=B=0;rat=F(1);shift=F(1)
    for k in range(1,26):
        a,y=walk(x)
        rat*=F(3*x+1,4*x)
        for j in range(1,a):shift*=F(2**j*y+2,2**j*y+1)
        B=3*B+2**A;A+=a
        assert B-(2**A-3**k)*n==2**A*(y-n)
        assert rat*4**k*n==2**A*y and shift==F(2**A*(y+1),3**k*(n+1))
        x=y
for w,nums,d in [([2],[1],1),([1,1,3],[19,31,49],5),([1,1,1,2,3],[227,347,527,797,601],13)]:
    for x,y,a in zip(nums,nums[1:]+nums[:1],w):assert 3*x+d==2**a*y
    assert (2**sum(w)-3**len(w))*nums[0]==d*off(w)
farey=[]
for N,k,h in [(7,5,3),(4000000,7621,4458),(2**39,190537,111457)]:
    q=pow(h,-1,k);p=(q*h-1)//k
    assert q*h-k*p==1 and 2**(p+q)<3**q and 2**(h+k)>3**k
    assert (2*N+1)**(h-p)*2**(k-q)>(N+1)**(h-p)*3**(k-q)
    assert (2*N+1)**h*2**k<(N+1)**h*3**k
    farey.append([N,k,h,p,q,h-p,k-q])
(out/'checks.json').write_text(json.dumps(dict(gates=series,features=features,holes=holes,
    farey=farey,openPrefixes=7500),indent=2)+'\n')
print(len(series),len(holes),features[0])
