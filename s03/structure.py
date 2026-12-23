import sys
sys.path.insert(0,'beratung03')
from model import *
from math import comb,lcm
out=Path('s03')
def order(a,p):
 return next(i for i in range(1,p) if pow(a,i,p)==1)
primes=[5,7,11,13,17,19,23,29,31,37,41,43]
orders={}
for p in primes:
 u,v=order(2,p),order(3,p)
 orders[p]=[u,v,[[a,k] for a in range(u) for k in range(v) if pow(2,a,p)==pow(3,k,p)]]
def signature(w,P):
 z=0;a=1
 for x in w:z=(3*z+a)%P;a=a*pow(2,x,P)%P
 return z
def params(k,a):
 d=2**a-3**k;assert d>0 and math.gcd(k,a)==1
 w=[(i+1)*a//k-i*a//k for i in range(k)]
 x=s=0
 for i in w:x=3*x+(1<<s);s+=i
 assert x>d and math.gcd(x,d)==1
 j=k-pow(a,-1,k)
 # exact pair difference at inverse rotation
 y=x
 for u in w[:k-j]:y=(3*y+d)>>u
 assert y-x==3**(k-1-j)*2**(j*a//k)
 return dict(k=k,a=a,bits=d.bit_length(),pairs=comb(k,2),triples=3*comb(k,3),quads=3*comb(k,4),j=j,residues={p:[d%p,x%p] for p in primes})
data=[params(*t) for t in [(17,27),(41,65),(306,485),(971,1539),(47468,75235)]]
families=[]
for word in ['12122','12212','1212122212','1222222112112']:
 w=list(map(int,word));b,d=states(w);assert 24*d<b[0]<29*d and w[:2]==[1,2] and w[-1]==2
 families.append([word,b[0],d])
rows=json.loads(Path('beratung03/model.json').read_text())['witnesses']
mat=[[int(i in r['indices'][2:])-int(i in r['indices'][:2]) for i in range(306)] for r in rows]
rank=0
while True:
 pivot=next(((j,i) for j,a in enumerate(mat) for i,x in enumerate(a) if abs(x)==1),None)
 if pivot is None:break
 j,i=pivot;v=mat.pop(j);rank+=1
 for h,row in enumerate(mat):
  if row[i]:mat[h]=[x-row[i]*v[i]*y for x,y in zip(row,v)]
residual=[[x for x in row if x] for row in mat]
v=next(row for row in mat if any(row))
assert rank==31 and math.gcd(*v)==1 and all(not any(row) or row==v or row==[-x for x in v] for row in mat)
print(rank,residual)
sieve={}
for name in ['combined306','valley306','candidate']:
 r=json.loads((out if name=='candidate' else Path('s02')).joinpath(name+'.json').read_text())
 assert all(signature(r['w'],p*p)==r['b'][0]%(p*p) for p in primes)
 results={}
 for n,tab in json.loads((out/(name+'Hits.json')).read_text()).items():
  records=[]
  for row in tab['records']:
   idx=row[:int(n)];h,e,v,sign=row[int(n):]
   m=1
   for p in primes:m*=p**max(0,val(h,p)-val(r['d'],p))
   if 5*r['d']<=h and h<m*r['d']:records.append([idx,m,h])
  results[n]=dict(add=len(records),example=records[:1])
 sieve[name]=results
print(families,[(x,[z['add'] for z in y.values()]) for x,y in sieve.items()])
(out/'structure.json').write_text(json.dumps(dict(orders=orders,parameters=data,families=families,unitPivots=rank,residual=residual,sieve=sieve),indent=1))
