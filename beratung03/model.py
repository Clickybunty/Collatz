"""One fixed S02 word. Exact integer tests, no random search."""
import json, math
from pathlib import Path
from itertools import combinations
from collections import defaultdict, Counter
out=Path(__file__).parent
assert __debug__
def val(x,p):
 assert x
 x=abs(x);n=0
 while x%p==0:x//=p;n+=1
 return n
def core(x):
 if not x:return 0
 x=abs(x);x//=x&-x
 while x%3==0:x//=3
 return x
def states(w):
 k=len(w);d=2**sum(w)-3**k
 b=[]
 for i in range(k):
  x=s=0
  for a in w[i:]+w[:i]:x=3*x+(1<<s);s+=a
  b.append(x)
 assert all(3*b[i]+d==b[(i+1)%k]<<a for i,a in enumerate(w))
 return b,d
def split(seq,m):
 buckets=defaultdict(list)
 for row in seq:buckets[row[0]%m].append(row)
 return [g for g in buckets.values() if len(g)>1]
def main():
 r=json.loads((out.parent/'s02/combined306.json').read_text())
 w=r['w'];b,d=states(w);k=len(w)
 assert b==r['b'] and d==r['d'] and min(b)>d>0 and math.gcd(d,b[0])==1
 P=sorted((b[i]+b[j],i,j) for i,j in combinations(range(k),2))
 assert len({x for x,i,j in P})==len(P)==46665
 U=2**20
 near=[(y-x,i,j,h,l) for g in split(P,U) for (x,i,j),(y,h,l) in zip(g,g[1:]) if y-x<U*d]
 assert len(near)==2
 found={};tested=0
 def test(x,y):
  nonlocal tested
  tested+=1
  a,i,j=x;c,h,l=y
  if len({i,j,h,l})!=4:return
  z=c-a
  if core(z)<d:found[i,j,h,l]=z
 # Exact v3=b0: descend powers of two until a bucket becomes small.
 # For higher v2, recurse even when no close neighbour was found yet.
 def walk(g,u):
  if len(g)<=6 or g[-1][0]-g[0][0]<u*d:
   for x,y in combinations(g,2):test(x,y)
   return
  bound=u*d
  for i,x in enumerate(g):
   j=i+1
   while j<len(g) and g[j][0]-x[0]<bound:
    test(x,g[j]);j+=1
  part=[[],[]]
  for x in g:part[(x[0]//u)%2].append(x)
  for sub in part:
   if len(sub)>1:walk(sub,u*2)
 u=1;groups=[P]
 while groups:
  for g in groups:walk(g,u)
  u*=3;groups=split(P,u)
 def advance(t):
  a,c,h,l=[(i+1)%k for i in t]
  return (*sorted((a,c)),*sorted((h,l)))
 edges={}
 for t,z in found.items():
  if len({w[i] for i in t})==1:
   y=advance(t)
   assert found[y]<<w[t[0]]==3*z
   edges[t]=y
 roots=set(found)-set(edges.values())
 data=[]
 for t,z in sorted(found.items(),key=lambda i:(core(i[1]),i[0])):
  data.append(dict(indices=t,delta=z,v2=val(z,2),v3=val(z,3),core=core(z),start=t in roots))
 assert len(found)==len(roots)+len(edges)
 # rational rank of coefficient vectors by exact elimination
 piv={}
 for t in found:
  v=[int(i in t[2:])-int(i in t[:2]) for i in range(k)]
  for i,x in enumerate(v):
   if not x:continue
   if i not in piv:piv[i]=v;break
   p=piv[i];v[:]=[p[i]*a-x*c for a,c in zip(v,p)]
   g=math.gcd(*v)
   if g:v[:]=[a//g for a in v]
 s=dict(count=len(data),components=len(roots),rank=len(piv),cores=len({x['core'] for x in data}),calls=tested)
 print(s,data[:1],flush=True)
 t=(16,19,2,4)
 def delta(b,t):return b[t[0]]+b[t[1]]-b[t[2]]-b[t[3]]
 z=delta(b,t);z1=delta(b,advance(t))
 assert 2*z1==3*z and z==core(z)*2**28 and z1==core(z)*3*2**27
 assert {x[0] for x in near}=={z,z1}
 variants=[]
 for i in [3,14,17,29,100,300]:
  v=w.copy();v[i],v[i+1]=v[i+1],v[i]
  if v==w:continue
  bb,dd=states(v);a=delta(bb,t)
  variants.append([i,val(a,2),val(a,3),core(a),0<core(a)<dd,min(bb)>dd])
 (out/'model.json').write_text(json.dumps(dict(summary=s,D=d,near=near,variants=variants,witnesses=data),indent=1))
if __name__=='__main__':main()
