from itertools import combinations
from math import gcd
from random import Random
import json
def C(x):
 x=abs(x)
 if not x:return 0
 x//=x&-x
 while x%3==0:x//=3
 return x
def states(w):
 d=2**sum(w)-3**len(w)
 b=a=0
 for i in w:b=3*b+2**a;a+=i
 v=[]
 for i in w:v.append(b);b=(3*b+d)>>i
 assert b==v[0]
 return d,v
def test(w):
 d,v=states(w)
 if d<=0 or min(v)<=d or len(set(v))!=len(w):return
 k=len(w)
 for l in range(1,k):
  for i in range(k):
   j=(i+l)%k
   if i>=j:continue
   a=v[i]+v[j]
   for h,b in enumerate(v):
    if i!=h!=j and 0<C(a-2*b)<d:return
 m=min((C(v[i]+v[j]-2*v[h]),i,j,h) for i,j in combinations(range(k),2) for h in range(k) if i!=h!=j and v[i]+v[j]!=2*v[h])
 return dict(w=w,d=d,b=v,t=m,g=gcd(d,v[0]),p=min(C(x-y) for x,y in combinations(v,2)))
if __name__=='__main__':
 R=Random(52)
 for k in [29,41,306,53,70,82,94,135,156,179,200,253]:
  a=(3**k).bit_length()
  for it in range(3000 if k<100 else 500):
   w=[1]*k
   l=R.randrange(k//2,k)
   for _ in range(a-k):w[R.randrange(l)]+=1
   r=test(w)
   if r:
    print(k,it,r['t'],flush=True)
    open('s02/case%d.json'%k,'w').write(json.dumps(r))
    break
  else:print(k,'miss',flush=True)
