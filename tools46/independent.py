from pathlib import Path
import json
from collections import Counter
import csv
root=Path('research/round46')
assert __debug__
def inv(n,y,b):
    if y<n:return True
    if not b or y%3==0:return False
    x=((2 if y%3==2 else 4)*y-1)//3
    while (x+1)*2**(b-1)<=n*3**(b-1):
        if inv(n,x,b-1):return True
        x=4*x+1
    return False
def orbit(n,j):
    w=[];xs=[n]
    for _ in range(j):
        n=3*n+1;a=0
        while n%2==0:n//=2;a+=1
        xs.append(n);w.append(a)
    return w,xs
def check(j):
    f=json.loads((root/f'F{j}.json').read_text())
    D,T=f['D'],f['T']
    seen=set();rows={};total=0
    for word,(xx,id) in f['words'].items():
        w=list(map(int,word))
        u=2**(sum(w)+1)
        assert xx==list(range(xx[0]%u,D,u))
        alive=set(f['profiles'][id])
        for x in xx:
            assert x not in seen
            seen.add(x)
            rows[x]=alive
        n=xx[0]+u*((7000-xx[0]+u-1)//u)
        for t in range(T):
            z,ys=orbit(n,j)
            assert z==w
            assert (n%T in alive)==(not any(inv(n,y,j) for y in ys))
            n+=u
        total+=len(xx)*len(alive)
    assert seen=={x for x in range(1,D,2) if min(orbit(x+D,j)[1])==x+D}
    if j==7:
        Z=[x for x in range(12288) if x%4096 in seen and x%3]
        assert len(Z)==452
        (root/'Z.json').write_text(json.dumps(Z))
    if j==8:
        hist=Counter()
        with (root/'children.csv').open() as stream:
            for n,m in list(csv.reader(stream))[1:]:
                n=int(n);m=int(m)
                mask=sum(1<<l for l in range(6) if (y:=n+l*8957952)%T in rows.get(y%D,()))
                assert mask==m
                hist[m.bit_count()]+=1
        assert sum(hist.values())==188244 and sum(i*v for i,v in hist.items())==total
    print(j,total,flush=True)
    return total
res={j:check(j) for j in [7,8,9]}
(root/'independent.json').write_text(json.dumps(res))
