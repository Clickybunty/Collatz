"""Lazy complete F7 to F8 decoding. Optional parent r (least positive residue)."""
from cells import *
data=json.loads((out/'F8.json').read_text())
D,T=data['D'],data['T']
rows={x:(tuple(map(int,u)),set(data['profiles'][p])) for u,(xx,p) in data['words'].items() for x in xx}
M=D*T//6
@functools.cache
def pairs(u):
    table=[]
    for i in range(9):
        a,c=coeff(u[:i])
        for b in range(1,9):
            for w,s,t in inverse(b):
                P,Q,E=2**s*3**i,2**a*3**b,2**s*c-2**a*t
                if P*H+E<Q*H:table.append((i,w,P,Q,E))
    return table
def decode(r):
    for l in range(6):
        x=r+l*M
        n=x if x>=H else x+6*M
        u=trace(n,8)
        bad=[i for i in range(1,9) if sum(u[:i])>=bits(i)]
        reasons=[]
        if not bad:
            assert rows[n%D][0]==u
            for i,w,P,Q,E in pairs(u):
                if (P*n+E)%Q==0:reasons.append((i,w,(P*n+E)//Q))
            assert (not reasons)==(n%T in rows[n%D][1])
        yield dict(r=x,binary=x%D,ternary=x%T,least=n,wordAtLeast=u,firstDrop=min(bad,default=None),
                   smallerAtLeast=reasons,open=not bad and not reasons)
if __name__=='__main__':
    import csv
    def test():
        def walk(n):
            for j in range(10):
                yield n
                n=3*n+1
                n//=n&-n
        res={}
        for j in [7,8,9]:
            seen=set();ok=[]
            for n in range(1,H,2):
                orbit=set(list(walk(n))[:j+1])
                if not seen&orbit:ok.append(n)
                seen.update(orbit)
            res[j]=ok
        return res
    if len(sys.argv)>1:
        print(json.dumps(list(decode(int(sys.argv[1]))),indent=1))
    else:
        tally=Counter()
        with (out/'children.csv').open() as f:
            for row in csv.DictReader(f):
                r=int(row['parent'])
                kids=list(decode(r))
                assert int(row['mask'])==sum(1<<l for l,k in enumerate(kids) if k['open'])
                parent=r if r>=H else r+M
                best=min((k['least'] for k in kids if k['open']),default=None)
                tally['dead' if best is None else 'stay' if best==parent else 'rise']+=1
        (out/'least.json').write_text(json.dumps(dict(tally=tally,small=test()),indent=1))
