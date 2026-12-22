from fractions import Fraction as F
from pathlib import Path
from decimal import Decimal as D,getcontext
import json
assert __debug__
getcontext().prec=60
def logbounds(t):
    x=(t-1)/(t+1)
    assert 0<x<1
    n=48 if x>F(1,1000) else 4
    l=2*sum(x**i/i for i in range(1,2*n,2))
    return l,l+2*x**(2*n+1)/((2*n+1)*(1-x*x))
def dec(x):return D(x.numerator)/D(x.denominator)
q=665
scale=10**22
z=int(D(scale)*D(2)**(-D(1)/q))
assert 2*z**q<scale**q<2*(z+1)**q
def raster(z,up):
    a=scale
    tot=0
    for _ in range(q):
        tot+=min(scale,(10001*a+9999*up)//10000)
        a=(a*z+(scale-1)*up)//scale
    return F(tot,q*scale)
lo,hi=raster(z,0),raster(z+1,1)
a,b=logbounds(F(2));c,d=logbounds(F(3))
k,A=94936,150470
L,H=A*a-k*d,A*b-k*c
assert L>0
for u in range(16000,60000):
    loss=F(5*u,16)
    n=int(dec((k*lo-loss)/3/L-(lo-loss/k)/6))
    if n%4!=3 or n%3==0:continue
    m=(lo-loss/k)/n
    M=(hi-loss/k)/n
    old=k*logbounds(1+m/3)[0]-H
    factor=F(n-1,5*(7*n+1))
    pen=k*M*M/(2*(3+F(1,n))**2)
    tau2=F(n-1,6*n-2)**2
    new=k*logbounds(1+M/3)[1]-L-factor*pen
    if old>tau2*pen and new<0:
        assert (n,u)==(792225515,53030)
        assert hi<F(480,665) and 0<m<=M<1/F(n)
        assert old>F(705,10**19) and old-tau2*pen>F(68,10**20) and new<-F(131,10**20)
        print(n,u,dec(old),dec(new),dec(old-tau2*pen))
        Path('research/round51/budget.json').write_text(json.dumps(dict(k=k,A=A,N=n,u=u,z=z,D0=[str(lo),str(hi)],oldLower=str(dec(old)),newUpper=str(dec(new)),adviceLower=str(dec(old-tau2*pen))),indent=1))
        break
else:raise AssertionError
