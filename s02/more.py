from search import *
R=Random(72)
for k in (306,41,82,123,164,205,246,287):
 a=(3**k).bit_length()
 for i in range(22000):
  w=[1+int(R.random()<0.21) for _ in range(k)]
  for j in range(1,max(3,k//12)):w[-j]=R.randrange(2,6)
  if sum(w)>a:continue
  for _ in range(a-sum(w)):w[R.randrange(k//4,k-k//20)]+=1
  d,b=states(w)
  v=sorted(b)
  if v[0]<=d or len(set(v))!=k:continue
  if any(0<C(x+y-2*z)<d for n,y in enumerate(v[:40]) for x in v[:n] for z in v[:40] if z!=x and z!=y):continue
  if k==306 and min(C(x-y) for x,y in combinations(v,2))<d:continue
  r=test(w)
  if r:
   print(k,i,r['t'],flush=True)
   open('s02/combined%d.json'%k,'w').write(json.dumps(r))
   break
 else:print(k,'miss',flush=True)
