"""Cross-check using independent box, projection, CRT and matching calculations."""
import json,re,sys,gzip
from itertools import product,accumulate,combinations
from fractions import Fraction as Q
from math import ceil,floor,prod
from pathlib import Path
from pruefe_runde35 import m02
if not __debug__: raise RuntimeError("Assertions required")
root=Path('research/round36')
old=Path('research/round35')
read=lambda p:json.loads(p.read_text())
def record(key,d):
    f=root/(key+'.json')
    if '--save' in sys.argv:f.write_text(json.dumps(d,indent=1)+'\n')
    assert json.loads(json.dumps(d))==read(f)

def grids(d,strong=False):
    w,n,h=d['w'],d['n'],d['h']
    k=len(w);q=k-h
    S=list(accumulate(w,initial=0))
    assert k==306 and S[k]==485 and n%2 and n%3 and n>900+h and min(w)>0
    assert all(w!=w[i:]+w[:i] for i in range(1,k))
    B=1+Q(1,3*n)
    T=[Q(3**i,2**s) for i,s in enumerate(S)]
    assert 1<1/T[-1]<=B**k
    assert w[-1]>1 and '1111111' not in ''.join(map(str,w))
    fixed={0:n,k:n}
    for i in range(h+8):
        x,r=divmod(3*fixed[i]+1,2**w[i])
        y,s=divmod(2**w[-1-i]*fixed[k-i]-1,3)
        assert not r and not s and all(u>n and u%2 and u%3 for u in (x,y))
        fixed[i+1]=x;fixed[k-1-i]=y
    assert len(set(fixed.values()))==2*h+17
    for p in (5,7):
        x=n
        for a in w:x=(3*x+1)*pow(2**a,-1,p)%p
        assert (x-n)%p==0
    X=[];bounds=[]
    for i in range(k):
        if i<=h or i>=q:l=r=fixed[i]
        else:
            P=fixed[h]*T[i]/T[h];R=fixed[q]*T[i]/T[q]
            l=max(n+2,ceil(T[i]*n),ceil(P),ceil(R/B**(q-i)))
            r=min(floor(T[i]*n*B**i),floor(P*B**(i-h)),floor(R))
        m=6*2**w[i]
        u=next(x for x in range(l,l+m) if (x*2**w[i-1]-1)%3==0 and
               (3*x+1)%(m//3)==m//6 and x%2)
        X.append(range(u,r+1,m))
        bounds.append((l,r))
    if strong:
        assert all(X)
        assert m02(w)<=max(floor(n*T[i]*B**i) for i in range(k))-n
        for i in range(k):
            if w[i]!=1 or w[i-1]==1:continue
            j=i+1
            while w[j]==1:j+=1
            l,r=bounds[i];L,R=bounds[j]
            a,b=2**(j-i),3**(j-i)
            z=max(l+1,ceil(Q(a*(L+1),b)))
            z+=(2*a-z)%(4*a)
            assert z<=r+1 and z*b<=a*(R+1)
    return X

def errs(w,p):return [(y<<a)-3*x-1 for x,y,a in zip(p,p[1:],w)]
def exact(w,X):
    paths=[];cost=0
    for x in X[0]:
        p=[x]
        for a,L in zip(w,X[1:]):
            cost+=1
            x,r=divmod(3*x+1,2**a)
            if r or x not in L or x in p:break
            p.append(x)
        else:paths.append(p)
    return paths,cost

def project(w,X,s):
    P,steps=exact(w,X)
    z={};q={};bound=[];relax=[{}, {}, {}]
    for x,y,u in product(*X[:3]):
        e,g=errs(w,[x,y,u])
        for skip in (-1,0,1):
            t=[e,g]
            if skip>=0:
                v=1-skip
                t[skip]=-2*t[v]-t[skip]
            p=[x,y,u]
            for a,L in zip(w[2:],X[3:]):
                r,m=divmod(3*p[-1]+1+t[w.index(a)],2**a)
                if m or r not in L or r in p:break
                p.append(r)
            else:
                E=errs(w,p)
                if skip<0:
                    bound.append(p)
                    relax[2].setdefault(p[s],p)
                    if sum(E)==0:z.setdefault(p[s],p)
                    if min(E)>=0:q.setdefault(p[s],p)
                else:
                    assert sum(E)==0
                    relax[skip].setdefault(p[s],p)
    return dict(P={p[s]:p for p in P},Z=z,Q=q,drop=relax,steps=steps,paths=bound)

def verify_seam(d,Y):
    i=d['i'];X=Y[i:i+9];w=d['w'][i:i+8]
    assert list(map(list,X))==d['X'] and w==d['W']
    assert all(not set(a).intersection(b) for a,b in combinations(X,2))
    assert not set().union(*X).intersection(G[0] for k,G in enumerate(Y) if k not in range(i,i+9))
    E=errs(w,d['positive'])
    assert min(E)>=0 and all(x in G for x,G in zip(d['positive'],X))
    assert all(E[i]==E[j] for i,j in combinations(range(8),2) if j-i<=3 and w[i]==w[j])
    L,R=project(w[:4],X[:5],-1),project(w[4:],X[4:],0)
    for t,J in enumerate([L,R]):
        for key in ['P','Z']:
            assert J[key] and set(J[key])==set(map(int,d[key][t]))
            for y,p in d[key][t].items():
                assert p in J['paths'] and int(y)==p[-1 if not t else 0]
                e=errs(w[4*t:4*t+4],p)
                assert (not any(e) if key=='P' else not sum(e))
    assert max(map(min,[L['Z'],R['Z']]))<=min(map(max,[L['Z'],R['Z']]))
    assert (max(map(min,[L['P'],R['P']]))<=min(map(max,[L['P'],R['P']])))==d['strong']
    assert not L['Z'].keys() & R['Z'].keys()
    assert d['positive'][4] in L['Q'].keys() & R['Q'].keys()
    P,cost=exact(w,X)
    assert not P
    free=[]
    for zone in (range(d['h']+9,i-2),range(i+10,306-d['h']-10)):
        for j in zone:
            if len(Y[j])>5000:continue
            cand,_=exact(d['w'][j:j+1],Y[j:j+2])
            if len(cand)>=2:
                free.append([j,cand[:2]])
                break
    assert len(free)==2
    drops={}
    for j in range(6):
        a,b=(L['drop'][j],R['Z']) if j<3 else (L['Z'],R['drop'][j-3])
        v=sorted(a.keys()&b.keys())
        drops[j]=a[v[0]]+b[v[0]][1:] if v else None
    print('seam',d['h'],[len(J[k]) for J in [L,R] for k in ('P','Z','Q','paths')],cost,[bool(v) for v in drops.values()])
    if d['strong'] and d['h']==14:
        assert all(drops.values())
        assert all((p[1]-X[1][0])//12%228==(80*((p[-1]-X[4][0])//12)+631)%228
                   for p in L['paths'] if not sum(errs(w[:4],p)))
        assert all((p[0]-X[4][0])//12%3400==(1104*((p[-1]-X[8][0])//12)-11998)%3400
                   for p in R['paths'] if not sum(errs(w[4:],p)))
    if d['strong']:
        fp=root/('leftWide'+str(d['h'])+'.json.gz')
        raw=json.dumps(L['paths'],separators=(',',':')).encode()
        if '--save' in sys.argv:fp.write_bytes(gzip.compress(raw,mtime=0))
        assert gzip.decompress(fp.read_bytes())==raw
        L['paths']=dict(file=fp.name,count=len(L['paths']))
    return dict(L=L,R=R,drops=drops,direct=cost,errors=E,free=free)

def gap():
    d=read(old/'cost_gaplink.json')
    X=grids(d,True)[103:108]
    code=int(re.search(r'def code : ℕ := (\d+)',Path('formal/lean/CollatzFormal/Phase.lean').read_text('utf8'))[1])
    assert [code//512**j%512 for j in range(307)]==list(accumulate(d['w'],initial=0))
    paths=[];count=0
    for a,b,c,u,f in product(*[range(len(g)) for g in X]):
        count+=1
        p=[g[j] for g,j in zip(X,[a,b,c,u,f])]
        E=errs([1,2,2,1],p)
        if E!=E[::-1]:continue
        D=-sum(E)
        assert D%24==0 and (c-b-10*(D//24+1))%24==0
        paths.append([p,E,D])
    assert count==26880 and len(paths)==16
    assert sorted(set(p[2] for p in paths))==[-312,-192,-144,-24,24,96,144,312]
    assert {tuple(p[0]) for p in paths}=={tuple(p[0]) for p in read(old/'certificates.json')['cost_gaplink']['paths']}
    record('gap',paths)

def main():
    gap()
    for name,p in read(root/'prices.json').items():
        if name=='mixed':
            a=p['a'];b=a[:];b[p['j']]=p['y'];w=p['w'];m=p['m']
            scores=[]
            for x in [a,b]:
                assert len(set(x))==5 and min(x)==x[0]
                assert all(u%2 and (u*2**w[i-1]-1)%3==0 and (3*u+1)%2**(w[i]+1)==2**w[i] for i,u in enumerate(x))
                D=-sum(errs(w,x+x[:1]))
                R=Q(prod(3*u+1 for u in x),2**sum(w)*prod(x))
                assert Q(m+1,m)**(D*p['p'])*R**p['q']<1
                scores.append([D,R-1])
            print('mixed',scores)
            assert all(x*y<0 for x,y in zip(*scores))
            continue
        d=read((root if name.startswith('seam') else old)/(name+'.json'))
        Y=grids(d,name.startswith('seam'))
        a=p['minima'];j=p['j']
        assert a==[g[0] for g in Y] and len(set(a))==306
        assert list(range(*p['y']))==list(Y[j])
        for y in Y[j]:
            u=a[:];u[j]=y
            assert len(set(u))==306
        assert int(p['num'])==prod(3*x+1 for x in a)<int(p['den'])*2**sum(d['w'])
        assert prod(a)==int(p['den'])
        if name.startswith('seam'):
            w=d['w']
            for y in Y[j]:
                values=[]
                for key in ('negF','C','negD','D'):
                    R=[range(y,y+1) if i==j else g for i,g in enumerate(Y)]
                    weights=[{'negF':-1,'C':4-2**w[i-1],'negD':2**w[i-1]-3,'D':3-2**w[i-1]}[key] for i in range(len(R))]
                    path=[max((g[0],g[-1]),key=lambda t:k*t) for g,k in zip(R,weights)]
                    assert len(set(path))==306
                    F=sum(path)-306;C=sum((4-2**b)*v for b,v in zip(w,path[1:]+path[:1]))
                    v={'negF':-F-306,'C':C,'negD':F-C+306,'D':C-F-306}[key]
                    b,k=p['affine'][key]
                    assert v==b+k*y
                    values.append(v)
                assert -values[0]-306<=values[1] and 306-values[2]<0<306+values[3]
            record('relations'+name[4:],verify_seam(d,Y))
if __name__=='__main__':main()
