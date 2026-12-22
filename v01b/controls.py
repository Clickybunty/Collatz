from pathlib import Path
from math import gcd,prod
from collections import Counter
import csv,json
from fractions import Fraction
assert __debug__
pairs=Counter()
low=[]
seen=set()
for a in list(csv.reader(open('filtered_collatz_results.csv')))[1:]:
 n,t,y,d=map(int,a)
 assert n not in seen and n>1 and t==2*n and abs(t-y)==d
 seen.add(n)
 u=h=0
 x=n
 found=False
 while True:
    assert abs(x-t)>=d
    if x==y and not found:
        found=True
        pairs[u,h]+=1
    if x==1:break
    if x%2:x=3*x+1;u+=1
    else:x//=2;h+=1
    assert u+h<5000
 assert found and d<=t-4
 if 50000*d<209*n:low.append((n,d))
assert pairs[53,83]==29788
g=3**53-2**84
assert g>0 and 50000*g>209*2**83
print(len(seen),low,flush=True)
def u(x):
 t=3*x+1
 return t//(t&-t)
sol=[];counts=Counter()
def visit(k,A,m,lo,p,q,xs):
 # p/q remaining product of 3+1/x
 gap=p-3**m*q
 if gap<=0:return
 if m==1:
    z,e=divmod(q,gap)
    if not e and z>=lo and z%2:
        x=xs+[z];y=list(map(u,x))
        if sum(x)==sum(y):
            assert prod(x)==prod(y) and len(set(x))==k
            sol.append(x)
    return
 # independent monotone interval bisection; deliberately retain multiples of three
 def ok(z):return q*(3*z+1)**m>=p*z**m
 if not ok(lo):return
 l=lo;r=lo*2
 while ok(r):r*=2
 while r-l>1:
    v=(l+r)//2
    if ok(v):l=v
    else:r=v
 for z in range(lo,l+1,2):
    if m==2:counts[k,A]+=1
    visit(k,A,m-1,z+2,p*z,q*(3*z+1),xs+[z])
for k in range(1,6):
 for A in range(k,2*k):
    if 2**A>3**k:visit(k,A,k,3,2**A,1,[])
assert sorted(sol)==[[7,65,1801,2123,2401],[7,73,737,1027,1265]]
out=dict(models=sol,counts={str(k):v for k,v in counts.items()},sample=len(seen),low=low,minRatio=str(min(Fraction(d,n) for n,d in low)),visits5383=pairs[53,83],powerGap=g)
Path('v01b/controls.json').write_text(json.dumps(out,indent=2))
print(out)
