from elimination_runde36 import lattice,system,restrict
from naht_runde36 import *
from math import gcd

def trial(h):
    rng=Random(36200+h)
    pool={n:v for n in range(1001,99002,2) if (v:=ends(n,h))}
    ns=list(pool);cnt=Counter()
    for t in range(50000):
        n=rng.choice(ns);i=rng.randint(85,220);s=(3**i).bit_length()-1-rng.randint(4,9)
        W=[]
        for _ in range(2):
            A=rng.sample([1,2,3,4],2)
            W+=A+rng.choice([A[:],A[::-1]])
        H=[1]+W+[1]
        if 3**(i+9)<1<<(s+sum(H[1:])):continue
        X=[domain(*limits(n,h,pool[n][2],i+j,s+sum(W[:j]))[2:],*H[j:j+2]) for j in range(9)]
        if min(map(len,X))<2 or max(map(len,X))>400:continue
        cnt['boxes']+=1
        if len(X[4])<=min(81,2**sum(H[6:])):continue
        P=[{p[u] for p in exact(w,x)} for u,x,w in ((-1,X[:5],W[:4]),(0,X[4:],W[4:]))]
        if not all(P) or P[0]&P[1] or max(map(min,P))>min(map(max,P)):continue
        cnt['overlap']+=1
        state=lattice(9,system(W,X,[(0,4),(4,8)]))
        sizes=list(map(len,X))
        joint=next((v for v in restrict(state,[4,0,8,2,6,1,3,5,7],sizes)
                    if len(set(y[j] for y,j in zip(X,v)))==9),None)
        if joint is not None:continue
        z=check(W,X,400,cnt)
        if not z:continue
        p=positive(W,X)
        if not p:
            save('noGreedy'+str(h),dict(z,n=n,h=h,i=i,H=H,s=s,t=t))
            continue
        cnt['positive']+=1
        d=complete(n,h,pool[n],i,s,H,t)
        if d:
            save('seamWide'+str(h),dict(z,**d,positive=p))
            break
        if cnt['positive']>=20:break
    print(h,t,cnt,flush=True)
    save('logWide'+str(h),dict(t=t,pool=len(ns),counts=cnt))
def post():
    d=json.loads((root/'noGreedy20.json').read_text())
    p=next(iter(json.loads((root/'joinstest.json').read_text())['linked'].values()))
    n=d['n']
    z=complete(n,20,ends(n,20),d['i'],d['s'],d['H'],d['t'])
    if not z:z=complete(n,20,ends(n,20),d['i'],d['s'],d['H'],d['t'],True)
    if z:
        print('post',z['attempt'])
        save('seamWide20',dict(d,**z,positive=p))
if __name__=='__main__':
    for h in (14,20):trial(h)
    if (root/'joinstest.json').exists():post()
