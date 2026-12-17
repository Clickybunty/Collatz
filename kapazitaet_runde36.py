"""Exact product and injective assignment tests; toy coupled budget search."""
from naht_runde36 import *
from fractions import Fraction as Q
from math import prod
from suche_runde35 import domain

def price(w,Y,j):
    # Prove every y has a simultaneous injection by reserving all other minima.
    a=[x[0] for x in Y]
    assert len(set(a))==len(a)
    for i,L in enumerate(Y):
        if i!=j:assert a[i] not in Y[j]
    # Stronger upper bound than needed: all values including y free.
    num=prod(3*x+1 for x in a)
    den=prod(a)
    assert num<den<<sum(w)
    result=dict(j=j,y=[Y[j].start,Y[j].stop,Y[j].step],minima=a,num=str(num),den=str(den),A=sum(w))
    return result

def costs(w,Y,j):
    from zuordnung_runde35 import objectives
    c={}
    for k,W in objectives(w).items():
        p=[g[-1 if x>0 else 0] for g,x in zip(Y,W)]
        fixed=p[:j]+p[j+1:]
        assert len(set(fixed))==305 and not set(fixed)&set(Y[j])
        c[k]=sum(x*y for x,y in zip(p,W))-p[j]*W[j],W[j]
    return c

def toy():
    # one variable, directed classes, no V2 claim
    rng=Random(3606)
    for t in range(50000):
        w=[1,1,1,1,2]
        for _ in range(2):w[rng.randint(1,4)]+=1
        n=rng.choice([7,11,19,23,31])
        if n not in domain(n,n,w[-1],1):continue
        L=[[n]]+[list(domain(n+2,300,w[i-1],w[i])) for i in range(1,5)]
        j=rng.randint(1,4)
        a=[rng.choice(g[:4]) for g in L]
        def evalx(x):
            z=a[:];z[j]=x
            d=5+sum((3-2**w[i-1])*u for i,u in enumerate(z))
            return d,Q(prod(3*u+1 for u in z),256*prod(z))
        vals=[x for x in L[j] if x not in a[:j]+a[j+1:]]
        if len(set(a[:j]+a[j+1:]))!=4 or len(vals)<2:continue
        x,y=vals[0],vals[-1]
        l,r=evalx(x),evalx(y)
        if l[0]*r[0]>=0 or not l[1]>1>r[1]:continue
        for sign in (-1,1):
            for m in range(20,10001):
                B=Q(m+1,m)
                if max(B**(-sign*l[0])*l[1]**sign,B**(-sign*r[0])*r[1]**sign)<1:
                    a[j]=x
                    return dict(w=w,a=a,j=j,y=y,m=m,p=-sign,q=sign,t=t)
    raise AssertionError

def run():
    report={}
    for name,d in list(data())+[(f.stem,json.loads(f.read_text()) ) for f in sorted(root.glob('seam*.json'))]:
        w=d['w'];Y=xs(w,d['n'],d['h'])
        if all(Y):
            j=d['i']+(4 if name.startswith('seam') else 2)
            report[name]=price(w,Y,j)
            if name.startswith('seam'):report[name]['affine']=costs(w,Y,j)
    print(len(report))
    report['mixed']=toy()
    print(report['mixed'])
    save('prices',report)
if __name__=='__main__':run()
