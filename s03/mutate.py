import sys
sys.path.insert(0,'beratung03')
from model import *
out=Path('s03')
w=json.loads((out/'candidate.json').read_text())['w']
d=2**485-3**306
def trial(v):
 z=s=0
 for a in v:z=z*3+(1<<s);s+=a
 b=[]
 for a in v:b.append(z);z=(3*z+d)>>a
 idx=sorted(range(len(b)),key=b.__getitem__)
 assert min(b)>d
 for n,l in enumerate(idx[:55]):
  for i,j,h in combinations(idx[:n],3):
   for r,x,y in [(j,h,l),(h,j,l),(l,j,h)]:
    z=core(b[i]+b[r]-b[x]-b[y])
    if 0<z<5*d and z!=d:return [i,r,x,y,z]
 return []
cases={}
for i in range(len(w)):
 j=(i+1)%len(w)
 if w[i]!=w[j]:
  v=w.copy();v[i],v[j]=v[j],v[i]
  cases[i]=trial(v)
print(len(cases),[i for i,p in cases.items() if not p])
(out/'mutations.json').write_text(json.dumps(cases,indent=1))
