"""Supplementary V4/V5 stream after V7."""
from suche_runde35 import *
from math import prod

def costs(x,A):
    F=sum(x[:-1])-4
    C=sum((4-(1<<a))*y for a,y in zip(A,x[1:]))+4*(x[0]-x[-1])
    return F,C,C-F

def run_capacity(extra=False):
    h=14
    rng=Random(35000+h)
    pool={n:v for n in range(1001,99002,2) if (v:=ends(n,h))}
    ns=list(pool)
    counts=Counter()
    done=set()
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
        if max(map(len,Y))>14 or prod(map(len,Y))>30000:continue
        counts['box']+=1
        if not next(exact(Y,A[:2]),None) or not next(exact(Y[2:],A[2:]),None): continue
        if not greedy(Y,A) or next(exact(Y,A),None):continue
        counts['joint']+=1
        J=[(v,x) for v,x in joint(Y,A) if len(set(x))==5]
        if not any(min(v)>=0 for v,x in J): continue
        counts['passes']+=1
        F,C,D=zip(*(costs(x,A) for _,x in J))
        if 0 in D:continue
        kind='gap' if max(D)>0 else 'strict' if max(C)>=min(F) else 'plain'
        if extra and (kind=='plain' or not set(F)&set(C)):continue
        counts[kind]+=1
        if kind in done or counts[kind]>30:continue
        option=[x for v,x in J if min(v)>=0] if extra=='link' else extra
        data=complete(n,h,e,i,s,H,t,kind,counts,True,option)
        if data:
            print(kind,n,t,len(J),sorted(set(D)),flush=True)
            tag='link' if extra=='link' else 'chain' if extra else ''
            (out/f'cost_{kind}{tag}.json').write_text(json.dumps(data,indent=1)+'\n')
            done.add(kind)
        if len(done)==(2 if extra else 3):break
    print(t,counts)

if __name__=='__main__':run_capacity('link' if '--link' in sys.argv else '--chain' in sys.argv)
