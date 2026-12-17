"""Discovery with fixed end pieces, no middle offset."""
from suche_runde35 import ends,domain,limits,bridge,d03,m02
from itertools import accumulate,product
from collections import Counter
from pathlib import Path
from math import comb
from random import Random
import json

root=Path("research/round36")
root.mkdir(exist_ok=True)
old=Path('research/round35')
def save(name,d):
    (root/(name+'.json')).write_text(json.dumps(d,indent=1)+'\n')

def data():
    for path in sorted(old.glob('*.json')):
        d=json.loads(path.read_text())
        if isinstance(d,dict) and 'w' in d: yield path.stem,d

def xs(w,n,h):
    S=list(accumulate(w,initial=0))
    p=ends(n,h)[2]
    fixed={0:n,306:n}
    for j in range(h):
        fixed[j+1]=(3*fixed[j]+1)>>w[j]
        fixed[305-j]=((fixed[306-j]<<w[305-j])-1)//3
    return [range(fixed[j],fixed[j]+1) if j in fixed else
            domain(*limits(n,h,p,j,S[j])[2:],w[j-1],w[j]) for j in range(306)]

def exact(W,X,distinct=True):
    for x in X[0]:
        path=[x]
        for a,L in zip(W,X[1:]):
            x,r=divmod(3*x+1,1<<a)
            if r or x not in L:break
            path.append(x)
        else:
            if not distinct or len(set(path))==len(path):yield path

