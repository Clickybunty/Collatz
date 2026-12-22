"""Exact comparison using the identical list and two chain capacities."""
from residue import analyze,walk,F,json,Path
assert __debug__
def tighter(x,N,w):
    u=walk(x)[1]
    y=(2**w[-1]*N-1)//3
    target=F(2**sum(w[1:-1])*(y+1),27*(u+1))
    cap=F(1)
    v=N+2
    for d in sorted(w[1:-2],reverse=True):
        while v%3==0 or v in [u,x,y]:v+=2
        cap*=F((v+1)*2**(d-1),v*2**(d-1)+1)
        v+=2
    cap*=F((y+1)*2**(w[-2]-1),y*2**(w[-2]-1)+1)
    return [str(target),str(cap),target<=cap]
rows=[]
for i in [0,1,100,10000,10**40]:
    N,x=47+2916*i,791+49152*i
    r=analyze(N,x,5,12,3,2)
    assert r['R']==299 and sorted(r['joint'])==sorted(r['chain'])==[227,731,875,1451]
    r['ordered']={z:tighter(x,N,w) for z,w in r['joint'].items()}
    assert [z for z,(_,_,ok) in r['ordered'].items() if not ok]==[227]
    rows.append(r)
Path('research/round50/chains.json').write_text(json.dumps(rows,indent=2)+'\n')
print(rows[0]['ordered'])
