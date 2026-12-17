"""Integer affine kernels via unimodular column operations, no solver."""
from itertools import combinations,product
from math import gcd
from naht_runde36 import root,old,save
import json

def eg(a,b):
    if b==0:return abs(a),1 if a>=0 else -1,0
    g,x,y=eg(b,a%b)
    return g,y,x-a//b*y

def add(x,y,t=1,s=1):return [a*t+b*s for a,b in zip(x,y)]
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def unit(n,i):return [int(j==i) for j in range(n)]
def reduce_row(u,V,r,b):
    RHS=b-dot(r,u)
    B=[list(x) for x in V]
    for j in range(1,len(B)):
        a=dot(r,B[0]);c=dot(r,B[j])
        if not c:continue
        g,x,y=eg(a,c)
        B[0],B[j]=add(B[0],B[j],x,y),add(B[0],B[j],-c//g,a//g)
    m=dot(r,B[0]) if B else 0
    if not m:return None if RHS else (u,B)
    if RHS%m:return None
    return add(u,B[0],1,RHS//m),B[1:]

def lattice(n,rows):
    state=[0]*n,[unit(n,i) for i in range(n)]
    for r,b in rows:
        state=reduce_row(*state,r,b)
        if state is None:break
    return state

def restrict(state,indices,ns):
    if state is None:return
    u,V=state
    if not indices:
        yield u
        return
    i=indices[0]
    m=gcd(*(v[i] for v in V))
    for x in (range(u[i]%m,ns[i],m) if m else [u[i]] if 0<=u[i]<ns[i] else []):
        yield from restrict(reduce_row(u,V,unit(len(u),i),x),indices[1:],ns)

def system(W,X,blocks,links=True):
    n=len(X)
    d=[x[1]-x[0] for x in X]
    rows=[]
    for j,a in enumerate(W):
        r=add(unit(n,j),unit(n,j+1),-3*d[j],d[j+1]<<a)
        b=3*X[j][0]+1-(X[j+1][0]<<a)
        rows.append((r,b))
    eq=[]
    for l,h in blocks:
        if links:
            for i,j in combinations(range(l,h),2):
                if j-i<=3 and W[i]==W[j]:
                    eq.append((add(rows[i][0],rows[j][0],1,-1),rows[i][1]-rows[j][1]))
        eq.append(([sum(r[i] for r,b in rows[l:h]) for i in range(n)],sum(b for r,b in rows[l:h])))
    return eq

def analyse(W,X,blocks,maxsize=5):
    rows=system(W,X,blocks)
    n=len(X);ns=list(map(len,X))
    state=lattice(n,rows)
    ans=dict(W=W,grids=[[x[0],x[1]-x[0],len(x)] for x in X],rows=rows,kernel=state)
    small={}
    for k in range(min(n,maxsize)+1):
        for I in combinations(range(n),k):
            u=next(restrict(state,I,ns),None)
            if u is None:return dict(ans,minimal=I,witnesses=small)
            assert all(dot(r,u)==b for r,b in rows)
            small[','.join(map(str,I))]=u
            if all(0<=a<m for a,m in zip(u,ns)):return dict(ans,zero=u)
    return dict(ans,lower=maxsize+1)

def main():
    D=json.loads((old/'certificates.json').read_text())
    res={}
    for k in ('cost_gaplink','cost_plain','cost_strictlink','cost_strict','14Achain','14Bplus','20Aplus','20Bplus'):
        d=json.loads((old/(k+'.json')).read_text())
        i=d['i']
        res[k]=analyse(d['w'][i:i+4],D[k]['X'],[(0,4)])
    for path in sorted(root.glob('seam*.json')):
        d=json.loads(path.read_text())
        res[path.stem]=analyse(d['W'],d['X'],[(0,4),(4,8)],3)
    from suche_runde35 import domain
    for A in ('121','1231','12121','132132','112211','123123'):
        W=list(map(int,A))
        # Local profile with directed classes and 3 values per position
        T=100000
        X=[]
        for j,a in enumerate(W+[2]):
            X.append(list(domain(T,T+500,3 if not j else W[j-1],a))[:3])
            T=3*T//2**a
        res[A]=analyse(W,X,[(0,len(W))])
    for k,z in res.items():print(k,z.get('minimal'),z.get('zero'),z.get('lower'))
    save('kernels',res)
if __name__=='__main__':main()
