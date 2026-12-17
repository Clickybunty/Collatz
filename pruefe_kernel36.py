"""Cross-check lattice obstructions by determinantal divisors, no Bezout solver."""
from pruefe_runde36 import *
from math import gcd

def det(M):
    a=[list(r) for r in M];d=1;sign=1
    for i in range(len(a)):
        if not a[i][i]:
            j=next((j for j in range(i+1,len(a)) if a[j][i]),None)
            if j is None:return 0
            sign*=-1;a[i],a[j]=a[j],a[i]
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)):
                a[j][k]=(a[i][i]*a[j][k]-a[j][i]*a[i][k])//d
        d=a[i][i]
    return sign*d

def check(z):
    W=z['W'];G=z['grids'];n=len(G)
    def val(t):
        e=errs(W,[l+d*j for (l,d,_),j in zip(G,t)])
        k=4 if len(W)==8 else len(W)
        v=[]
        for i in range(0,len(W),k):
            v.extend(e[a]-e[b] for a,b in combinations(range(i,i+k),2) if b-a<=3 and W[a]==W[b])
            v.append(sum(e[i:i+k]))
        return v
    E=val([0]*n)
    A=[[x-y for x,y in zip(val([int(i==j) for j in range(n)]),E)] for i in range(n)]
    assert z['rows']==[[list(c),-b] for c,b in zip(zip(*A),E)]
    if 'zero' in z:
        assert not any(val(z['zero'])) and all(0<=x<g[2] for g,x in zip(G,z['zero']))
        return
    I=z['minimal']
    for k in range(len(I)):
        for J in combinations(range(n),k):
            t=z['witnesses'][','.join(map(str,J))]
            assert not any(val(t)) and all(0<=t[j]<G[j][2] for j in J)
    C=[a for i,a in enumerate(A) if i not in I]
    # Pick a maximal independent minor, check the enlarged column lattice.
    for r in range(min(len(C),len(E)),-1,-1):
        for rows in combinations(range(len(E)),r):
            proj=lambda a:[a[i] for i in rows]
            F=list(map(proj,C))
            g=gcd(*(det(B) for B in combinations(F,r)))
            if g:break
        if g:break
    for B in combinations(C,r):
        if det(list(map(proj,B))): break
    for values in product(*(range(G[i][2]) for i in I)):
        t=[0]*n
        for i,x in zip(I,values):t[i]=x
        b=val(t)
        if any(det([ [a[i] for i in J] for a in (*B,b)]) for J in combinations(range(len(E)),r+1)):continue
        assert any(det([*T,proj(b)])%g for T in combinations(F,r-1)),(I,t)
    print(W,I,r,g)

def chains():
    for key in ('chain','cross'):
        z=read(root/(key+'.json'))
        d=read(old/(z['name']+'.json'));i=z['i']
        W=z['W'];X=z['X']
        assert W==d['w'][i:i+6] and X==list(map(list,grids(d,True)[i:i+7]))
        def relation(j,n):
            w=W[j:j+n]
            for p in product(*X[j:j+n+1]):
                if len(set(p))<len(p):continue
                e=errs(w,p)
                if any(e[a]+e[a+1] for a in range(0,n,2)):continue
                if any(e[a]!=e[b] and w[a]==w[b] and b-a<=3 and
                    (key=='cross' or a//2==b//2) for a,b in combinations(range(n),2)):continue
                yield list(p)
        for t in range(3):assert list(relation(2*t,2))==z['R'][t]
        for j,k in [(0,'AB'),(2,'BC')]:
            assert sorted(relation(j,4))==sorted(z[k]) and z[k]
        assert not any(p[2:]==q[:3] for p in z['AB'] for q in z['BC'])

def strip():
    d=read(root/'seam14.json')
    for j,X in enumerate(d['X']):
        t=Q(3**j,2**sum(d['W'][:j]))
        l,r=X[0],X[-1];m=X[1]-l
        assert l-m<t*(384211-Q(1,8))<t*(384211+Q(1,8))<=l
        assert r<=t*(384548-Q(1,8))<t*(384548+Q(1,8))<r+m
        assert (49152*t)%m==0
    d=read(root/'seam20.json')
    assert Q(d['X'][8][-1]*16384,6561)>2*d['X'][0][-1]-d['X'][0][-2]
    d=read(root/'seamWide14.json')
    for j,X in enumerate(d['X']):
        t=Q(3**j,2**sum(d['W'][:j]))
        l,r=X[0],X[-1];m=X[1]-l
        assert l-m<t*(7063026-Q(1,8))<t*(7063026+Q(1,8))<=l
        assert r<=t*(7069740-Q(1,8))<t*(7069740+Q(1,8))<r+m
        assert (3*2**20*t)%m==0
    d=read(root/'seamWide20.json')
    for j,X in enumerate(d['X']):
        t=Q(3**j,2**sum(d['W'][:j]))
        l,r=X[0],X[-1];m=X[1]-l
        assert l-m<t*(1368964-Q(1,100))<t*(1368964+Q(1,100))<=l
        assert r<=t*(1370270-Q(1,100))<t*(1370270+Q(1,100))<r+m
        assert (3*2**20*t)%m==0
if __name__=='__main__':
    for z in read(root/'kernels.json').values():check(z)
    strip()
    chains()
