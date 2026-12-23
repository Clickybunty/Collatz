from model import *
r=json.loads((out.parent/'s02/combined306.json').read_text())
w,b,d=r['w'],r['b'],r['d']
rows=json.loads((out/'model.json').read_text())['witnesses']
def bounds(t):
 signs=[-1,-1,1,1]
 s=[0]*4
 for j in range(len(w)):
  if sorted(s[:2])!=sorted(s[2:]):break
  s=[x+w[(i+j)%len(w)] for i,x in zip(t,s)]
 e=min(s)
 odd=s.count(e)%2
 f=[0]*4;acc=0;p=0
 for u in range(1,len(w)+1):
  f=[x+w[(i-u)%len(w)] for i,x in zip(t,f)]
  coeff=sum(a*2**(485-x) for a,x in zip(signs,f))
  if not coeff and p==u-1:p+=1
  acc+=3**(u-1)*coeff
  if acc%3**u:break
 assert u<=len(w) and acc%3**u
 return e,odd,p,u-1
data=[]
for row in rows:
 t=row['indices'];z=row['delta']
 e,odd,p,v=bounds(t)
 assert e<=row['v2'] and (not odd or e==row['v2']) and p<=v==row['v3']
 h=max(b[i] for i in t)-min(b[i] for i in t)
 data.append([t,e,odd,p,v,2*h<2**e*3**p*d,2*h<2**e*3**v*d])
print('odd, prefix+suffix, prefix+carry',sum(x[2] for x in data),sum(x[2]*x[5] for x in data),sum(x[2]*x[6] for x in data))
print(data[:1])
(out/'bounds.json').write_text(json.dumps(data,indent=1))
