import sys,csv,math
from itertools import permutations
sys.path.insert(0,'beratung03')
from model import *
def hit(z,d):return 0<core(z)<5*d and core(z)!=d
def quad(b,d):
 return any(hit(b[i]+b[x]-b[y]-b[z],d) for i,j,h,l in combinations(range(len(b)),4) for x,y,z in [(j,h,l),(h,j,l),(l,j,h)])
def check():
 counts={}
 for k in range(4,11):
  for a in range((3**k).bit_length(),2*k):
   c=[0]*6
   for t in combinations(range(1,a),k-1):
    w=[y-x for x,y in zip((0,*t),(*t,a))]
    if any(w>=w[i:]+w[:i] for i in range(1,k)):continue
    b,d=states(w)
    if min(b)<=d:continue
    p=any(hit(x-y,d) for x,y in combinations(b,2))
    t=any(hit(x+y-2*z,d) for x,y in combinations(b,2) for z in b if x!=z!=y)
    q=quad(b,d)
    c=[x+y for x,y in zip(c,[1,not p,not t,not q,not(p or q),not(p or t or q)])]
    if not q:print('miss',w,b,d,flush=True)
   counts[str((k,a))]=c
 return counts
def matrix():
 masks=Counter();seen=set()
 with open('s03/matrix.csv','w',newline='') as h:
  f=csv.writer(h);f.writerow(['word','P1P5T1T5Q1Q5','i','j','P'])
  for r in csv.DictReader(open('s02/classes.csv')):
   w=r['word'];assert w not in seen and min(w[i:]+w[:i] for i in range(17))==w
   seen.add(w)
   v=[int(x,16) for x in w];assert len(v)==17 and min(v)>0 and sum(v)==27
   d=5077565;z=s=0
   for i in v:z=z*3+(1<<s);s+=i
   b=[]
   for i in v:b.append(z);z=(3*z+d)>>i
   i,j,u,v,h1=[int(r[m]) for m in 'ijuvh']
   assert len({u,v,h1})==3 and 0<core(b[u]+b[v]-2*b[h1])<d
   a,c,e,g=map(int,r['quad'].split('-'))
   assert len({a,c,e,g})==4 and 0<core(b[a]+b[c]-b[e]-b[g])<d
   x=core(b[i]-b[j]);assert x==int(r['p']) and 0<x<5*d and x!=d
   if x>d:assert min(core(l-r) for l,r in combinations(b,2))==x
   m='111111' if x<d else '011111'
   masks[m]+=1;f.writerow([w,m,i,j,x])
 assert len(seen)*17==math.comb(26,16)
 return masks
if __name__=='__main__':
 result=dict(masks=matrix(),small=check())
 print(result)
 Path('s03/small.json').write_text(json.dumps(result,indent=1))
