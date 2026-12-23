import sys,re
sys.path.insert(0,'beratung03')
from model import *
out=Path('s03')
root=json.loads((out/'kernel.json').read_text())
theorems={}
for mod in root['modules']:
 src=(out/(mod+'.lean')).read_text('utf8')
 log=(out/(mod+'.txt')).read_text('utf8')
 audit=json.loads((out/(mod+'Audit.json')).read_text())
 assert audit['positive'][0]==0 and audit['negative'][0]!=0
 for n in audit['roots']:
  short=n.split('.')[-1]
  decl=src.split('theorem '+short+' ',1)[1]
  sig=decl.split(':= by' if short=='modelSudoku' else ':=',1)[0].strip()
  line=next(l for l in log.splitlines() if "'"+n+"'" in l)
  assert all(x in ['propext','Classical.choice','Quot.sound'] for x in line.split('[')[1].split(']')[0].split(', '))
  theorems[n]=dict(module=mod,signature=sig,axioms=line,imports=re.findall('^import (.*)',src,re.M),lean=True,nanoda=True)
assert set(theorems)==set(root['roots'])
(out/'theorems.json').write_text(json.dumps(theorems,indent=1,ensure_ascii=False),encoding='utf8')
r=json.loads(Path('s02/combined306.json').read_text());d=r['d']
enc=int(re.search(r'def big := decode (0x[0-9a-fA-F]+)',(out/'Cases.lean').read_text('utf8'))[1],16)
assert [1+enc//16**i%16 for i in range(306)]==r['w']
table={}
for name in ['combined306','valley306','candidate']:
 b=json.loads((Path('s02') if name!='candidate' else out).joinpath(name+'.json').read_text())['b']
 tab=json.loads((out/(name+'Hits.json')).read_text())
 for n in [2,3,4]:
  rows=tab[str(n)]['records']
  for row in rows:
   h,e,p,s=row[n:]
   x=[b[i] for i in row[:n]]
   z=x[0]-x[1] if n==2 else x[0]+x[1]-x[2]-x[-1]
   assert len(set(row[:n]))==n and z==s*h*2**e*3**p and math.gcd(h,6)==1
  if name=='combined306' and n==4:
   assert {tuple(row[:4]) for row in rows if row[4]<d}=={tuple(x['indices'][2:]+x['indices'][:2]) for x in json.load(open('beratung03/model.json'))['witnesses']}
  table[name+str(n)]=[tab[str(n)]['group'][str(k)][:2] for k in [1,5,7,11]]
b,d=states([1,1,1,1,4])
tiny=[]
for i,j,h,l in combinations(range(5),4):
 for x,y,z in [(j,h,l),(h,j,l),(l,j,h)]:
  a=core(b[i]+b[x]-b[y]-b[z]);tiny.append([i,x,y,z,a,[0<a<t*d and a%d!=0 for t in (1,5,7,11)]])
assert len(tiny)==15
print([sum(x[-1][i] for x in tiny) for i in range(4)])
(out/'tiny.json').write_text(json.dumps(tiny))
print(table)
