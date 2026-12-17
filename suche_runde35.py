"""V7 discovery. No use of the full affine offset."""
from suche_runde34 import exact,greedy,joint,classify
from wort_runde34 import m02,bridge
from itertools import accumulate,product,groupby
from collections import Counter
from pathlib import Path
from random import Random
from functools import lru_cache
import sys,json

out=Path('research/round35')
k=306

def ends(n,h):
    if n%3==0: return
    x=y=n
    front=[]; tail=[]
    for j in range(h+8):
        t=3*x+1
        a=(t&-t).bit_length()-1
        x=t>>a
        if x<=n: return
        front.append(a)
        if front[-7:]==[1]*7: return
        b=next(b for b in range(2,6) if ((y<<b)-1)%9 in (3,6))
        y=((y<<b)-1)//3
        tail.append(b)
        if j==h-1: p=(x,sum(front),y,485-sum(tail))
    return front,tail[::-1],p

def limits(n,h,p,j,s):
    x,a,y,b=p
    u=j-h; v=k-h-j
    D=1<<s
    l=max(n+2,(n*3**j+D-1)//D)
    r=(n*(3*n+1)**j//n**j)>>s
    if not u>=0 or v<0: return l,r,l,r
    P=1<<(s-a)
    Z=y<<(b-s)
    return (l,r,max(l,(x*3**u+P-1)//P,1+(Z*n**v-1)//(3*n+1)**v),
            min(r,(x*(3*n+1)**u//n**u)//P,Z//3**v))

def domain(l,r,prev,a):
    d=2<<a
    t=pow(3,-1,d)*(d//2-1)%d
    t+=d*(((-1)**prev-t)*d%3)
    return range(l+(t-l)%(3*d),r+1,3*d)

def boxes(n,h,p,i,s,H):
    X=[];Y=[]
    for j in range(5):
        l,r,L,R=limits(n,h,p,i+j,s+sum(H[1:j+1]))
        y=domain(L,R,*H[j:j+2])
        if not 0<len(y)<=40: return
        Y.append(y)
        X.append(domain(l,r,*H[j:j+2]))
    return X,Y

def d03(n,h,p,w,new=False):
    S=list(accumulate(w,initial=0))
    fixed={0:n,k:n}
    for j in range(h):
        fixed[j+1]=(3*fixed[j]+1)>>w[j]
        fixed[k-j-1]=((fixed[k-j]<<w[k-j-1])-1)//3
    def box(j):
        if j in fixed: return (fixed[j],)*2
        t=limits(n,h,p,j,S[j])
        return t[2:] if new else t[:2]
    for j,a in enumerate(w):
        if a!=1 or w[j-1]==1: continue
        r=w[j:].index(next(b for b in w[j:] if b!=1))
        l,u=box(j); L,U=box(j+r)
        l=max(l,(((L+1)<<r)-1)//3**r)
        x=l+((2<<r)-1-l)%(4<<r)
        if x>u or ((x+1)*3**r>>r)>U+1: return False
    return True

def chain(n,h,p,w,lock=None):
    S=list(accumulate(w,initial=0))
    x=n
    seq=[x]
    for j in range(1,h+1):
        x=(3*x+1)>>w[j-1]
        seq.append(x)
    for j in range(h+1,k-h):
        l,r=limits(n,h,p,j,S[j])[2:]
        y=domain(max(l,((3*x)>>w[j-1])+1),r,w[j-1],w[j])
        if not y:return False
        if lock and lock[0]<=j<=lock[0]+4:
            x=lock[1][j-lock[0]]
            if x not in y:return False
        else:x=y[0]
        seq.append(x)
    if p[2]<<w[k-h-1]<=3*x:return False
    y=n
    for a in reversed(w[-h:]):
        y=((y<<a)-1)//3
        seq.append(y)
    return len(set(seq))==k

def complete(n,h,ends_n,i,s,H,t,kind,counts,strong,extra=False):
    F,T,p=ends_n
    rng=Random(1000000*h+t)
    if i-1-len(F)>s-H[0]-sum(F) or k-i-5-len(T)>485-s-sum(H[1:])-sum(T):return
    for j in range(5000):
        left=bridge(rng,i-1-len(F),s-H[0]-sum(F))
        right=bridge(rng,k-i-5-len(T),485-s-sum(H[1:])-sum(T))
        w=F+left+H+right+T
        if len(w)!=k or '1111111' in ''.join(str(min(9,d)) for d in w): continue
        x=n
        for d in w: x=(3*x+1)*pow(2,-d,35)%35
        if (x-n)%35: continue
        S=list(accumulate(w,initial=0))
        if any(3**a<1<<b for a,b in enumerate(S[:-1])): continue
        if not d03(n,h,p,w): continue
        if strong:
            if not d03(n,h,p,w,True): continue
            if not all(domain(*limits(n,h,p,j,S[j])[2:],w[j-1],w[j]) for j in range(h+1,k-h)): continue
        if extra and not chain(n,h,p,w):continue
        if isinstance(extra,list) and not any(chain(n,h,p,w,(i,path)) for path in extra): continue
        cost=m02(w)
        M=max((n*(3*n+1)**a//n**a)>>b for a,b in enumerate(S[:-1]))
        if cost[0]>M-n: continue
        return dict(n=n,h=h,i=i,s=s,H=H,w=w,kind=kind,trial=t,attempt=j,
                    M=M,m02=cost,localD03=d03(n,h,p,w,True),counts=dict(counts))

def run(h,strong=False,extra=False):
    rng=Random(35000+h)
    pool={n:v for n in range(1001,99002,2) if (v:=ends(n,h))}
    ns=list(pool)
    print(h,len(ns),flush=True)
    counts=Counter()
    done={'B'} if extra else set()
    for t in range(300000):
        n=rng.choice(ns);i=rng.randint(85,235);s=(3**i).bit_length()-1-rng.randrange(5)
        A=rng.sample([1,2,3],2)
        A+=rng.choice([A[:],A[::-1]])
        H=[rng.randint(1,4)]+A+[rng.randint(1,4)]
        e=pool[n]
        if (3**(i-1)<1<<(s-H[0]) or 3**(i+5)<1<<(s+sum(H[1:]))): continue
        if s+sum(H[1:])>e[2][3]: continue
        pair=boxes(n,h,e[2],i,s,H)
        if not pair: continue
        X,Y=pair
        counts['box']+=1
        if not next(exact(X,A),None): continue
        counts['old']+=1
        if not next(exact(Y,A[:2]),None) or not next(exact(Y[2:],A[2:]),None): continue
        if not greedy(Y,A) or next(exact(Y,A),None):continue
        counts['joint']+=1
        S=set(dict(joint(Y,A)))
        kind=S and classify(S)
        if not kind or kind in done: continue
        counts[kind]+=1
        if counts[kind]>150:continue
        print(t,n,i,H,kind,len(S),[len(r) for r in Y],flush=True)
        data=complete(n,h,e,i,s,H,t,kind,counts,strong,extra)
        if data:
            print('FOUND',h,kind,t,data['attempt'],data['localD03'],flush=True)
            out.mkdir(exist_ok=True)
            tag='chain' if extra else 'plus' if strong else ''
            (out/f'{h}{kind}{tag}.json').write_text(json.dumps(data,indent=1)+'\n')
            done.add(kind)
        if len(done)==2: break
    print(counts)

if __name__=='__main__':
    if '--chain' in sys.argv:run(14,True,True)
    else:
        for h in (14,20): run(h,'--plus' in sys.argv)
