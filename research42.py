"""Exact residue coverage, odd positive starts n >= 7000. No floating point."""
from collections import Counter
from itertools import product
from pathlib import Path
import json
if not __debug__:
    raise RuntimeError("Enable assertions")
out=Path('research/round42')
B=6
M=1024*729
def step(x):
    y=3*x+1
    a=(y&-y).bit_length()-1
    return y>>a,a
def words(b,limit):
    if b==0:
        yield ()
    else:
        for a in range(1,limit-b+2):
            for v in words(b-1,limit-a):
                yield (a,)+v
def affine(w):
    s=r=0
    for a in w:
        r=3*r+(1<<s)
        s+=a
    return s,r
def safe(w):
    return all(2**sum(w[:j])<3**j for j in range(1,len(w)+1))
def check():
    for t in (0,1,1000,10**24):
        x,z=7+4096*t,3+4096*t
        for i,j in zip([1,1,2,3,4],[1,4,2,2,2]):
            x,a=step(x)
            z,b=step(z)
            assert (a,b)==(i,j)
        assert x==z==1+486*t
        x=79+128*t
        z=(27*x+11)//32
        y=x
        for j in [1,1,1,3]:
            y,a=step(y)
            assert j==a and y>x
        assert z<x and step(z)==(y,1)
    for r in range(1,51):
        n=3**r*((-pow(3**r,-1,2**(r+1)))%2**(r+1))
        assert n%3**r==0 and n%2**(r+1)==2**(r+1)-1
        y=n
        for _ in range(r):
            y,a=step(y)
            assert a==1
    assert [((2**a)*7-1)//3 for a in range(2,12,2)]==[9,37,149,597,2389]
    assert step(1)==(1,2) and affine((2,2))==(4,7)
    assert step(27)[0]==41 and step(41)[0]==31
    assert affine((1,1,3))==(5,19)
    for x,y,a in [(1,1,3),(19,31,1),(31,49,1),(49,19,3),(11,19,1)]:
        assert 3*x+5==2**a*y
    for x,p in [(2267,5),(3455,7),(755,11)]:
        assert (step(x)[0]-13)%(385//p)==0 and (step(x)[0]-13)%p
    x=7279
    for i in range(46):
        x,a=step(x)
        if i==37: assert x==17063
    assert a==3
    x=n=1008932249296231
    for i in range(559):
        x,a=step(x)
        assert (x<n)==(i==558)
    for i in range(1,7):
        a=(3**i).bit_length()
        assert 21001**i < 7000**i*2**a
        assert (7000*2**i-3**i+2**i)*2**a >= 3**i*7000*2**i
    assert step(3)[0]==step(13)[0]==5
def families():
    # If no direct descent within six steps, all forward prefix sums obey the roof.
    for u in words(B,9):
        if not safe(u):
            continue
        A,C=affine(u)
        mod=2**(A+1)
        r=((2**A-C)*pow(3**B,-1,mod))%mod
        yield u,r,mod
def classify():
    check()
    classes={}
    result=Counter()
    examples={}
    sums=Counter()
    for u,r,mod in families():
        # A representative for each simultaneous pair of residues.
        cells={j:None for j in range(729)}
        for i,b in product(range(B+1),range(1,B+1)):
            a,c=affine(u[:i])
            for w in words(b,(3**b).bit_length()-1):
                s,g=affine(w)
                P,Q,E=2**s*3**i,2**a*3**b,2**s*c-2**a*g
                if P>Q:
                    assert (P-Q)*7000+E>=0
                    continue
                if P==Q:
                    assert E>=0 or E%3**b
                    continue
                assert (Q-P)*7000>E and P*7000+E>0
                # P n + E == 0 mod 3^b
                d=3**min(i,b)
                if E%d: continue
                mod3=3**b//d
                res=(-E//d*pow(P//d,-1,mod3))%mod3
                for j in range(res,729,mod3):
                    if cells[j] is None: cells[j]=(i,b,w)
        for j,cert in cells.items():
            n=r+mod*((j-r)*pow(mod,-1,729)%729)
            if n<7000: n+=mod*729
            assert n>=7000
            key='open' if cert is None else ('inverse' if cert[0]==0 else 'side')
            if cert:
                i,b,w=cert
                y=n
                for a in u[:i]:
                    y,t=step(y)
                    assert t==a
                s,g=affine(w)
                z,rem=divmod(2**s*y-g,3**b)
                assert not rem and 0<z<n and z%2
                x=z
                for a in w:
                    x,t=step(x)
                    assert a==t
                assert x==y
                sums[f'{i},{b}']+=1024//mod
                if key=='side' and str(n%3) not in examples:
                    examples[str(n%3)]=dict(n=n,z=z,u=u,w=w,i=i,y=y)
            for v in range(n% (mod*729),M,mod*729):
                assert v not in classes
                classes[v]=key
            result[key]+=1024//mod
    result['direct']=M//2-len(classes)
    assert all(v%2 for v in classes)
    assert result['open']>0
    return dict(counts=dict(result),pairs=dict(sums),examples=examples,modulus=M,
                remainingBy9=dict(Counter(v%9 for v,k in classes.items() if k=='open')))
if __name__=='__main__':
    out.mkdir(exist_ok=True)
    data=classify()
    print(data)
    (out/'families.json').write_text(json.dumps(data,indent=2)+'\n')
