from itertools import product,combinations
from fractions import Fraction
from pathlib import Path
import csv
def block(w):
 s=b=0
 for a in map(int,w):b=3*b+2**s;s+=a
 d=2**s-3**len(w)
 return (w,s,b,Fraction(b,d))
def empty(a,b):
 _,t,c,l=a
 _,s,e,h=b
 l,h=sorted((l,h))
 u=2**(s+1);v=3**len(a[0])
 r=(2**s-e)*pow(3**len(b[0]),-1,u)%u
 j=c*pow(2**t,-1,v)%v
 x=r+u*((j-r)*pow(u,-1,v)%v)
 assert (3**len(b[0])*x+e)%u==2**s and (2**t*x-c)%v==0
 low=-((x-l)//(u*v));high=(h-x)//(u*v)
 return int(low>high)
words=[block(''.join(w)) for n in range(1,11) for w in product('12',repeat=n) if 2**(n+w.count('2'))>3**n]
count=[0]*4
with Path('s03/cuts.csv').open('w',newline='') as f:
 out=csv.writer(f);out.writerow(['a','b','ab','ba'])
 for a,b in combinations(words,2):
  x=empty(a,b);y=empty(b,a)
  count[2*x+y]+=1;out.writerow([a[0],b[0],x,y])
print(len(words),count,sum(count))
