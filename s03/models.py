import sys
sys.path.insert(0,'beratung03')
from model import *
out=Path('s03')
def examine(name):
 src=Path(('s03/' if name=='candidate' else 's02/')+name+'.json')
 w=json.loads(src.read_text())['w']
 b,d=states(w);k=len(w)
 assert b==json.loads(src.read_text())['b']
 rows=[{}, {}, {}]
 def test(n,t,z):
  a=core(z)
  if 0<a<11*d:
   rows[n][t]=[a,val(z,2),val(z,3),1 if z>0 else -1]
 for i,j in combinations(range(k),2):
  test(0,(i,j),b[i]-b[j])
  x=b[i]+b[j]
  for h,y in enumerate(b):
   if h!=i and h!=j:test(1,(i,j,h),x-2*y)
 P=sorted((b[i]+b[j],i,j) for i,j in combinations(range(k),2))
 def pair(x,y):
  a,i,j=x;c,h,l=y
  if len({i,j,h,l})==4:test(2,(h,l,i,j),c-a)
 def walk(g,u):
  if len(g)<7 or g[-1][0]-g[0][0]<11*u*d:
   for x,y in combinations(g,2):pair(x,y)
   return
  bound=11*u*d
  for i,x in enumerate(g):
   j=i+1
   while j<len(g) and g[j][0]-x[0]<bound:pair(x,g[j]);j+=1
  part=[[],[]]
  for x in g:part[(x[0]//u)%2].append(x)
  for sub in part:
   if len(sub)>1:walk(sub,u*2)
 u=1;groups=[P]
 while groups:
  for g in groups:walk(g,u)
  u*=3;groups=split(P,u)
 report={}
 for n,tab in enumerate(rows):
  group={}
  for cap in [1,5,7,11]:
   hits={t:x for t,x in tab.items() if x[0]<cap*d and x[0] not in (d,5*d,7*d)}
   a=[x[0] for x in hits.values()]
   edges=sum(len({w[i] for i in t})==1 for t in hits)
   group[cap]=[len(a),len(set(a)),min(a,default=None),max(a,default=None),len(a)-edges]
  print(name,n,[(i,x[:2],x[4]) for i,x in group.items()],flush=True)
  report[n+2]=dict(group=group,records=[[*t,*x] for t,x in sorted(tab.items())])
 (out/(name+'Hits.json')).write_text(json.dumps(report))
 if name=='combined306':
  assert report[4]['group'][1][:2]==[44,12] and report[4]['group'][1][4]==14
  assert d<rows[1][4,5,6][0]<5*d
for name in ['combined306','valley306','candidate']:examine(name)
