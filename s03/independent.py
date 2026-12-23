from itertools import accumulate
import sys
sys.path.insert(0,'beratung03')
from model import *
out=Path('s03')
def direct(w):
 return [sum(3**(len(w)-1-t)<<s for t,s in enumerate(accumulate(w[i:]+w[:i],initial=0)) if t<len(w)) for i in range(len(w))]

def verify(name):
 r=json.loads(Path(('s03/' if name=='candidate' else 's02/')+name+'.json').read_text())
 b=direct(r['w']);d=r['d'];assert b==r['b'] and min(b)>d>0 and len(set(b))==len(b)
 tab=json.loads((out/(name+'Hits.json')).read_text())
 def check(n,z):
  a=abs(z)
  if not a:return 0
  a>>=(a&-a).bit_length()-1
  while a%3==0:a//=3
  return a
 best=[]
 for n in [2,3]:
  hits=set()
  low=None
  for i,j in combinations(range(len(b)),2):
   for h in (range(len(b)) if n==3 else [-1]):
    if h in (i,j):continue
    z=b[i]-b[j] if n==2 else b[i]+b[j]-2*b[h]
    a=check(n,z)
    if a and (low is None or a<low[0]):low=[a,i,j,h]
    if 0<a<11*d:hits.add((i,j,h,a) if n==3 else (i,j,a))
  assert hits=={tuple(x[:n+1]) for x in tab[str(n)]['records']}
  best.append(low)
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
    if z<11*d:got.add((i,j,h,l,z))
   return
  by=defaultdict(list)
  for t in g:by[t[0]%(3*u)].append(t)
  for sub in by.values():visit(sub,3*u)
  for n,(x,i,j) in enumerate(g):
   m=n+1
   while m<len(g) and g[m][0]-x<11*u*d:
    y,h,l=g[m];m+=1
    if (y-x)%(3*u)==0 or len({i,j,h,l})<4:continue
    z=(y-x)//u
    while z%2==0:z//=2
    got.add((i,j,h,l,z))
 groups=[P];u=1
 while groups:
  for group in groups:visit(group,u)
  u*=2;groups=split(P,u)

 assert got=={tuple(x[2:4]+x[:2]+[x[4]]) for x in tab['4']['records']}
 assert all(0<a[0] for a in best)
 print(name,[x[0]//d for x in best],len(got),flush=True)
 return dict(minima=best,g=math.gcd(b[0],d),minimum=min(b),quad=len(got))
(out/'independent.json').write_text(json.dumps({x:verify(x) for x in ['candidate','combined306','valley306']},indent=1))
