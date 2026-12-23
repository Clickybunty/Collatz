from model import *
from itertools import accumulate
from fractions import Fraction
def direct(w):
 return [sum(3**(len(w)-1-t)<<s for t,s in enumerate(accumulate(w[i:]+w[:i],initial=0)) if t<len(w)) for i in range(len(w))]
def allfour(b):
 for i,j,h,l in combinations(range(len(b)),4):
  for x,y,z in [(j,h,l),(h,j,l),(l,j,h)]:
   v=abs(b[i]+b[x]-b[y]-b[z]);yield [i,x,y,z,v,core(v)]
def rank(ts):
 piv={}
 for t in ts:
  a={j:Fraction(1 if j in t[:2] else -1) for j in t}
  while a:
   i=min(a)
   if i not in piv:
    piv[i]={j:x/a[i] for j,x in a.items()};break
   c=a[i]
   for j,x in piv[i].items():
    a[j]=a.get(j,0)-c*x
    if not a[j]:del a[j]
 return len(piv)
def main():
 small=[]
 for w in [[1,1,1,4],[1,1,2,3],[1,1,3,2],[1,2,1,3],[1,2,2,2],[1,1,1,1,4]]:
  b,d=states(w);assert b==direct(w) and min(b)>d
  q=list(allfour(b))
  assert (min(x[-1] for x in q if x[-1])>=d)==(len(w)==5)
  small.append(dict(w=w,b=b,d=d,tests=q))
 r=json.loads((out.parent/'s02/combined306.json').read_text())
 b=direct(r['w']);d=r['d'];assert b==r['b']
 rows=json.loads((out/'model.json').read_text())['witnesses']
 # Alternative splitting: exact binary valuation, then ternary.
 P=sorted((b[i]+b[j],i,j) for i,j in combinations(range(306),2))
 assert len({x for x,*_ in P})==len(P)
 got=set()
 def visit(g,u):
  if len(g)<2:return
  if len(g)<9:
   for (x,i,j),(y,h,l) in combinations(g,2):
    if len({i,j,h,l})<4:continue
    z=y-x
    for p in (3,2):
     while z%p==0:z//=p
    if z<d:got.add((i,j,h,l,z))
   return
  by=defaultdict(list)
  for t in g:by[t[0]%(3*u)].append(t)
  for sub in by.values():visit(sub,3*u)
  for n,(x,i,j) in enumerate(g):
   m=n+1
   while m<len(g) and g[m][0]-x<u*d:
    y,h,l=g[m];m+=1
    if (y-x)%(3*u)==0 or len({i,j,h,l})<4:continue
    z=(y-x)//u
    while z%2==0:z//=2
    got.add((i,j,h,l,z))
 groups=[P];u=1
 while groups:
  for group in groups:visit(group,u)
  u*=2;groups=split(P,u)
 assert got=={(*r['indices'],r['core']) for r in rows}
 assert rank([r['indices'] for r in rows])==32
 assert sum(r['start'] for r in rows)==14
 assert len({x[-1] for x in got})==12
 z=json.loads((out.parent/'s02/valley306.json').read_text())
 v=direct(z['w']);assert v==z['b']
 vp=sorted((v[i]+v[j],i,j) for i,j in combinations(range(306),2))
 a=[(y-x,i,j,h,l) for g in split(vp,2**20) for (x,i,j),(y,h,l) in zip(g,g[1:]) if 0<y-x<d*2**20]
 print(len(got),len(a),len(set(x[0] for x in vp)))
 (out/'checks.json').write_text(json.dumps(dict(small=small,verified=len(got),valleyNear=a,valleyDistinct=len(set(x[0] for x in vp))),indent=1))
if __name__=='__main__':main()
