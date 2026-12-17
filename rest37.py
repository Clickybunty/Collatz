"""Exact second pass on complete histories, including mixed 2-edge H blocks."""
from pilot37 import *
from itertools import accumulate
from suche_runde35 import domain
from elimination_runde36 import lattice,restrict,unit,add
from itertools import combinations
from math import prod
from collections import Counter
if not __debug__: raise RuntimeError

def pair(X,Y,Z,a,b):
    # 3x = (2^a-3)y + 2^b z - 2
    for y in Y:
        t=((1<<a)-3)*y-2
        l=max(Z[0],-((t-3*X[0])//(1<<b)))
        r=min(Z[-1],(3*X[-1]-t)>>b)
        if l>r:continue
        M=3*X.step
        g=gcd(M,Z.step<<b)
        v=3*X[0]-t-(Z[0]<<b)
        if v%g:continue
        z=Z[0]+Z.step*(v//g*pow((Z.step<<b)//g,-1,M//g)%(M//g))
        d=Z.step*M//g
        z=l+(z-l)%d
        while z<=r:
            x=(t+(z<<b))//3
            if len({x,y,z})==3 and (a!=b or 3*x+1==y<<a):return x,y,z
            z+=d

def section(W,X):
    n=len(X)
    rows=[(add(unit(n,i),unit(n,i+1),-3*X[i].step,X[i+1].step<<a),
           3*X[i][0]+1-(X[i+1][0]<<a)) for i,a in enumerate(W)]
    eq=[]
    for i,j in combinations(range(n-1),2):
        if j-i<=3 and W[i]==W[j]:
            eq.append((add(rows[i][0],rows[j][0],1,-1),rows[i][1]-rows[j][1]))
    for i in range(0,n-1,4):
        G=rows[i:i+4]
        eq.append(([sum(r[j] for r,b in G) for j in range(n)],sum(b for r,b in G)))
    sizes=list(map(len,X))
    for indices in restrict(lattice(n,eq),sorted(range(n),key=sizes.__getitem__),sizes):
        vals=[g[i] for i,g in zip(indices,X)]
        if len(set(vals))==n:return vals

def inspect(record):
    n,A,w,tail=record
    k=len(w)+len(tail);h=k//8;q=k-h
    p=forward(n,h)[1]
    for x,y in zip(tail,tail[1:]+[n]):
        v,r=divmod(3*x+1,y)
        assert not r and v>1 and v&(v-1)==0
        w=w+[v.bit_length()-1]
    S=list(accumulate(w,initial=0))
    assert S[-1]==A
    X=[range(x,x+1) for x in p]
    for i in range(h+1,q):
        D=1<<S[i];r=i-h;t=q-i
        a=n*3**i;b=(3*n+1)**i
        E=1<<(S[i]-S[h]);F=tail[0]<<(S[q]-S[i])
        l=max(n+2,-(-a//D),-(-p[-1]*3**r//E),-(-F*n**t//(3*n+1)**t))
        u=min(n*b//(D*n**i),p[-1]*(3*n+1)**r//(E*n**r),F//3**t)
        X.append(domain(l,u,w[i-1],w[i]))
    X.extend(range(x,x+1) for x in tail)
    assert all(X)
    assert all(hit(X[i],w[i],X[(i+1)%k]) for i in range(k))
    assert all(two(X[i],w[i],X[i+1],X[i+2]) for i in range(h,q-1) if w[i]==w[i+1])
    matching={}
    def add(i,seen):
        for x in X[i]:
            if x in seen:continue
            seen.add(x)
            if x not in matching or add(matching[x],seen):
                matching[x]=i
                return True
        return False
    if not all(add(i,set()) for i in range(k)):return ['Hall',w]
    for z in (-1,0):
        R=prod(Fraction(3*g[z]+1,g[z]) for g in X)
        assert (R<=2**A if z==-1 else R>=2**A)
    original=X.copy()
    for i in range(h,q):
        G=X[i]
        for z in (-1,0):
            bound=prod(Fraction(3*g[z]+1,g[z]) for j,g in enumerate(original) if j!=i)
            delta=2**A-3*bound
            if z==0 and delta>0:
                G=range(G.start,min(G.stop,int(bound/delta)+1),G.step)
            if z==-1:
                assert delta>0
                l=max(G.start,-(-bound//delta))
                G=range(l+(G.start-l)%G.step,G.stop,G.step)
        if not G:return ['price',i,w]
        X[i]=G
    for i in range(h,q):
        if not hit(X[i],w[i],X[i+1]):return ['single',i,w]
    for i in sorted(range(h,q-1),key=lambda j:len(X[j+1])):
        if not pair(*X[i:i+3],*w[i:i+2]):
            return ['pair',i,[[g.start,g.step,len(g)] for g in X[i:i+3]],w]
    for l in range(3,8):
        for i in sorted(range(h,q-l+1),key=lambda j:prod(map(len,X[j:j+l+1]))):
            if not section(w[i:i+l],X[i:i+l+1]):
                return ['section',i,l,[[g.start,g.step,len(g)] for g in X[i:i+l+1]],w]
    return ['pending',w]
if __name__=='__main__':
    dest=Path('research/round37')
    data=json.loads((dest/'pilot.json').read_text())
    res=[inspect(r) for row in data.values() for r in row.get('rest',[])]
    print(Counter(r[0] for r in res))
    (dest/'checks.json').write_text(json.dumps(res)+'\n')
