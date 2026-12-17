"""Exact interval stability and CRT construction for five transfer templates."""
from fractions import Fraction as Q
from pathlib import Path
from itertools import accumulate
from math import gcd
import json

root=Path('research/round35')
templates={'20A':(414872,414945),'20Bplus':(101404,101499),
           'cost_plain':(134728,134853),'cost_strictlink':(451164,451283),
           'cost_gaplink':(318715,318838)}

def parameters(h,H,L):
    i=5*h+1
    s=(3**i).bit_length()-3
    pref=[(3**(j+1)).bit_length()-(3**j).bit_length() for j in range(h)]+[1,1,2]*h
    g=sum(pref)
    v=s-g-H[0]-2*h
    assert 0<v<h
    assert 4*2**s<3**i<8*2**s
    # one exact prefix class modulo 2^(g+1)
    n=1;m=2
    for b in reversed(pref):
        m<<=b
        n=((n<<b)-1)*pow(3,-1,m)%m
    d=3**(2*h+1)
    n+=m*((1-n)*pow(m,-1,d)%d)
    step=m*d
    def path(N):
        x=N
        for j,b in enumerate(pref,1):
            x,r=divmod(3*x+1,2**b)
            assert not r and x>N and x%2 and x%3
            if j==h:p=x
        return p
    if n==1:n+=step
    p=path(n)
    # alpha*T_i = x_h * 3^(i-h) / 2^(s-S_h)
    sh=g-4*h
    den=2**(s-sh)
    V=p*3**(i-h)
    inc=3**i*step//2**sh
    M=3072*den
    G=gcd(inc,M)
    assert Q(G,den)==Q(3,2**(s-g-1))<Q(1,4)
    t=((L*den-V)//G)*pow(inc//G,-1,M//G)%(M//G)
    N=n+step*(t+M//G)
    a=Q(path(N)*2**sh,3**h)
    assert 0<a-N<=Q(h,3)
    assert abs((a*Q(3**i,2**s)-L+1536)%3072-1536)<Q(1,4)
    assert N%d==1
    return N.bit_length()

def test():
    db=json.loads((root/'certificates.json').read_text())
    for name,(L,U) in templates.items():
        H=json.loads((root/(name+'.json')).read_text())['H']
        assert 72<=U-L<=126 and H[0] in (3,4)
        T=[Q(3**j,2**sum(H[1:j+1])) for j in range(6)]
        assert min(T)*(U-L-Q(1,2))>50
        for j,(t,X) in enumerate(zip(T,db[name]['X'])):
            step=6<<H[j+1]
            assert t*3072%step==0
            assert X==list(range(X[0],X[-1]+1,step))
            assert X[0]-step<t*(L-Q(1,4))<t*(L+Q(1,4))<=X[0]
            assert X[-1]<=t*(U-Q(1,4))<t*(U+Q(1,4))<X[-1]+step
        print(name,L,U,[parameters(h,H,L) for h in (256,1024,5000)])

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    test()
