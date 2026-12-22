"""Exact finite tests and graphic. Python 3.10+ without -O."""
from pathlib import Path
from math import prod
from collections import Counter
from fractions import Fraction as F
import json
assert __debug__
root=Path(__file__).resolve().parent
def edge(x):
 y=3*x+1
 return (y&-y).bit_length()-1,y//(y&-y)
def inspect(X):
 A,Z=zip(*map(edge,X))
 Y=sorted(Z)
 X=sorted(X)
 k=len(X)
 assert all(x>0 and x%2 for x in X+Y)
 R=Counter(X)-Counter(Y)
 S=Counter(Y)-Counter(X)
 grid=sorted(set(X+Y))
 rows=[]
 for a,b in zip(grid,grid[1:]):
    p=sum(x<=a<y for x,y in zip(X,Z))
    n=sum(y<=a<x for x,y in zip(X,Z))
    d=sum(x<=a for x in X)-sum(y<=a for y in Y)
    assert d==p-n
    rows.append([a,b,d,p,n])
 W=sum((b-a)*abs(d) for a,b,d,_,_ in rows)
 assert W==sum(abs(x-y) for x,y in zip(X,Y))
 W2=sum((x-y)**2 for x,y in zip(X,Y))
 E=sum((b-a)*d*d for a,b,d,_,_ in rows)
 dist=lambda X,Y:sum(abs(x-y) for x in X for y in Y)
 assert 2*E==2*dist(X,Y)-dist(X,X)-dist(Y,Y)
 phi={grid[0]:0}
 for a,b,d,_,_ in rows:phi[b]=phi[a]-(b-a)*((d>0)-(d<0))
 assert W==sum(phi[x]-phi[y] for x,y in zip(X,Z))
 raw=sum(abs(x-y) for x,y in zip(X,Z))
 assert raw-W==2*sum((b-a)*min(p,n) for a,b,d,p,n in rows)
 assert W>=2*sum(R.values())
 V=sum(F(1,x*x) for x in X)-sum(F(1,x) for x in X)**2/k
 assert prod(3*x+1 for x in X)==2**sum(A)*prod(Y)
 moments=[sum(x**j-y**j for x,y in zip(X,Y)) for j in range(1,5)]
 assert sum((b-a)*d for a,b,d,_,_ in rows)==-moments[0]
 mod={m:sum((Counter(x%m for x in X)-Counter(y%m for y in Y)).values()) for m in range(2,33)}
 changes=[d>0 for _,_,d,_,_ in rows if d]
 return dict(X=X,images=Z,Y=Y,A=sum(A),depth=A,V=str(V),left=sorted(R.elements()),right=sorted(S.elements()),prodX=prod(X),prodY=prod(Y),moments=moments,W=W,W2sq=W2,E=E,raw=raw,mod=mod,changes=sum(a!=b for a,b in zip(changes,changes[1:])),cells=rows,phi=phi)
cases={'reference':[47,55,71,73,83,107,125,169,343,499,535,665,667,889,1133,1241,1265],
       'ten':[7,11,37,49,95,107,143,215,289,713],
       'one':[1],'open':[5,7],'two':[7,11,13,17],
       'repeat':[1,1],'multi':[7,29]}
D={n:inspect(x) for n,x in cases.items()}
r=D['reference']
assert r['left']==[73,169,343,535,665,889,1133,1241,1265] and r['right']==[127,161,425,515,749,803,931,949,1001]
assert (r['A'],r['W'],r['moments'][0])==(27,1092,652)
for r in [D['reference'],D['ten']]:
 assert min(r['X'])==min(r['Y'])>1 and len(set(r['X']))==len(set(r['Y']))==len(r['X'])
 assert all(x%3 for x in r['X']+r['Y']) and r['prodX']==r['prodY'] and F(r['V'])>0
