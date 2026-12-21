"""Independent forward parity enumeration and affine inverse sieve."""
from collections import Counter
import json,itertools,functools,sys
from pathlib import Path
out=Path('research/round46')
out.mkdir(exist_ok=True,parents=True)
assert __debug__
H=7000
def bits(j):return (3**j).bit_length()
def trace(x,j):
    w=[]
    for _ in range(j):
        y=3*x+1
        a=(y&-y).bit_length()-1
        x=y>>a
        w.append(a)
    return tuple(w)
def coeff(w):
    s=t=0
    for a in w:
        t=3*t+2**s
        s+=a
    return s,t
@functools.cache
def inverse(b):
    ans=[]
    for s in range(b,bits(b)):
        for cut in itertools.combinations(range(1,s),b-1):
            w=tuple(j-i for i,j in zip((0,)+cut,cut+(s,)))
            ans.append((w,*coeff(w)))
    return ans
@functools.cache
def hits(u,b):
    i=len(u)
    a,c=coeff(u)
    g=3**min(i,b)
    m=3**b//g
    cert={}
    for w,s,t in inverse(b):
        P,Q,E=2**s*3**i,2**a*3**b,2**s*c-2**a*t
        if E%g:continue
        if P>Q:
            assert (P-Q)*H+E>=0,(u,w)
            continue
        if P==Q and E>=0:continue
        assert 0<P*H+E<Q*H,(u,w)
        r=(-E//g*pow(P//g,-1,m))%m
        cert.setdefault((m,r),w)
    return cert
def sieve(j):
    D,T=2**bits(j),3**j
    for h in range(1,j+1):
        assert (3*H+1)**h<2**bits(h)*H**h
        assert 2**bits(h)*((H+1)*2**h-3**h)>=3**h*H*2**h
    rows={}
    for x in range(1,D,2):
        u=trace(x+D*H,j)
        if all(sum(u[:i])<bits(i) for i in range(1,j+1)):
            rows.setdefault(u,[]).append(x)
    table={};profiles=[];cells={};records={}
    for u,xs in rows.items():
        assert len(xs)==D//2**(sum(u)+1)
        alive=bytearray([1])*T
        for i in range(j+1):
            for b in range(1,j+1):
                for (m,t),w in hits(u[:i],b).items():
                    if any(alive[t::m]):
                        records.setdefault((u[:i],w,m,t),len(records))
                        alive[t::m]=bytes(T//m)
        if alive not in profiles:profiles.append(alive)
        table[''.join(map(str,u))]=[xs,profiles.index(alive)]
        if any(alive):
            for x in xs:cells[x]=alive
    data=dict(D=D,T=T,H=H,words=table,profiles=[[i for i,a in enumerate(l) if a] for l in profiles],
              witnesses=list(records))
    (out/f'F{j}.json').write_text(json.dumps(data,separators=(',',':')))
    result=dict(j=j,words=len(rows),openWords=sum(any(profiles[b]) for x,b in table.values()),
        openBinary=len(cells),open=sum(map(sum,cells.values())),profiles=sorted(sum(p) for p in profiles if any(p)),
        starts=dict(Counter({k:sum(len(x)*sum(profiles[b]) for u,(x,b) in table.items() if u.startswith(k)) for k in ['11','12']})),
        directFree=sum(map(len,rows.values()))*T,certificates=len(records))
    print(result,flush=True)
    return result,cells
def children(j,a,b):
    D,T=2**bits(j),3**j
    D2,T2=2**bits(j+1),3*T
    M=D*T
    masks=Counter();count=0;least=M*20
    lines=[]
    inv=pow(D,-1,T)
    for x,ts in sorted(a.items()):
        for t,ok in enumerate(ts):
            if not ok:continue
            n=x+D*((t-x)*inv%T)
            mask=0
            for z in range(D2*T2//M):
                y=n+z*M
                if y%D2 in b and b[y%D2][y%T2]:
                    mask+=1<<z
                    count+=1
                    least=min(least,y)
            masks[mask.bit_count()]+=1
            if j==7:lines.append(f'{n},{mask}\n')
    assert count==sum(map(sum,b.values()))
    if lines:(out/'children.csv').write_text('parent,mask\n'+''.join(lines),encoding='ascii')
    return dict(byNumber=dict(masks),open=count,leastResidue=least)
if __name__=='__main__':
    data=[]
    for j in range(7,10):
        row,b=sieve(j)
        if j>7: data[-1]['children']=children(j-1,a,b)
        data.append(row)
        a=b
        (out/'counts.json').write_text(json.dumps(data,indent=2))
