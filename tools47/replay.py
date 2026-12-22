"""Check table by pulling an odd endpoint back through every inverse suffix."""
from pathlib import Path
from fractions import Fraction
import json
assert __debug__
out=Path('research/round47')
d=json.loads((out/'windows.json').read_text())
q=3**47468
t=Fraction(2**75235-q,q)
assert 0<t<1
lo=sum((-1)**(j+1)*t**j/j for j in range(1,5))
hi=lo+t**5/5
a,b=d['Kscaled18']
assert a<lo*10**18<hi*10**18<b
report={}
for N in [1044289613,1044278632]:
    # x_start=(m*endpoint-c)/g
    paths=[(N,2*N-1,1,0,1)]
    report[N]=[]
    for row in d[str(N)]['table']:
        nxt=[];counts=[]
        for l,h,m,c,g in paths:
            for a in [1,2]:
                M,C,G=m<<a,(c<<a)+g,3*g
                L=max(l,(N*G+C+M-1)//M);H=min(h,((2*N-1)*G+C)//M)
                if L>H:continue
                nxt.append((L,H,M,C,G))
                num=0
                for unit in (1,5):
                    r=((C+unit*G)//2*pow(M//2,-1,3*G))%(3*G)
                    if r%2==0:r+=3*G
                    num+=(H-r)//(6*G)-(L-1-r)//(6*G)
                counts.append(num)
        paths=nxt
        assert sum(counts)==row['P']
        report[N].append([row['b'],sum(counts),max(counts,default=0)])
    print(N,report[N][-6:])
(out/'inverse.json').write_text(json.dumps(report,indent=2)+'\n')
