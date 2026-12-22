from itertools import combinations
from collections import defaultdict
from math import gcd
from functools import reduce
from pathlib import Path
import json
assert __debug__
def step(x):
    y=3*x+1
    a=(y&-y).bit_length()-1
    return a,y>>a
def check(N,k,A,j,M=216):
    X=[N];S=0
    for i in range(j):
        a,y=step(X[-1])
        if y<=N or y in X:return
        X.append(y);S+=a
    t=k-j;s=A-S;x=X[-1];R=(N<<s)-3**t*x if s>=0 else -1
    if R<0 or s<t or s-t>10:return
    top=[0]+[min(((3*N+1)**i*x//N**(i+1)).bit_length()-1,s-(3**(t-i)).bit_length()) for i in range(1,t)]
    if any(v<i for i,v in enumerate(top)):return
    rows=[]
    def visit(m,B):
        i=len(m)
        if i==t:
            w=tuple(v-u for u,v in zip(m,m[1:]+[s]))
            rows.append((B,w))
            return
        for d in range(m[-1]+1,min(top[i],s-t+i)+1):
            visit(m+[d],3*B+2**d)
    visit([0],1)
    W=[p for p in rows if (p[0]-R)%M==0]
    def back(w):
        y=N;used=set(X)
        for a in reversed(w):
            z=((y<<a)-1)//3
            if z<=N or z in used or z%3==0 or step(z)!=(a,y):return False
            used.add(z);y=z
        return True
    def groups(n,f):
        g=defaultdict(list)
        for B,w in W:
            if f and w[0]!=step(x)[0]:continue
            u=w[-n:] if n else ()
            if n and not back(u):continue
            g[u].append(B)
        return g
    def alive(v):return min(v)<=R<=max(v)
    def stat(g):
        return {str(u):[len(v),min(v),max(v),alive(v)] for u,v in g.items()}
    if not W or not alive([b for b,w in W]):return
    data=dict(N=N,k=k,A=A,j=j,X=X,S=S,t=t,s=s,R=R,M=M,total=len(rows),pooled=stat(groups(0,0)),pair=stat(groups(2,0)),forward=stat(groups(0,1)),exact=sum(b==R for b,w in W))
    if (N,k,j)==(47,17,7):return data
    g=groups(3,1)
    if not any(map(alive,g.values())):return
    for n in range(2,6):
        g=groups(n,1)
        data['joint'+str(n)]=stat(g)
        cert={}
        for u,v in g.items():
            if not alive(v):continue
            p=next((p for p in range(2,1000) if all((b-R)%(p*M) for b in v)),None)
            cert[str(u)]=[max(b for b in v if b<=R),min(b for b in v if b>=R),p,reduce(gcd,[abs(b-v[0]) for b in v])]
        data['holes'+str(n)]=cert
    return data
if __name__=='__main__':
    control=check(47,17,27,7)
    assert control['total']==2127 and control['pair']=={'(1, 3)':[101,98857,242929,False],'(5, 3)':[1,74665,74665,False]}
    print(control)
    def candidates():
        for k,A in [(17,27),(29,46),(12,20),(24,39),(41,65),(53,84)]:
            for N in range(7,800,4):
                if N%3==0 or (3*N+1)**k<=2**A*N**k:continue
                for j in range(max(1,k-13),k-7):
                    c=check(N,k,A,j)
                    if c:yield c
    found=[]
    for c in candidates():
        found.append(c)
        if len(found)==12:break
    print(len(found),found[:1])
    Path('research/round51/branches.json').write_text(json.dumps([control,*found],indent=1))
