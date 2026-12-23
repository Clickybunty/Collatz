from search import *
from pathlib import Path
from math import comb
assert __debug__
masks=json.loads(Path('s02/matrix.json').read_text())['masks']
minimal=[]
for n in range(1,14):
 for s in combinations(range(13),n):
  if any(t<=set(s) for t in minimal):continue
  if all(any(m[i]=='1' for i in s) for m in masks):minimal.append(set(s))
sets=[''.join(chr(i+65) for i in sorted(t)) for t in minimal]
assert sets==['K','M','AIJL']
w=list(map(int,'22111113341121111'))
d,b=states(w)
assert b==[1760545693,1321678661,992528387,1491331363,2239535827,3361842523,5045302567,7570492633,2839569433,1065473233,200093579,302679151,456557509,343687523,518070067,779643883,1172004607]
p=min((C(b[i]-b[j]),i,j) for i,j in combinations(range(17),2))
assert p==(5983081,10,13) and gcd(d,b[0])==1
assert b[11]+b[14]-2*b[9]==-1310197248==-512*27*94777
for a in range(1,11):
 for y in range(1,11):
  if a==y:continue
  X,Y=2**a,2**y
  H,J=X-3,Y-3
  c=gcd(H,J)
  for r in range(1,21):
   for s in range(1,21):
    F=(X**r-3**r)//H;G=(Y**s-3**s)//J
    d=X**r*Y**s-3**(r+s);B=3**s*F+X**r*G
    assert gcd(c*d,d+X**r*(H-J)*G,d+3**s*(J-H)*F)==c*gcd(B,d)
r=json.loads(Path('s02/combined306.json').read_text())
d,b=r['d'],r['b']
z=b[2]+b[4]-b[16]-b[19]
assert r['p']==r['t'][0] and 1508*d<1000*r['p']<1509*d and 0<500*C(z)<d
assert min(b)>1219*d and max(b)>8*10**19*d
orders=[]
for j in range(1,306):
 b=[y-x for x,y in zip(b,b[1:]+b[:1])]
 orders.append(min(C(x) for x in b if x))
assert min(orders)>d
Path('s02/extra.json').write_text(json.dumps(dict(minimal=sets,quad=z,core=C(z),orders=orders,example=p,blocks=36000),indent=1))
