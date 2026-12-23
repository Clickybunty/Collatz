"""Run from repository root. build creates the archive, replay rechecks results."""
import hashlib,sys,zipfile,tempfile,subprocess,re
from pathlib import Path
assert __debug__
P=Path
docs=['FORSCHUNGSBERATUNG_S03.md','UEBERGABE_AN_CHATGPT_BERATUNG_S03.md']+[
 'COLLATZ_S03_'+name+'.md' for name in
 'STRATEGIEVORSCHLAG MATHEMATISCHE_ANLAGE ERHALTUNGSIDENTITAET_VORPRUEFUNG SYNCHRONISATION_VORPRUEFUNG PAARSUMMEN_VORPRUEFUNG GEGENMODELL_306_VORPRUEFUNG ORDNUNG_UND_UNORDNUNG EIGENE_FORSCHUNGSIDEEN LEMMAPLAN LITERATUR_VORPRUEFUNG'.split()]
programs=['model','windows','check','bounds']
files=docs+['beratung03/'+s for s in 'model.py windows.py check.py bounds.py package.py model.json windows.json checks.json bounds.json'.split()]+['s02/combined306.json','s02/valley306.json']
assert len(set(files))==23
def sha(x):return hashlib.sha256(x).hexdigest()
def data(p):return P(p).read_bytes().replace(b'\r\n',b'\n')
def sums(items):return ''.join(sha(b)+'  '+p+'\n' for p,b in items.items()).encode()
items={p:data(p) for p in sorted(files)}
for p in docs:
 for link in re.findall(r'\]\(([^)]+)\)',items[p].decode()):
  assert link.startswith('https://') or link in files,link
items['SHA256SUMS']=sums(items)
name='COLLATZ_S03_BERATUNG.zip'
check=name+'.sha256'
if 'build' in sys.argv:
 with zipfile.ZipFile(name,'w') as z:
  for p,b in items.items():z.writestr(zipfile.ZipInfo(p),b,zipfile.ZIP_DEFLATED)
 P(check).write_bytes(sums({name:P(name).read_bytes()}))
assert data(check)==sums({name:P(name).read_bytes()})
with zipfile.ZipFile(name) as z:
 assert z.namelist()==list(items) and z.testzip() is None
 assert all(z.read(p)==b for p,b in items.items())
 if 'replay' in sys.argv:
  with tempfile.TemporaryDirectory() as t:
   z.extractall(t)
   for s in programs:
    subprocess.run([sys.executable,'-B','beratung03/'+s+'.py'],cwd=t,check=True)
   for p,b in items.items():assert data(P(t)/p)==b,p
if 'git' in sys.argv:
 for p in files+[name,check]:
  b=subprocess.check_output(['git','show','HEAD:'+p])
  assert (b==P(p).read_bytes() if p==name else b.replace(b'\r\n',b'\n')==data(p)),p
print(len(items),data(check).decode())
