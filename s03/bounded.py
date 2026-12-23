from fractions import Fraction
from math import gcd
import json
from pathlib import Path
bounds=[]
for n in range(1,11):
 a=(3**n).bit_length()
 b=3**(n-1)+2**(a-n)*(3**(n-1)-2**(n-1))*2
 bounds.append(Fraction(b,2**a-3**n))
top=max(bounds)
print(bounds,top)
found={}
for q in (1,5,7):
 lim=int(q*top)
 graph={}
 for start in range(1,lim+1,2):
  if gcd(start,3*q)!=1:continue
  x=start;w=[]
  for _ in range(10):
   y=3*x+q;a=(y&-y).bit_length()-1
   x=y>>a;w.append(a)
   if x<=lim:
    graph[start]=(x,w);break
 cycles=set()
 for x in graph:
  seq={}
  while x in graph and x not in seq:
   seq[x]=graph[x][1];x=graph[x][0]
  if x in seq:
   w=sum(list(seq.values())[list(seq).index(x):],[])
   cycles.add(min(tuple(w[i:]+w[:i]) for i in range(len(w))))
 # Direct check on every integer up to a global bound, without first returns.
 limit=(lim+q)*3**10//2**10
 seen=set();direct=set()
 for start in range(1,limit+1,2):
  if gcd(start,3*q)!=1:continue
  x=start;seq={}
  while x<=limit and x not in seq and x not in seen:
   y=3*x+q;a=0
   while y%2==0:y//=2;a+=1
   seq[x]=a;x=y
  seen.update(seq)
  if x in seq:
   w=list(seq.values())[list(seq).index(x):]
   direct.add(min(tuple(w[i:]+w[:i]) for i in range(len(w))))
 def feasible(w):
  k=len(w);live=set(range(k))
  while live:
   new={i for i in live if any((i+n)%k in live and 2**sum((w*11)[i:i+n])>3**n for n in range(1,11))}
   if live==new:return True
   live=new
  return False
 final=sorted(filter(feasible,cycles))
 assert final==sorted(filter(feasible,direct))
 print("qualified",q,final)
 found[q]=dict(qualified=final,limit=lim,cycles=sorted(cycles),firstReturn=graph)
 print(q,lim,sorted(cycles))
Path('s03/bounded.json').write_text(json.dumps(found,indent=1))
