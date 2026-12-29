"""Independent recheck of all grids, single-prime witnesses and minimal cores."""
from pathlib import Path
from math import prod,isqrt
from fractions import Fraction as F
from collections import Counter
import json
from itertools import product, combinations
from verify37 import boxes,factor
if not __debug__:raise RuntimeError
root=Path("research/round38")
def read(name):return json.loads((root/(name+".json")).read_text())

def valuation(x,p):
    m=0
    while x%p==0:x//=p;m+=1
    return m

def vp(x,p):return valuation(3*x+1,p)-valuation(x,p)
def primes(x):
    for p in range(2,isqrt(x)+1):
        if x%p==0:
            yield p
            while x%p==0:x//=p
    if x>1:yield x

def verify_path(X,t):
    assert len(t)==len(X)==len(set(t)) and all(x in G for x,G in zip(t,X))

def impossible(X,P):
    # Independent exhaustive enumeration after projecting duplicate cells.
    rows=[{tuple(vp(x,p) for p in P) for x in G} for G in X]
    return all(any(sum(v) for v in zip(*seq)) for seq in product(*rows))

def check():
    C=read('controls');M=read('propagation');R=read('comparison')
    minimum=read('minimum')
    assert set(C)==set(minimum)==set(M)==set(R)
    sizes=Counter()
    counts=Counter()
    for i,d in C.items():
        w=d['w'];X=list(map(list,boxes(d['n'],w)))
        assert X==d['X'] and sum(map(len,X))==len(set().union(*X))
        P={p for G in X for x in G for z in [x,3*x+1] for p in primes(z) if p>=5}
        core=minimum[i]['core']
        assert set(core)<=P and impossible(X,core)
        # Bit j means that assignment j satisfies this prime balance.
        W=minimum[i]['witnesses']
        for t in W:verify_path(X,t)
        masks=[]
        for p in P:
            values={x:vp(x,p) for G in X for x in G}
            masks.append(sum(1<<j for j,t in enumerate(W) if not sum(map(values.get,t))))
        for subset in combinations(masks,len(core)-1):
            common=(1<<len(W))-1
            for mask in subset:common &= mask
            assert common
        sizes[len(core)]+=1
        primal=d['prime']
        assert P==set(map(int,primal['witness']))
        for p,t in primal['witness'].items():
            verify_path(X,t)
            assert not sum(vp(x,int(p)) for x in t)
            counts['single']+=1
        if primal['pair']:
            assert impossible(X,primal['pair'])
            counts['pair']+=1
        A=M[i]['core']
        assert impossible(X,A)
        for p in A:
            t=M[i]['drops'][str(p)]
            verify_path(X,t)
            assert all(sum(vp(x,r) for x in t)==0 for r in A if p!=r)
        counts[len(A)]+=1
        j=d['start'];b=j+d['m']
        unsupported=set()
        for p in P:
            values=[[vp(x,p) for x in G] for G in X]
            for k in range(j,b+1):
                reachable={0}
                for pos,row in enumerate(values):
                    if k!=pos:
                        reachable={a+c for a in reachable for c in row}
                unsupported.update(x for x,c in zip(X[k],values[k]) if -c not in reachable)
        assert [r[0] for r in R[i]['rows']]==list(map(list,product(*X[j:b+1])))
        assert [r[0] for r in R[i]['rows'] if r[1]]==[v['path'] for v in d['paths']]
        # Check the claimed prime obstruction separately for every raw tuple.
        for t,*cols in R[i]['rows']:
            errors=[(y<<w[k])-3*x-1 for k,(x,y) in enumerate(zip(t,t[1:]),j)]
            same=all(len({e for e,a in zip(errors,w[j:b]) if a==d})==1 for d in set(w[j:b]))
            assert cols[0]==(same and sum(errors)==0) and cols[7]==(not any(errors))
            assert cols[5]==unsupported.isdisjoint(t)
            p=cols[6]
            assert p in P and impossible(X[:j]+[[x] for x in t]+X[b+1:],[p])
        if i=='17':
            B=F(100000003,100000000)
            for k,y in [(30,2987),(31,4481)]:
                cost=lambda j,x:1+(3-2**w[j-1])*x
                arg=[max([y] if j==k else G,key=lambda x:B**(cost(j,x)-cost(j,G[0]))/factor(x))
                     for j,G in enumerate(X)]
                upper=2**73*B**sum(cost(j,x) for j,x in enumerate(arg))/prod(map(factor,arg))
                assert upper<1
                print(k,upper*10**12//1)
    print(counts, 'minimum', sizes)
    pilot=read('pilot')
    for k in range(51,61):
        inputs=[]
        for a in range(1,2*k):
            if 2**a<=3**k:continue
            n=7
            while (3*n+1)**k>=2**a*n**k:
                if n%3:inputs.append([n,a])
                n+=4
        row=pilot[str(k)]
        assert len(inputs)==row['inputs'] and not row.get('rest')
        if row.get('pending'):
            assert inputs[-len(row['pending']):]==row['pending'] and row['edges']==1000000
    print('pilot anchors OK')

if __name__=='__main__':check()
