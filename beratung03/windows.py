from model import *
def profile(b,d):
 v=sorted(range(len(b)),key=b.__getitem__)[:32]
 hits=[]
 for i,j,h,l in combinations(v,4):
  for x,y,z in [(j,h,l),(h,j,l),(l,j,h)]:
   a=core(b[i]+b[x]-b[y]-b[z])
   if 0<a<d:hits.append((a,i,x,y,z))
 return dict(count=len(hits),best=min(hits,default=None))
r=json.loads((out.parent/'s02/combined306.json').read_text())
b=r['b'];w=r['w'];d=r['d']
rows=json.loads((out/'model.json').read_text())['witnesses']
def prefix(t):
 s=[0]*4
 for j in range(len(w)):
  yield s
  s=[x+w[(i+j)%len(w)] for i,x in zip(t,s)]
def proof(t):
 ends=[]
 for j,s in enumerate(prefix(t)):
  if sorted(s[:2])!=sorted(s[2:]):return j,s,ends
  if len(set(s))==1:ends.append((j,s[0]))
t=[16,19,2,4]
assert proof(t)==(26,[29,28,29,29],[(0,0),(1,1),(11,12),(12,13),(14,16),(15,17)])
profiles=[]
for row in rows:
 indices=row['indices']
 j,s,ends=proof(indices)
 v=min(s)
 profiles.append([indices,j,s,ends,v,row['v2']])
 for m,h in ends:
  i,a,c,e=[(x+m)%306 for x in indices]
  assert ((b[c]+b[e]-b[i]-b[a])<<h)==3**m*row['delta']
probes={}
for i in [3,14,17,29,1,2,4,13,16,18,28,30,31,32,33,34,35,36,37,38,39,40,41]:
 v=w.copy()
 if v[i]==v[i+1]:continue
 v[i],v[i+1]=v[i+1],v[i]
 bb,dd=states(v)
 probes[i]=profile(bb,dd)
print([(i,p['count']) for i,p in probes.items()])
print(Counter(x[-1]-x[-2] for x in profiles))
control={}
for k in range(4,11):
 for cuts in combinations(range(1,(3**k).bit_length()),k-1):
  a=(0,*cuts,(3**k).bit_length())
  v=[y-x for x,y in zip(a,a[1:])]
  bb,dd=states(v)
  if min(bb)<=dd or len(set(bb))<k:continue
  if bb[0]!=min(bb):continue
  pairs=[bb[i]+bb[j] for i,j in combinations(range(k),2)]
  if len(set(pairs))!=len(pairs):control.setdefault('collision',[v,bb,dd])
  if not profile(bb,dd)['count']:control.setdefault('miss',[v,bb,dd])
  control[k]=control.get(k,0)+1
print(control)
(out/'windows.json').write_text(json.dumps(dict(profiles=profiles,probes=probes,small=control),indent=1))
