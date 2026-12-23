from search import *
R=Random(72)
for k in (306,41,29,53,94,135,176,217,258):
 a=(3**k).bit_length()
 for i in range(6000):
  w=[1+int(R.random()<0.21) for _ in range(k)]
  for j in range(1,max(3,k//26)):w[-j]=R.randrange(2,7)
  if sum(w)>a:continue
  for _ in range(a-sum(w)):w[R.randrange(k//4,k-k//20)]+=1
  d,b=states(w)
  v=sorted(b)
  if v[0]<=d or len(set(v))!=k:continue
  if any(0<C(x+y-2*z)<d for n,y in enumerate(v[:40]) for x in v[:n] for z in v[:40] if z!=x and z!=y):continue
  r=test(w)
  if r:
   print(k,i,r['t'],flush=True)
   open('s02/valley%d.json'%k,'w').write(json.dumps(r))
   break
 else:print(k,'miss',flush=True)
