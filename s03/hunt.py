import sys,random
sys.path.insert(0,'beratung03')
from model import *
R=random.Random(310)
k=306;a=485;d=2**a-3**k
def scan():
 for n in range(15000):
  w=[1+int(R.random()<0.17) for _ in range(k)]
  for i in range(1,21):w[-i]=R.randrange(3,8)
  if sum(w)>a:continue
  for _ in range(a-sum(w)):w[R.randrange(80,270)]+=1
  x=y=0
  for i in w:x=3*x+2**y;y+=i
  b=[]
  for i in w:b.append(x);x=(3*x+d)>>i
  v=sorted(b)
  if v[0]<=d:continue
  if any(0<core(x-y)<5*d for x,y in combinations(v[:40],2)):continue
  if any(0<core(x+y-2*z)<5*d for x,y in combinations(v[:26],2) for z in v[:26] if x!=z!=y):continue
  if any(0<core(x-y)<5*d for x,y in combinations(v,2)):continue
  if any(0<core(x+y-2*z)<5*d for x,y in combinations(v,2) for z in v if x!=z!=y):continue
  assert states(w)==(b,d)
  print('found',n,flush=True)
  Path('s03/candidate.json').write_text(json.dumps(dict(w=w,b=b,d=d,n=n)))
  return
 print('miss')
scan()
