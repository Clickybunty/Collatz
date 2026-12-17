from suche_runde34 import *
from itertools import accumulate
from contextlib import redirect_stdout
import io

def bridge(rng,k,total):
    w=[]
    while len(w)<k*0.68:
        w+=[1]*rng.randint(1,6)+[rng.choice([2,2,2,3])]
    m=k-len(w)
    t=total-sum(w)-m
    if not 0<=t<=4*m: return []
    tail=[1]*m
    for _ in range(t): tail[rng.randrange(m)]+=1
    return w+tail

def m02(w):
    k=len(w)
    best=(0,)
    for l in range(k+1):
        contexts=Counter(tuple((w+w)[j:j+l]) for j in range(k))
        if max(contexts.values())==1: return best
        for seq,c in contexts.items():
            if c==1: continue
            for m in range(l+1):
                g=sum(seq[m:])
                best=max(best,((2<<g)*3**m*(3*((c-1)//2)+(c-1)%2),seq,m,c))
    raise ValueError('imprimitive')

def filters(n,w):
    if len(w)!=306 or sum(w)!=485 or w[:12]!=prefix(n) or w[-1]==1: return
    if any(w[j:j+7]==[1]*7 for j in range(300)): return
    x=n
    for a in w: x=(3*x+1)*pow(2,-a,35)%35
    if x!=n%35: return
    sums=list(accumulate(w,initial=0))
    if any(3**j<1<<s for j,s in enumerate(sums[:-1])): return
    assert 3**306<2**485 and (2**485)*n**306<=(3*n+1)**306
    M=max((n*(3*n+1)**j//n**j)>>s for j,s in enumerate(sums[:-1]))
    cost=m02(w)
    if cost[0]>M-n: return
    starts=[]
    for j,a in enumerate(w):
        if a!=1 or w[j-1]==1: continue
        r=next(i for i in range(1,7) if w[j+i]!=1)
        d=2<<r
        y=n+(d-1-n)%(2*d)
        z=((y+1)*3**r>>r)-1
        assert (j or y==n) and n<=y<z<=M
        starts.append([j,r,y,z])
    return dict(M=M,cost=cost,starts=starts)

def complete(t):
    n,i,s,H=[t[k] for k in ('n','i','s','H')]
    p=prefix(n)
    rng=Random(t['trial'])
    for j in range(20000):
        w=p+bridge(rng,i-13,s-sum(p)-H[0])+H+bridge(rng,301-i,485-s-sum(H[1:]))
        f=filters(n,w)
        if f and w[-1]==3:
            assert sum(w[:i])==s and w[i-1:i+5]==H
            return dict(**t,w=w,attempt=j,**f)

if __name__=='__main__':
    with redirect_stdout(io.StringIO()): pool={t['trial']:t for t in discover()}
    for j in [3184,6761]:
        t=complete(pool[j])
        print(j,t and (t['attempt'],t['M'],t['cost']))
        if t:
            out=Path('research/round34')
            out.mkdir(exist_ok=True)
            (out/(t['kind']+'.json')).write_text(json.dumps(t,indent=1)+'\n')
