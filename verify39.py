"""Second check without pilot37, M3, backwards graph or modular solver."""
from itertools import product
from collections import Counter
import json
from pathlib import Path
from math import prod
from functools import lru_cache

root=Path('research/round39')
if not __debug__:raise RuntimeError

def ends(k,n,A):
    h=k//8
    fixed=[n]
    d=0
    for _ in range(h):
        m=3*fixed[-1]+1
        a=(m&-m).bit_length()-1
        x=m>>a
        if x<=n or x in fixed:return
        fixed.append(x)
        d+=a
    p=fixed[-1]
    def back(path,R):
        j=k-h-len(path)
        y=path[-1] if path else n
        if not (p*3**j<=y<<R and n**j*(y<<R)<=p*(3*n+1)**j):return
        if len(path)==h:
            yield (d,p,R,y)
            return
        for a in range(1,R-j+2):
            z,r=divmod((y<<a)-1,3)
            if r or z<=n or z%3==0 or z in fixed or z in path:continue
            yield from back(path+[z],R-a)
    yield from back([],A-d)

if __name__=='__main__':
    data=json.loads((root/'anchors.json').read_text())
    inputs=set()
    for k in range(51,61):
        for a in range(1,2*k):
            if 2**a<=3**k:continue
            n=7
            while (3*n+1)**k>=n**k<<a:
                if n%3:inputs.add((k,n,a))
                n+=4
    assert inputs=={tuple(r[:3]) for r in data} and len(data)==196
    assert not any(s.get('rest') for k,n,a,s in data)
    assert [(k,n,a) for k,n,a,s in data if s.get('pending')]==[(58,47,92)]
    saved=json.loads((root/'forward.json').read_text())
    assert len(saved)==310 and all(not (extra or ans)[2] for tail,ans,extra in saved)
@lru_cache(300000)
def block(hist):
    (a,X),(_,Y)=hist[-2:]
    # Images of a directed grid form a progression of step 18.
    lo=max(Y[0],(3*X[0]+1)>>a)
    hi=min(Y[-1],(3*X[-1]+1)>>a)
    t=lo+(Y[0]-lo)%Y.step
    if not any((y<<a)%3==1 and ((y<<a)-1)//3 in X
               for y in range(t,min(hi+1,t+3*Y.step),Y.step)):return False
    for m in range(2,len(hist)):
        rows=hist[-m-1:]
        if prod(len(g) for _,g in rows)>512:continue
        for seq in product(*(g for _,g in rows)):
            if len(set(seq))<=m:continue
            errors=[(y<<b)-3*x-1 for x,y,(b,_) in zip(seq,seq[1:],rows)]
            if sum(errors):continue
            if len(set((row[0],v) for row,v in zip(rows,errors)))==len(set(b for b,g in rows[:-1])):break
        else:return False
    return True

@lru_cache(300000)
def choices(low,high,left,prev):
    if low>high:return []
    res=[]
    for a in range(1,min(left,(3*high+1).bit_length()-1)+1):
        m=2<<a
        x=((1<<a)-1)*pow(3,-1,m)%m
        x=low+(x-low)%m
        while x<=high and (x<<prev)%3!=1:x+=m
        if x<=high:res.append((a,range(x,high+1,3*m)))
    return res

def test(k,n,d,p,R,y,width):
    h=k//8
    L=k-2*h
    current={(0,()):(1,1,1,1)}
    for j in range(L+1):
        nxt={}
        for (s,hist),(l,b,u,c) in current.items():
            if j==L:
                if s!=R or l*p>b*(y<<R) or u*p<c*(y<<R):continue
                if block(hist+((0,range(y,y+1)),)):return True
                continue
            if j==0:
                a=((3*p+1)&-(3*p+1)).bit_length()-1
                opts=[(a,range(p,p+1))]
            else:
                r=L-j
                F=y<<(R-s)
                low=max(n+2,1+((p*3**j-1)>>s),1+(F*n**r-1)//(3*n+1)**r)
                high=min(p*(3*n+1)**j//(n**j<<s),F//3**r)
                opts=choices(low,high,R-s-r+1,hist[-1][0])
            for a,G in opts:
                seq=hist+((a,G),)
                if hist and not block(seq):continue
                key=(s+a,seq[-width:])
                lo,lb=l*(3*G[-1]+1),b*G[-1]
                hi,hc=u*(3*G[0]+1),c*G[0]
                if key in nxt:
                    x,z,v,w=nxt[key]
                    if x*lb<lo*z:lo,lb=x,z
                    if v*hc>hi*w:hi,hc=v,w
                nxt[key]=(lo,lb,hi,hc)
        if not nxt:return False
        current=nxt

def envelope(k,n,p,cap):
    L=k-2*(k//8)
    a=((3*p+1)&-(3*p+1)).bit_length()-1
    states={(a,a,range(p,p+1)):(3*p+1,p,3*p+1,p)}
    for j in range(1,L):
        nxt={}
        for (s,b,X),(l,m,u,v) in states.items():
            low=max(n+2,1+((p*3**j-1)>>s))
            high=p*(3*n+1)**j//(n**j<<s)
            for a,G in choices(low,high,cap-s-L+j+1,b):
                if not block(((b,X),(a,G))):continue
                key=(s+a,a,G)
                lo,lb=l*(3*G[-1]+1),m*G[-1]
                hi,hc=u*(3*G[0]+1),v*G[0]
                if key in nxt:
                    x,z,V,W=nxt[key]
                    if x*lb<lo*z:lo,lb=x,z
                    if V*hc>hi*W:hi,hc=V,W
                nxt[key]=(lo,lb,hi,hc)
        states=nxt
    def possible(e):
        d,x,R,y=e
        return any(s==R and l*x<=m*(y<<R) and u*x>=v*(y<<R)
                   and block(((b,G),(0,range(y,y+1))))
                   for (s,b,G),(l,m,u,v) in states.items())
    return possible

def rerun():
    records=json.loads((root/'anchors.json').read_text())
    out=[]
    for k,n,a,s in records:
        E=list(ends(k,n,a))
        if not E:continue
        left=list(filter(envelope(k,n,E[0][1],max(e[2] for e in E)),E))
        counts=[len(E),len(left)]
        for width in (2,3):
            left=[e for e in left if test(k,n,*e,width)]
            counts.append(len(left))
        print(k,n,a,counts,flush=True)
        out.append([k,n,a,counts,left])
        (root/'replay.json').write_text(json.dumps(out)+'\n')
    assert all(not row[-1] for row in out)
    assert list(map(sum,zip(*(r[3] for r in out))))==[122810,1402,4,0]

if __name__=='__main__':rerun()