def k3(W,X):
    # Number of raw CRT hits, no enumeration of the product
    from math import gcd
    r=len(W)//2
    P=[list(exact(W[:r],X[:r+1],False)),list(exact(W[r:],X[r:],False))]
    if not all(P):return -1
    a,b=[p[-1] for p in P[0]],[p[0] for p in P[1]]
    if len(a)==1:return int(a[0] in b)
    if len(b)==1:return int(b[0] in a)
    m,n=a[1]-a[0],b[1]-b[0]
    g=gcd(m,n)
    if (b[0]-a[0])%g:return 0
    z=a[0]+m*((b[0]-a[0])//g*pow(m//g,-1,n//g)%(n//g))
    t=m*n//g
    return max(0,(min(a[-1],b[-1])-z)//t-(max(a[0],b[0])-1-z)//t)

def project(W,X,side,pos=False):
    R={}
    for x,y in product(*X[:2]):
        e=(y<<W[0])-3*x-1
        if pos and e<0:continue
        if len(W)==1:
            if (pos or e==0) and x!=y:R.setdefault((x,y)[side],[x,y])
            continue
        if pos:zs=X[2]
        else:
            z,r=divmod(3*y+1-e,1<<W[1])
            if r or z not in X[2]:continue
            zs=[z]
        for z in zs:
            g=(z<<W[1])-3*y-1
            if (pos and g<0) or (W[0]==W[1] and e!=g):continue
            p=[x,y,z]
            for a,L in zip(W[2:],X[3:]):
                u,r=divmod(3*p[-1]+1+(e if a==W[0] else g),1<<a)
                if r or u not in L:break
                p.append(u)
            else:
                if len(set(p))==len(p):R.setdefault(p[side],p)
    return R

def positive(W,X,cut=True,budget=15000):
    visits=0
    def search(p,E):
        nonlocal visits
        j=len(E)
        if j==len(W):return p
        a=W[j]; start=max(0,j-3,4 if j>=4 and not cut else 0)
        fixed=next((E[t] for t in range(start,j) if W[t]==a),None)
        for y in X[j+1]:
            e=(y<<a)-3*p[-1]-1
            if e<0 or y in p or fixed is not None and fixed!=e:continue
            visits+=1
            if visits>budget:return
            z=search(p+[y],E+[e])
            if z:return z
    for x in X[0]:
        z=search([x],[])
        if z:return z
        if visits>budget:break

def check(W,X,cap,cnt):
    r=len(W)//2
    cnt['examined']+=1
    if r==4 and not all(u[0]!=u[1] and sorted(u[:2])==sorted(u[2:]) for u in (W[:4],W[4:])):return
    cnt['pattern']+=1
    if not all(X) or max(map(len,X))>cap:return
    cnt['small']+=1
    n=k3(W,X)
    if n<0:return
    cnt['raw']+=1
    if n>comb(len(X),2):cnt['k3']+=1;return
    if n and next(exact(W,X),None):cnt['exact']+=1;return
    parts=[(W[:r],X[:r+1],-1),(W[r:],X[r:],0)]
    P=[{p[s]:p for p in exact(w,x)} for w,x,s in parts]
    if not all(P):return
    cnt['P']+=1
    Z=[project(*t) for t in parts]
    if Z[0].keys() & Z[1].keys():return
    cnt['disjoint']+=1
    overlap=lambda A:max(map(min,A))<=min(map(max,A))
    if not overlap(Z):return
    cnt['Z']+=1
    if overlap(P):cnt['strong']+=1
    return dict(W=W,X=list(map(list,X)),P=P,Z=Z,strong=overlap(P))

def control():
    report={}
    for r in (1,2,4):
        cnt=Counter()
        for name,d in data():
            w,n,h=[d[k] for k in ('w','n','h')]
            Y=xs(w,n,h)
            for i in range(h+1,306-h-2*r):
                z=check(w[i:i+2*r],Y[i:i+2*r+1],160,cnt)
                if z and 'example' not in report.get(str(r),{}):
                    report[str(r)]=dict(example=z,name=name,i=i)
        report.setdefault(str(r),{})['counts']=cnt
        print(r,cnt,flush=True)
    save('controls',report)

def complete(n,h,v,i,s,H,t,repair=False):
    F,T,p=v
    rng=Random(36000000+h*200000+t)
    for j in range(5000):
        L=bridge(rng,i-1-len(F),s-H[0]-sum(F))
        R=bridge(rng,306-i-9-len(T),485-s-sum(H[1:])-sum(T))
        if repair:
            assert 306-i-9-len(T)==119 and 485-s-sum(H[1:])-sum(T)==141
            gaps=[4]+[6]*22
            for _ in range(sum(gaps)-97):
                gaps[rng.choice([k for k,g in enumerate(gaps) if g])]-=1
            R=[x for g in gaps for x in [1]*g+[2]][:-1]
        w=F+L+H+R+T
        if len(w)!=306 or '1111111' in ''.join(str(min(9,d)) for d in w):continue
        x=n
        for a in w:x=(3*x+1)*pow(2,-a,35)%35
        if (x-n)%35:continue
        S=list(accumulate(w,initial=0))
        if any(3**a<1<<b for a,b in enumerate(S[:-1])):continue
        if not d03(n,h,p,w) or not d03(n,h,p,w,True) or not all(xs(w,n,h)):continue
        if m02(w)[0]>max((n*(3*n+1)**a//n**a)>>b for a,b in enumerate(S[:-1]))-n:continue
        return dict(n=n,h=h,w=w,i=i,trial=t,attempt=j)

def run(h,seed=36000,mode=''):
    rng=Random(seed+h)
    pool={n:v for n in range(1001,99002,2) if (v:=ends(n,h))}
    ns=list(pool);cnt=Counter()
    for t in range(200000):
        n=rng.choice(ns);i=rng.randint(85,220);s=(3**i).bit_length()-1-rng.randrange(7)
        W=[]
        for _ in range(2):
            A=rng.sample([1,2,3],2)
            W+=A+rng.choice([A[:],A[::-1]])
        H=[rng.randint(1,4)]+W+[rng.randint(1,4)]
        if 3**(i-1)<1<<(s-H[0]) or 3**(i+9)<1<<(s+sum(H[1:])):continue
        X=[]
        for j in range(9):
            y=domain(*limits(n,h,pool[n][2],i+j,s+sum(W[:j]))[2:],*H[j:j+2])
            X.append(y)
            if not 0<len(y)<=240:break
        if len(X)<9:continue
        z=check(W,X,240,cnt)
        if not z:continue
        if cnt['Z']==1:save('local'+mode+str(h),dict(z,n=n,h=h,i=i,H=H,s=s))
        p=positive(W,X)
        if not p:continue
        cnt['positive']+=1
        d=complete(n,h,pool[n],i,s,H,t)
        if d:
            print('FOUND',n,i,W,t,flush=True)
            save('seam'+mode+str(h),dict(z,**d,positive=p))
            break
        if cnt['positive']>=20:break
    print(h,t,cnt,flush=True)
    save('log'+mode+str(h),dict(t=t,pool=len(ns),counts=cnt))
if __name__=='__main__':
    control()
    for h in (14,20):run(h)

def shared(W,X,L,R):
    # Construct one joint zero-moment path using kernel vectors of 1221.
    def lift(x,p,dy,side):
        if side:
            if dy%2:return False
            f=(-dy//2*pow(1028,-1,17))%17
            if f>8:f-=17
            k=(-dy-2056*f)//34
        else:
            f=dy
            k=(-2056*f+17)//34
        v=[-34*k-2056*f,15*k+908*f,-9*k-544*f,-54*k-3266*f,f]
        y=[u+d*g.step for u,d,g in zip(p,v,x)]
        if all(u in g for u,g in zip(y,x)) and len(set(y))==5:
            e=[(b<<j)-3*a-1 for a,b,j in zip(y,y[1:],W)]
            assert e==[e[0],-e[0],-e[0],e[0]] and y[0 if side else -1]==p[0 if side else -1]+12*dy
            return True
    for j in (0,-2,2,-4,4,-6,6):
        v=R[0][0]+j*12
        if lift(X[4:],R[0],j,True) and lift(X[:5],L[0],(v-L[0][-1])//12,False):return True
    return False

def stronger(h):
    rng=Random(36100+h)
    pool={n:v for n in range(1001,99002,2) if (v:=ends(n,h))}
    ns=list(pool);cnt=Counter()
    H=[1]+[1,2,2,1]*2+[1]
    W=H[1:-1]
    for t in range(200000):
        n=rng.choice(ns);i=rng.randint(85,220);s=(3**i).bit_length()-1-rng.randint(4,7)
        X=[domain(*limits(n,h,pool[n][2],i+j,s+sum(W[:j]))[2:],*H[j:j+2]) for j in range(9)]
        if not all(X) or max(map(len,X))>320:continue
        cnt['box']+=1
        L,R=[list(exact(W[:4],x)) for x in (X[:5],X[4:])]
        P=[{p[-1] for p in L},{p[0] for p in R}]
        if not all(P) or P[0]&P[1] or max(map(min,P))>min(map(max,P)):continue
        if shared(W,X,L,R):
            cnt['shared']+=1
            continue
        z=check(W,X,320,cnt)
        if not z:continue
        p=positive(W,X)
        if not p:continue
        cnt['positive']+=1
        d=complete(n,h,pool[n],i,s,H,t)
        if d:
            save('seamS'+str(h),dict(z,**d,positive=p))
            break
        if cnt['positive']>=20:break
    print(h,t,cnt,flush=True)
    save('logS'+str(h),dict(t=t,pool=len(ns),counts=cnt))
