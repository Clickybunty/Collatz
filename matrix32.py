"""Search and exact checks for Runde 32, no third-party packages."""
from math import gcd
from fractions import Fraction as F
from collections import Counter
from random import Random
from pruefe_runde31 import affine, require


def costs(w):
    k = len(w)
    z = w+w
    m = local = 0
    for l in range(k):
        rep = Counter(z[i:i+l] for i in range(k))
        if max(rep.values()) < 2:
            break
        for pat,c in rep.items():
            if c>1:
                base = max(3**j << sum(pat[j:]) for j in range(l+1))
                m = max(m,2*base*(3*((c-1)//2)+(c-1)%2))
                ends = sorted(z[i+l] for i in range(k) if z[i:i+l]==pat)
                local = max(local,base << ends[-2])
    return m,local


def generate(k,r,rng):
    a = (3**k).bit_length()
    w = [1]*r+[2,1,1,2,1,1]
    s = sum(w)
    for i in range(len(w)+1,k):
        # choose cumulative depth within a few units of the upper envelope
        cap = (3**i).bit_length()-1
        e = max(s+1,cap-rng.randrange(4))
        if e > cap:
            return
        w.append(e-s)
        s = e
    w.append(a-s)
    if w[-1]>=2:
        return tuple(w)


def data(w):
    k = len(w)
    a = sum(w)
    b,g = affine(w)
    x = [b]
    for v in w:
        x.append((3*x[-1]+g) >> v)
    require(x.pop()==b)
    if b<=900*g or min(x)!=b or len(set(x))!=k:
        return
    W = F(max(x)-b,g)
    m,l = costs(w)
    if max(m,l)>W:
        return
    hh = F(*affine(tuple((j+1)*a//k-j*a//k for j in range(k))))
    return x,g,W,m,l,hh


def chain(w,r,N,p,W,mode='res'):
    k = len(w)
    rho = F(2**sum(w),3**k)
    T = [F(3**i,2**sum(w[:i])) for i in range(r+7)]
    lo = [N*max(1,t) for t in T]
    hi = [min(N+W,N*rho*t) for t in T]
    rhs = [0]
    for v in w[:r+6]:
        rhs.append(((3*rhs[-1]+1)*pow(2,-v,p))%p)

    def vals(i,s):
        j=i+s
        c = 1<<min(w[i],w[j])
        # Exact terminal valuation only for unequal depths.
        mod = 2*c
        val = c if w[i]!=w[j] else 0
        low = -((hi[i]-lo[j])//1)
        high = (hi[j]-lo[i])//1
        e = (-1)**w[j-1]-(-1)**w[i-1]
        z = rhs[j]-rhs[i]
        return {d for d in range(low+(val-low)%mod,high+1,mod) if
                (d-e)%3==0 and (gcd(d,p)==gcd(z,p) if mode.endswith('gcd') else (d-z)%p==0)}

    u = 2*3**(r-1)*((N+1)//(2**(r+1)))
    data = {(i,s):vals(i,s) for s in (1,2) for i in range(r-1,r+7-s)}
    data[r-1,1] &= {u}
    for i,s in [(r+1,1),(r+4,1),(r-1,2),(r+2,2)]:
        left = {d for d in data[i,s] if 3*d//2 in data[i+1,s]}
        data[i,s] = left
        data[i+1,s] = {3*d//2 for d in left}
    # Intersect the two terminal values of each pair of ones.
    blocks = [[d for d in sorted(data[i,1]) if 5*d//2 in data[i,2]]
              for i in (r+1,r+4)]
    pairs = []
    for e in blocks[0]:
        d = 2*e-3*u
        if d in data[r,1] and u+d in data[r-1,2]:
            pairs.append((d,e))
    joint = []
    for d,e in pairs:
        for v in blocks[1]:
            f = 2*v-3*(3*e//2)
            if f in data[r+3,1] and 3*e//2+f in data[r+2,2]:
                joint.append((u,d,e,3*e//2,f,v,3*v//2))
    if mode.startswith('dump'):
        return data
    return [len(a) for a in data.values()],blocks,pairs,joint


def anchors(w,r,H,W):
    for n in range(1,int(H+1)//(2**(r+1))+1,2):
        N = n*2**(r+1)-1
        if N<=900 or 2**w[-1]*N%3!=1 or 2**w[-1]*N%9==1:
            continue
        if any((3**j-2**sum(w[:j]))*N > W*2**sum(w[:j]) for j in range(len(w))):
            continue
        yield N

W200 = tuple(map(int,
    "1111112112116211131111214112121141113211112111241312112131211311211111321141311121141211123121221122"
    "1211222111131113231112121231211131111133221211114111213211211131312111213131113211111411321112212213"))


def example():
    w=W200
    k=len(w)
    x,g,W,m,l,H=data(w)
    r=6
    require(w[:13]==(1,)*6+(2,1,1,2,1,1,6))
    require(sum(w)==317 and all(317%i for i in range(2,18)))
    require(900*g<x[0] and W>=max(m,l))
    v=x.index(max(x))
    h=sum(sum((w+w)[v:v+j])-sum(w[:j])>=2 for j in range(k))
    starts=[i for i in range(k) if w[i]==1<w[i-1]]
    low,high=F(x[0],g),F(x[v],g)
    require(F(3,2)**w.count(1)<=((high+1)/(low+1))**len(starts))
    require(F(4,3)**(k-w.count(1))<=((high-1)/(low-1))**len(starts))
    require((high+1)/(low+1)<=F(3**v,2**sum(w[:v]))*((low+1)/low)**(v-w[:v].count(1)))
    require(high/low<F(2**sum(w[v:]),3**(k-v)))
    for i in starts:
        length=next(j for j in range(k) if w[(i+j)%k]>1)
        require(x[i]>=g*(2**(length+1)-1))
    print('200',''.join(map(str,w)),low,W,m,l,v,h,len(starts),k-w.count(1))
    candidates=list(anchors(w,r,H,W))
    require(candidates==[1919,2687,4223,4991])
    for n in candidates:
        y=n
        for i,t in enumerate(w):
            if (3*y+1)%(2**(t+1))!=2**t:
                break
            y=(3*y+1)//2**t
        else:
            raise ArithmeticError('unexpected exact prefix')
        print('anchor, first mismatch, old, gcd',n,i,len(chain(w,r,n,1,W)[-1]),
              len(chain(w,r,n,n,W,'gcd')[-1]))
    for p,target in [(1,100),(7,8),(23,3),(31,89),(161,0),(217,7),(713,3),(4991,0)]:
        sizes,blocks,pairs,paths=chain(w,r,4991,p,W,'gcd')
        require(min(sizes)>0 and all(blocks) and pairs and len(paths)==target)
        print('gcd',p,len(paths),paths[:1])
    dd=chain(w,r,4991,161,W,'dumpgcd')
    require(dd[5,2]=={4676,4844} and dd[8,2]=={7820})
    rho=F(2**317,3**200)
    for i,lowcap,highcap,residue in [(5,4541,4959,70),(8,7662,8369,-23)]:
        T=F(4991*3**i,2**sum(w[:i]))
        U=F(4991*3**(i+2),2**sum(w[:i+2]))
        require(-((rho*T-U)//1)==lowcap and (rho*U-T)//1==highcap)
        def rem(j):
            return affine(w[:j])[0]*pow(2,-sum(w[:j]),161)%161
        require(rem(i+2)-rem(i)==residue)
    print('G03 separately',x[0]%g)
    require(x[0]%g!=0)


def component_check():
    w=W200
    k=len(w)
    N=4991
    rho=F(2**sum(w),3**k)
    need=[N*(rho-1)*F(3**(i+1),2**sum(w[:i+1]))+F(1,2**w[i]) for i in range(k)]
    components=[{i} for i in range(k)]
    print('radius, total, pinned under 7,23,31,161 (omit closing edge)')
    for radius in range(1,51):
        for i in range(k):
            j=(i+radius)%k
            if w[i]==w[j]:
                joined=components[i]|components[j]
                for v in joined:
                    components[v]=joined
        cells=set(map(frozenset,components))
        # cross-check by cyclic gaps
        total=0
        for depth in set(w):
            pos=[i for i in range(k) if w[i]==depth]
            total+=max(1,sum(b-a>radius for a,b in zip(pos,pos[1:]+[k+pos[0]])))
        require(total==len(cells))
        locked=[sum(any(i<k-1 and need[i]<6*m for i in group) for group in cells)
                for m in (7,23,31,161)]
        if radius in (1,2,6,10,20,50):
            print(radius,total,locked)
        if radius==2:
            require(locked==[35,68,70,73])
        if radius==20:
            require(total==locked[1]==8)
        if radius==50:
            require(total==locked[0]==5)


def remainder_test(w,N,radius,m,exclude=()):
    k=len(w)
    P,G=affine(w)
    rho=F(2**sum(w),3**k)
    parts=[{i} for i in range(k)]
    for i in range(k):
        for j in range(1,radius+1):
            t=(i+j)%k
            if w[i]==w[t]:
                joined=parts[i]|parts[t]
                for v in joined:
                    parts[v]=joined
    free=[t for t in set(map(frozenset,parts)) if t.intersection(exclude) or
          not any(i!=k-1 and N*(rho-1)*F(3**(i+1),2**sum(w[:i+1]))+F(1,2**w[i])<6*m
                  for i in t)]
    d=gcd(*[6*sum(3**(k-1-j)*2**sum(w[:j+1]) for j in t) for t in free])
    if not d:
        return free,0,0,0
    z=d
    for p in (2,3):
        while z%p==0:
            z//=p
    if exclude:
        marked=sorted(min(i for i in t if i<k-1 and
                      N*(rho-1)*F(3**(i+1),2**sum(w[:i+1]))+F(1,2**w[i])<6*m)
                      for t in set(map(frozenset,parts)) if t not in free)
        print('internal pins',marked)
    return free,d,z,(N*G-P)%z


if __name__=='__main__':
    for radius in (2,6,10,20):
        free,d,z,rem=remainder_test(W200,4991,radius,7)
        print('free',radius,len(free),d,z,rem)

def partial_balance():
    w=W200
    k=len(w)
    hh=F(*affine(tuple((i+1)*317//k-i*317//k for i in range(k))))
    require(int(hh)==9266)
    free,_,_,_=remainder_test(w,9266,20,23,[6])
    require(free==[frozenset(i for i,v in enumerate(w) if v==2)])
    P,G=affine(w)
    coeff=sum(3**(k-1-i)*2**sum(w[:i]) for i in free[0])
    running=0
    for i,v in enumerate(w):
        running=3*running+(2**sum(w[:i]) if v==2 else 0)
    require(coeff==running)
    m=242789
    require((P%m,G%m,coeff%m)==(226755,9739,0))
    require(P*pow(G,-1,m)%m==223093)
    print('partial balance',len(free[0]),P%m,G%m,coeff%m,223093)


def preliminary():
    rng=Random(32)
    for i in range(139):
        w=generate(94,4+i%6,rng)
    x,g,W,m,l,H=data(w)
    require(1055 in anchors(w,4,H,W))
    require([len(chain(w,4,1055,p,W,mode)[-1]) for p,mode in
             [(1,'res'),(5,'gcd'),(5,'res')]]==[5,3,0])
    print("preliminary",''.join(map(str,w)),x[0]//g,m,l)


if __name__ == '__main__':
    rng = Random(32)
    for k in (94,147,200,253,306):
        for i in range(500):
            w = generate(k,5+i%6,rng)
            res = data(w) if w else None
            if res:
                x,g,W,m,l,h = res
                print(k,i,''.join(map(str,w)),int(F(x[0],g)),int(W),m,l,int(h),flush=True)
                break
    example()
    component_check()
    partial_balance()
    preliminary()
