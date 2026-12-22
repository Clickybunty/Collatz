"""Exact directed bounds. All rounding is outwards."""
from fractions import Fraction as F
from math import gcd
from pathlib import Path
import json
assert __debug__
out=Path('research/round49')
def logbox(k,A):
    z=F(2**A-3**k,2**A)
    assert 0<z<1
    s=z+z*z/2+z**3/3
    d=10**18
    return F(int(s*d),d),F(int((s+z**4/(4*(1-z)))*d)+1,d)
def grid(q,w):
    # integer lower root (binomial via exact power)
    d=10**12
    a=int(2**(1/q)*d)
    while a**q>=2*d**q:a-=1
    while (a+1)**q<2*d**q:a+=1
    v=d
    top=0
    sums=[F(0)]
    for j in range(q):
        top+=min(d, -(-w.numerator*d*d//(w.denominator*v)))
        price=min(F(1,2),max(F(1,3),F(v,3*d)/w))
        sums.append(sums[-1]+price)
        v=v*a//d
    def cost(k,p,b=11):
        z=max(0,F((k-p)*q,k*(b+1)))
        i=int(z)
        return F(k,q)*(sums[i]+(z-i)*(sums[i+1]-sums[i]))
    return F(top,d*q),cost,a
caps={}
for t in [2500,2750,2800,2900,2950,2975,2990,2999]:
    x=(3000*10001)**665
    y=(t*10000)**665
    n=(x//y).bit_length()
    assert y*2**(n-1)<=x<y*2**n
    caps[t]=n
assert caps[2950]==17
k,A=47468,75235
l,h=logbox(k,A)
assert gcd(k,A)==1 and h*k<F(69,100)
w=F(10001,10000)
c0,p0,a0=grid(665,w)
c1,p1,a1=grid(k,1/(1-h))
def tests(N):
    e=(N-1)//(2*3**11)
    p=min(12+e,(2*e+48)//3)
    return dict(previous=(F(480*k,665),(F(30*(k-p),12)-F(33*k,665))/87),
        rank=(F(480*k,665),p0(k,p)),both=(k*c0,p0(k,p)),period=(k*c1,p1(k,p)))
tab={}
step=2*3**11
assert 3*1050000000*l>F(480*k,665)>k*c0>k*c1
for j in range(1050000000//step+1):
    for name,(c,p) in tests(j*step+1).items():
        x=(c-p)/(3*l)
        if x>j*step+1:tab[name]=min((j+1)*step, -(-x.numerator//x.denominator)-1)+1
for key,n in tab.items():
    c,p=tests(n-1)[key]
    assert 3*(n-1)*h+p<c
assert tab['previous']==1005841384
print(tab,caps,float(c0),float(c1))
# Witness for the aggregate relaxation
k2,A2,N=190537,301994,600000000007
l2,h2=logbox(k2,A2)
v=13412
c=8*k2-5*A2-v
b17=(k2-12*v-17*c)//5
b12=v-c-b17
assert min(b12,b17,c)>0 and 12*b12+17*b17+29*c==k2
assert 46*k2<=665*v<=47*k2 and v<=22*c
u=g=38108
Q=15243
assert N%4==3 and N%3 and 3*N*h2+Q<c0*k2
assert 3*N*l2>(k2-u)/2+F(u,4) and 3*N*h2<k2-F(u,2)
for b in range(1,100):
    e=(N-1)//(2*3**b)
    P=min(b+1+e,(2*e+4*(b+1))//3)
    assert k2<=P+u+b*g
assert 3*g>k2//2 and 6*g>=k2 and Q>=p0(k2,k2-2*g,1)
d=dict(caps=caps,thresholds=tab,roots=[a0,a1],rates=[str(c0),str(c1)],K=[str(l),str(h)],
    witness=dict(k=k2,A=A2,N=N,M=3*N-2,v=v,m=v,c=c,J=c,E=c,r=0,n12=b12,n17=b17,g=g,u=u,Q=Q,K=[str(l2),str(h2)]))
print(d['witness'])
(out/'bounds.json').write_text(json.dumps(d,indent=2)+'\n')
