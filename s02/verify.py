from search import *
from pathlib import Path
from collections import Counter
import csv,math
from itertools import product,accumulate
assert __debug__
def direct(w):
 return sum(3**(len(w)-1-i)<<s for i,s in enumerate(accumulate(w,initial=0)) if i<len(w))
def rotations(w):return [w[i:]+w[:i] for i in range(len(w))]
def strip(x):
 x=abs(x)
 if not x:return 0
 for a in (2,3):
  while x%a==0:x//=a
 return x
for path in Path('s02').glob('*[0-9].json'):
 r=json.loads(path.read_text())
 w=r['w'];k=len(w);d=2**sum(w)-3**k
 b=[direct(v) for v in rotations(w)]
 assert math.gcd(d,b[0])==r['g'] and r['t'][0]>=d
 assert b==r['b'] and min(b)>d>0 and len(set(b))==k and d==r['d']
 assert min(strip(x-y) for x,y in combinations(b,2))==r['p']
 assert list(min((strip(x+y-2*z),i,j,h) for (i,x),(j,y) in combinations(enumerate(b),2) for h,z in enumerate(b) if i!=h!=j and x+y!=2*z))==r['t']
 print(path,r['p']/d,r['t'][0]/d,flush=True)
r=json.load(open('s02/combined306.json'))
b=r['b'];d=r['d']
assert 0<strip(b[2]+b[4]-b[16]-b[19])<d
for _ in range(305):
 b=[y-x for x,y in zip(b,b[1:]+b[:1])]
 assert all(strip(x)>=d or x==0 for x in b)
for k in [17,306]:
 assert min((3**j).bit_length()+(3**(k-j)).bit_length() for j in range(1,k))>(3**k).bit_length()
rows=Counter();seen=set();small=[];positions=Counter()
for row in csv.DictReader(open('s02/classes.csv')):
 w=row['word'];m=row['mask']
 assert len(w)==17 and w==min(rotations(w)) and w not in seen
 seen.add(w);a=[int(x,16) for x in w];assert min(a)>0 and sum(a)==27
 d,b=states(a);assert d==5077565 and b[0]==direct(a)
 ii,jj,hh,ll=map(int,row['quad'].split('-'))
 assert len({ii,jj,hh,ll})==4 and 0<strip(b[ii]+b[jj]-b[hh]-b[ll])<d
 p,i,j,t,u,v,h=map(int,[row[x] for x in 'pijtuvh'])
 assert i<j and u<v and u!=h!=v and C(b[i]-b[j])==p and C(b[u]+b[v]-2*b[h])==t<d
 assert (p<d)==(m[8]=='1') and (int(row['raw'])<2*d)==(m[9]=='1')
 if p>=d:
  assert min(strip(x-y) for x,y in combinations(b,2))==p
  vals=[abs(x+y-2*z) for x,y in combinations(b,2) for z in b if x!=z!=y and x+y!=2*z]
  assert min(vals)==int(row['raw']) and min(map(strip,vals))==t
  small.append(row);positions[h]+=1
 rows[m]+=1
assert len(seen)*17==math.comb(26,16)
for name,data in [('428',small),('13',[x for x in small if x['mask'][9]=='0'])]:
 with open('s02/'+name+'.csv','w',newline='') as f:
  o=csv.DictWriter(f,row.keys());o.writeheader();o.writerows(data)
def count(indices):return sum(n for m,n in rows.items() if any(m[i]=='1' for i in indices))
matrix={chr(65+i):[count([i]),count(range(i+1))-count(range(i)),len(seen)-count(set(range(13))-{i}),[count([i])+count([j])-count([i,j]) for j in range(13)]] for i in range(13)}
stats=dict(matrix=matrix,masks=rows,h=positions,span=[min(int(x['t']) for x in small),max(int(x['t']) for x in small)])
Path('s02/matrix.json').write_text(json.dumps(stats,indent=1))
print([(i,x[:3]) for i,x in matrix.items()],positions,stats['span'],flush=True)
counts=Counter()
for k in range(2,17):
 for w in product((1,2),repeat=k):
  if 2**sum(w)<=3**k or w>=min(rotations(w)[1:]):continue
  d,b=states(w)
  if b[0]<=d:continue
  s=[list(accumulate(v)) for v in rotations(w)]
  best=3
  for i,j in combinations(range(k),2):
   ds=[abs(x-y) for x,y in zip(s[i],s[j]) if x!=y]
   if max(ds)==1 and (len(ds)==1 or C(b[i]-b[j])<d):best=min(best,len(ds))
  counts[best]+=1
print(counts)
for r,s in product(range(1,101),repeat=2):
 w=[1]*r+[2]*s;d=2**sum(w)-3**len(w);b=direct(w)
 assert direct(w[-1:]+w[:-1])-b==2*3**(s-1)*(3**r-2**r) and gcd(b,d)==gcd(d,3**r-2**r)
pairs=[(k,a) for k in range(2,101) for a in range(k+1,2*k) if gcd(k,a)==1]
print(len(pairs))
for k,a in pairs+[(306,485),(47468,75235)]:
 h=pow(a,-1,k);j=k-h
 w=[(i+1)*a//k-i*a//k for i in range(k)]
 def fast(w):
  b=s=0
  for x in w:b=3*b+(1<<s);s+=x
  return b
 assert fast(w[h:]+w[:h])-fast(w)==3**(k-1-j)<< (j*a//k)
 assert gcd(fast(w),2**a-3**k)==1
