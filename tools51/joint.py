from dp import *
from fractions import Fraction as F
from math import prod
assert __debug__
out=Path('research/round51')
c=json.loads((out/'branches.json').read_text())[1]
assert c['N']==31 and c['j']==4
C,states=bounds(c,5,lambda i,d,u:d if 4<=i<=5 else 0)
assert len(C)==70 and sum(r[-1] for r in C)==148 and all(not a<=c['R']<=b for _,_,a,b,_ in C)
control={}
for j in [0,*range(1,9)]:
    rows,_=bounds(c,5,lambda i,d,u:d if i==j else 0)
    control[j]=sum(a<=c['R']<=b for _,_,a,b,_ in rows)
    assert control[j]>0
X=[31,47,71,107,161,121,91,137,103,155,223,335,521,391,587,881,661]
Y=[step(x)[1] for x in X]
assert len(set(X))==len(set(Y))==17 and all(x%3 for x in X+Y)
s=B=0
for i,x in enumerate(X[4:]):
    if i:
        assert (31<<s)*31**i<=94**i*161 and 3**(13-i)<2**(23-s)
    B=3*B+2**s;s+=step(x)[0]
assert (B-c['R'])%216==0 and s==23
assert set(X)-set(Y)=={223,521} and set(Y)-set(X)=={233,503}
T=sorted(set([*X[:6],*X[-5:],F(651,20),41,62,93,124]))
D=lambda t:sum((x<=t)-(y<=t) for x,y in zip(X,Y))
assert all(D(t)==0 for t in T) and D(223)==1 and D(503)==-1
assert sum(abs(a-b) for a,b in zip(sorted(X),sorted(Y)))==28
a,b=json.loads((out/'hall.json').read_text())
def slopes(X,g):
    v=[g]
    for x in X[:20]:
        p=2**step(x)[0]
        if 3*v[-1]%(2*p):break
        v.append(3*v[-1]//p)
    return v
g=3*2**32;h=32*3**18
assert slopes(a,g)[20]==slopes(b,h)[3]
assert h<g and 20*g<21*h
Y10,Y5a,Y5b=[json.loads((out/'models.json').read_text())[k] for k in ['X10','X5a','X5b']]
P,Q=[sum((m[k]*v for m,v in zip([Y10,Y5a,Y5b],[161,4,46])),[]) for k in ['X','Y']]
assert prod(P)==prod(Q) and sorted(P)!=sorted(Q)
assert all(sum(x**i for x in P)==sum(y**i for y in Q) for i in [1,2])
lag=[]
for j in range(1,665):
    p=3**j;z=2**(p.bit_length()-1)
    r=F(z,p);R=F(2*z*4000000**j,12000001**j)
    assert r<1<R
    val=(1+r*R)/(r+R)
    lag.append((10**10*val.numerator+val.denominator-1)//val.denominator)
C0=F(665*10**10+2*sum((664-i)*v for i,v in enumerate(lag)),665**2*10**10)
assert 1/C0-1==F(1111388741901,27982361258099)>F(397,10000)
assert len(P)==1860 and 65 in P and 65 not in Q
assert all(a[i]!=b[i] for i in range(26))
assert all(2*x<=3**i*(X[0]+1)*2//2**i-2 for i,x in enumerate(X))
print('coefficient',1/C0-1,float(1/C0-1),control)
(out/'joint.json').write_text(json.dumps(dict(C=C,states=states,single=control,X=X,Y=Y,T=list(map(str,T)),B=B,lag=lag,variance=str(1/C0-1)),indent=1))
