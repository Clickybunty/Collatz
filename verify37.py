"""Stand-alone checks. No imports from the search or its linear solver."""
from fractions import Fraction as F
from math import ceil, floor, prod
from pathlib import Path
from itertools import product, accumulate, combinations
import json
from time import perf_counter_ns

if not __debug__: raise RuntimeError("Enable assertions")
root=Path("research/round37")

def boxes(n,w):
    k=len(w);h=k//8;q=k-h
    p=[n];z=[n]
    for a in w[:h]:
        y,r=divmod(3*p[-1]+1,2**a)
        assert not r
        p.append(y)
    for a in w[k-1:q-1:-1]:
        y,r=divmod(2**a*z[-1]-1,3)
        assert not r
        z.append(y)
    fixed=p+z[1:]
    assert min(fixed)==n and len(set(fixed))==2*h+1 and all(x%2 and x%3 for x in fixed)
    T=[F(3**j,2**s) for j,s in enumerate(accumulate(w,initial=0))]
    beta=F(3*n+1,3*n)
    assert 1<1/T[k]<=beta**k
    X=[]
    for i,a in enumerate(w):
        if i<=h:l=r=p[i]
        elif i>=q:l=r=z[k-i]
        else:
            P=p[h]*T[i]/T[h];R=z[h]*T[i]/T[q]
            l=ceil(max(n+2,n*T[i],P,R/beta**(q-i)))
            r=floor(min(n*T[i]*beta**i,P*beta**(i-h),R))
        step=6*2**a
        first=next(x for x in range(l,l+step) if x%2 and
            (3*x+1)%2**(a+1)==2**a and (x*2**w[i-1])%3==1)
        assert first<=r
        X.append(range(first,r+1,step))
    return X

def factor(x):return F(3*x+1,x)

def check():
    d=json.loads((root/'pilot.json').read_text())
    cert=json.loads((root/'checks.json').read_text())
    tally=0
    drops=[]
    assert len(cert)==len(d['46']['rest'])==33
    for (n,A,path,tail),row in zip(d['46']['rest'],cert):
        w=row[-1]
        assert sum(w)==A and w[:41]==path
        assert all(w!=w[j:]+w[:j] for j in range(1,len(w)))
        X=boxes(n,w)
        assert [x[0] for x in X[41:]]==tail
        for j,g in enumerate(X):
            succ=lambda x:(3*x+1)//2**w[j]
            assert any(succ(x) in X[(j+1)%46] for x in g)
            if 5<=j<40 and w[j]==w[j+1]:
                assert any(succ(x) in X[j+1] and succ(succ(x)) in X[j+2] for x in g)
        lo,hi=[prod(factor(g[j]) for g in X) for j in (-1,0)]
        assert lo<=2**A<=hi
        i=row[1];m={'single':1,'pair':2,'section':3}[row[0]]
        assert 5<=i and i+m<=41
        G=[]
        for g in X[i:i+m+1]:
            G.append([x for x in g if lo*factor(x)/factor(g[-1])<=2**A<=hi*factor(x)/factor(g[0])])
        for v in product(*G):
            tally+=1
            if len(set(v))!=len(v):continue
            e=[2**w[i+j]*v[j+1]-3*v[j]-1 for j in range(m)]
            assert sum(e) or any(w[i+a]==w[i+b] and e[a]!=e[b] for a,b in combinations(range(m),2))
        def find_viable(groups,skip):
            for v in product(*groups):
                if skip!='distinct' and len(set(v))!=len(v):continue
                e=[2**w[i+j]*v[j+1]-3*v[j]-1 for j in range(m)]
                if skip!='sum' and sum(e):continue
                if skip!='ties' and any(w[i+a]==w[i+b] and e[a]!=e[b] for a,b in combinations(range(m),2)):continue
                return v
        drops.append({key:find_viable(X[i:i+m+1] if key=='price' else G,key)
                      for key in ('price','distinct','sum','ties')})
    (root/'drops.json').write_text(json.dumps(drops,indent=1)+'\n')
    print('relaxations', {k:sum(r[k] is not None for r in drops) for k in drops[0]})
    print("checked candidates, tuples",len(cert),tally)
    paths=json.loads(Path('research/round35/certificates.json').read_text())['14Achain']
    D=set()
    for x in product(*paths['X']):
        e=[(y<<a)-3*z-1 for z,y,a in zip(x,x[1:],(1,2,1,2))]
        if e[:2]==e[2:]:D.add(-sum(e))
    assert D==set(range(0,289,48))
    gap=json.loads(Path('research/round36/gap.json').read_text())
    assert {r[2] for r in gap}=={24*j for j in (-13,-8,-6,-1,1,4,6,13)}
    result=[]
    for word in ("11211123112121111111211123532","11211123112121111112111123532"):
        w=list(map(int,word));X=boxes(103,w)
        witnesses=[next(x for x in g if (3*x+1)//2**w[i] in X[(i+1)%29]) for i,g in enumerate(X)]
        bounds=[prod(factor(g[j]) for g in X)/2**46 for j in (-1,0)]
        assert (bounds[1]<1 if w[19]==1 else bounds[0]>1)
        assert X[16][1]*3+1==2*1619 and X[17][0]*3+1==2*2411
        result.append(dict(word=word,edges=witnesses,normalized=list(map(str,bounds))))
    (root/'pair.json').write_text(json.dumps(result,indent=1)+'\n')
    t=perf_counter_ns()
    steps=0
    for k in range(2,51):
        count=0
        for A in range(1,2*k):
            if 2**A<=3**k:continue
            n=3
            while n**k*2**A<=(3*n+1)**k:
                if n%3:
                    count+=1
                    x=n
                    for _ in range(k):
                        u=3*x+1;x=u//(u&-u);steps+=1
                        if x<=n:break
                    assert x!=n
                n+=4
        assert d[str(k)]['inputs']==count and not d[str(k)].get('pending')
    print("direct U steps, ns incl. anchors",steps,perf_counter_ns()-t)
if __name__=="__main__":check()
