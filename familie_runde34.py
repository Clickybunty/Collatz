"""Finite checks for the variable-length proof, no search for new windows."""
from pruefe_runde34 import root,check,json,F
from math import gcd

def act(x,w):
    for a in w: x=(3*x+1)*pow(2,-a,35)%35
    return x

def verify():
    a=[1,2]*12
    b=[2,1]+a[2:]
    delta=(act(0,b)-act(0,a))%35
    assert gcd(delta,35)==1
    for x in range(35):
        assert (act(x,a)-act(0,a))%35==x
        assert (act(x,b)-act(x,a))%35==delta
        assert len({act(x,a*j+b*(34-j)) for j in range(35)})==35
    for kind in 'AB':
        t=json.loads((root/(kind+'.json')).read_text())
        i,n=t['i'],t['n']
        p=t['w'][:i+5]
        Q=check(kind)['Q']
        assert p[-1]==2 and Q%2**(sum(p[:12])+1)==0
        assert 1<F(3**len(p),2**sum(p))<16
        for m in (10000,50000):
            k=len(p)+3*m+816+128
            S=(3**k).bit_length()
            v,r=divmod(S-sum(p)-4*m-34*36-128*3,3)
            assert 0<v<m and r in range(3)
            tail=[3+r]+[3]*127
            assert len({act(0,a*j+b*(34-j)+tail) for j in range(35)})==35
            print(kind,k,S,m-v,v,r)
    print('translations',act(0,a),act(0,b),'difference',delta)

if __name__=='__main__': verify()
