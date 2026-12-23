from pathlib import Path
import hashlib,sys,zipfile,json,subprocess
assert __debug__
P=Path
base=P('s02')
def sha(b):return hashlib.sha256(b).hexdigest()
def data(p):
 b=p.read_bytes()
 return b if p.suffix in ('.pdf','.png','.zip') else b.replace(b'\r\n',b'\n')
def manifest(files):
 return ''.join(sha(data(p))+'  '+p.as_posix()+'\n' for p in sorted(files)).encode()
docs=set(P('.').glob('COLLATZ_S02_*.md'))|{P('UEBERGABE_AN_CHATGPT_S02.md')}
assert len(docs)==33
files={p for p in base.iterdir() if p.is_file() and p.suffix!='.tmp'}
assert len(list(base.glob('*.lean')))==5
for n in ['Grain','Diff','Example','Batch','More','Prefix']:
 a=json.loads((base/(n+'Audit.json')).read_text())
 assert a['positive'][0]==0 and a['negative'][0]!=0 and 'propext' in a['negative'][1]
 log=(base/(n+'.txt')).read_text()
 assert all("'"+root+"'" in log for root in a['roots']) and 'sorryAx' not in log
paper={p for p in files if p.suffix in ('.pdf','.tex','.png') or p.name in ['paper.py','combined306.json','extra.json']}
assert len(paper)==8
lean={p for p in files if p.suffix in ('.lean','.txt','.json','.py','.cs','.csv','.dot')}|{P('s01/Grain.lean'),P('v01/base.py'),P('COLLATZ_S02_LEAN_PRUEFUNG.md')}
archives=[]
for tag,group in [('DOKUMENTATION',docs|files),('LEAN_VERIFIKATION',lean),('MANUSKRIPTE',paper)]:
 path=P('COLLATZ_S02_'+tag+'.zip');archives.append(path)
 entries={p.as_posix():data(p) for p in sorted(group)}
 entries['SHA256SUMS']=manifest(group)
 if 'build' in sys.argv:
  with zipfile.ZipFile(path,'w') as z:
   for n,b in entries.items():z.writestr(zipfile.ZipInfo(n),b,zipfile.ZIP_DEFLATED)
 with zipfile.ZipFile(path) as z:
  assert z.testzip() is None and z.namelist()==list(entries)
  assert all(z.read(n)==b for n,b in entries.items())
 print(path,len(entries),sha(path.read_bytes()))
m=P('COLLATZ_S02_SHA256SUMS.txt')
result=manifest(docs|files|set(archives))
if 'build' in sys.argv:m.write_bytes(result)
assert data(m)==result
if 'git' in sys.argv:
 for p in docs|files|set(archives)|{m}:
  b=subprocess.check_output(['git','show','HEAD:'+p.as_posix()])
  assert (b if p.suffix in ('.pdf','.png','.zip') else b.replace(b'\r\n',b'\n'))==data(p),p