r=D['ten']
assert r['moments'][0]==r['mod'][4]==r['mod'][6]==0 and r['W']>0
assert D['one']['W']==D['repeat']['W']==0 and D['two']['W']==2
def tensor(m,h):
 # equal powers through h and products, arbitrary common residue
 A=[1+6*m*i for i in range(1,2**(h+1)+1) if (i-1).bit_count()%2==0]
 B=[1+6*m*i for i in range(1,2**(h+1)+1) if (i-1).bit_count()%2]
 c=1+6*m*max(A+B)
 X=A+[b*c for b in B];Y=B+[a*c for a in A]
 assert len(set(X+Y))==len(X+Y) and prod(X)==prod(Y)
 assert all(sum(x**j for x in X)==sum(y**j for y in Y) for j in range(h+1))
 assert all(x%m==1%m for x in X+Y)
 return dict(X=X,Y=Y,m=m,h=h)
D['free']=tensor(12,3)
for i in range(1,41):
 x=1+4*i
 assert edge(x)==(2,1+3*i) if i%2==0 else edge(x)[0]>2
for i in range(1,11):
 n=2**i-1
 for j in range(i):
    assert n==3**j*2**(i-j)-1 and n%2
    n=(3*n+1)//2
 assert n==3**i-1
for n,r in D.items():
 if n!='free':print(n,{i:r[i] for i in ['A','W','W2sq','E','raw','changes','moments']},[m for m,d in r['mod'].items() if not d])
(root/'data.json').write_bytes((json.dumps(D,indent=2)+'\n').encode())
svg=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1060 620"><rect width="1060" height="620" fill="#faf8f3"/><g font-family="Arial,sans-serif" fill="#19344d">',
 '<text x="50" y="46" font-size="26" font-weight="bold">Wo sich Quellen und Bilder unterscheiden</text>',
 '<text x="50" y="79" font-size="18">D(t) = Anzahl Quellen bis t − Anzahl Bilder bis t. Grün markiert Überschuss, Orange Fehlbestand.</text>']
for name,y in [('reference',225),('ten',478)]:
 r=D[name]; M=max(r['X']+r['Y'])
 svg.append(f'<text x="50" y="{y-98}" font-size="20">{len(r["X"])} Quellen     |     W = {r["W"]}     |     signierte Fläche = {-r["moments"][0]}</text>')
 for a,b,d,_,_ in r['cells']:
    col='#008174' if d>0 else '#d95f37'
    svg.append(f'<rect x="{73+910*a/M:.3f}" y="{y-26*max(0,d)}" width="{910*(b-a)/M:.3f}" height="{26*abs(d)}" fill="{col}"/>')
 for j in [-3,-2,-1,0,1,2,3]:
    svg.append(f'<text x="45" y="{y-26*j+6}">{j}</text><path d="M70 {y-26*j}h920" stroke="#19344d" opacity="{1 if not j else 0.18}"/>')
 for j in range(6):
    svg.append(f'<text text-anchor="middle" x="{73+182*j}" y="{y+106}">{M*j//5}</text>')
svg.append('</g></svg>')
(root/'cuts.svg').write_bytes('\n'.join(svg).encode())
# Additional certificates used in the reports.
for key in ('reference','ten'):
 r=D[key]
 m=max(r['X']+r['Y'])
 c=Counter(r['X']);c.subtract(r['Y'])
 u=v=0
 for j in range(m,-1,-1):
    u,v=3*u-4*v+c[j]*5**(m-j),4*u+3*v
 assert (u%101,v%101)==((0,44) if key=='reference' else (84,87))
 for j in range(1,5):
    assert -sum(d*(b**j-a**j) for a,b,d,_,_ in r['cells'])==r['moments'][j-1]
assert 11009**2<12121*10000 and 296*50982<15091200
assert 730*1192<652*1338<=732*1192
for w,xs,d in [([1,1,3],[19,31,49],5),([1,1,1,2,3],[227,347,527,797,601],13)]:
 for i,x in enumerate(xs):assert 3*x+d==2**w[i]*xs[(i+1)%len(xs)]
def T(n):return (3*n+1)//2 if n%2 else n//2
for L in range(1,12):
 masks=set()
 for x in range(2**L):
    n=x; mask=0
    for _ in range(L):
        mask=2*mask+n%2
        n=T(n)
    masks.add(mask)
 assert len(masks)==2**L
print('Parity bijections 1..11, rational cycles, moment and spectral certificates OK')
