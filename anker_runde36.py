"""Independent bounded H check. Necessary singleton and local tests, no closure reconstruction."""
from math import prod
from collections import Counter
from naht_runde36 import save

def anchors(k):
    for A in range((3**k).bit_length(),((16**k)//(5**k)).bit_length()):
        n=7
        while (n**k<<A)<=(3*n+1)**k:
            if n%3:yield n,A
            n+=4

def grid(l,r,a,b):
    if l>r:return range(0)
    d=2<<b
    if d>3*r*2+2:return range(0)
    z=(d//2-1)*pow(3,-1,d)%d
    u=next(t for t in (z,z+d,z+2*d) if ((t<<a)-1)%3==0)
    return range(l+(u-l)%(d*3),r+1,d*3)

def forward(n,h):
    X=[n];w=[]
    for j in range(h):
        m=3*X[-1]+1;a=(m&-m).bit_length()-1
        y=m>>a
        if y<=n or y in X:return
        w.append(a);X.append(y)
    return w,X

def test(k):
    stats=Counter();h=k//8;q=k-h
    for n,A in anchors(k):
        stats['anchors']+=1
        v=forward(n,h)
        if not v:continue
        w,P=v;stats['front']+=1
        if k>41:continue
        x=P[-1];s0=sum(w)
        def dfs(j,s,G):
            stats['nodes']+=1
            if stats['nodes']>300000:raise OverflowError
            if j==k:
                if s!=A or ((n<<w[-1])-1)%3:return
                Z=G[:]
                y=n
                for l in range(k-1,q-1,-1):
                    y,r=divmod((y<<w[l])-1,3)
                    if r or y not in G[l]:return
                    Z[l]=range(y,y+1)
                stats['tail']+=1
                for i in range(h,q):
                    a=w[i]
                    if not any((3*u+1)>>a in Z[i+1] if i+1<k else (3*u+1)>>a==n for u in G[i]):return
                stats['edge']+=1
                if prod(3*g[0]+1 for g in Z)<2**A*prod(g[0] for g in Z):return
                if prod(3*g[-1]+1 for g in Z)>2**A*prod(g[-1] for g in Z):return
                stats['open']+=1
                return
            l=max(n+2,1+(x*3**(j-h)-1)//(1<<(s-s0))) if j>h else x
            r=x*(3*n+1)**(j-h)//(n**(j-h)<<(s-s0))
            if l>r:return
            for b in range(2 if j==k-1 else 1,A-s-k+j+2):
                if j==k-1 and s+b!=A:continue
                R=grid(l,r,w[-1],b) if j else (range(n,n+1) if b==1 else range(0))
                if not R:continue
                if h<j<=q:
                    a=w[-1]
                    # test existence of a single exact transition via CRT
                    m=R.step<<a
                    v=((R[0]<<a)-1)
                    if v%3:continue
                    y=G[-1];d=m//3
                    lo=max(y[0],v//3)
                    hi=min(y[-1],((R[-1]<<a)-1)//3)
                    t=lo+(v//3-lo)%d
                    if t>hi or not any(u in y for u in range(t,min(hi+1,t+3*d),d)):continue
                w.append(b)
                dfs(j+1,s+b,G+[R])
                w.pop()
        try:dfs(h,s0,[range(u,u+1) for u in P[:-1]])
        except OverflowError:
            stats['capped']=1
            break
    return dict(stats)

if __name__=='__main__':
    out={}
    for k in range(2,307):
        out[k]=test(k)
        if 'open' in out[k] or 'capped' in out[k] or k in (17,41,306):print(k,out[k],flush=True)
    save('anchors',out)
