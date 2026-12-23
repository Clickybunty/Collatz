from pathlib import Path
import tempfile,hashlib,zipfile,subprocess,sys,json,re
assert __debug__
s=Path('s03')
sha=lambda b:hashlib.sha256(b).hexdigest()
def data(p):
 b=p.read_bytes()
 return b if p.suffix in ('.pdf','.zip','.png') else b.replace(b'\r\n',b'\n')
doc=[Path(x) for x in re.findall(r'^\d\d\. (\S+\.md)',Path('COLLATZ_S03_FORSCHUNGSAUFTRAG.md').read_text('utf8'),re.M)]
assert len(set(doc))==40
doc.append(Path('COLLATZ_S03_BLOCKKLASSIFIKATION.md'))
repro=Path('COLLATZ_S03_REPRODUZIERBARKEIT.md')
ms=[p for p in s.iterdir() if p.suffix in ['.tex','.pdf','.bib','.png'] or p.name=='paper.py']
lean=[p for p in s.iterdir() if p.suffix in ['.lean','.txt','.zip'] or p.name.endswith('Audit.json') or p.stem in ('build','kernel','check','theorems','dependencies')]
base=[Path('formal/lean')/x for x in json.loads((s/'build.json').read_bytes())['modules']+['lean-toolchain','lakefile.toml','lake-manifest.json']]
src=list(map(Path,['s01/Grain.lean','s02/Diff.lean','s02/More.lean','v01/base.py']))
inputs=list(map(Path,['beratung03/model.py','beratung03/model.json','s02/classes.csv','s02/combined306.json','s02/valley306.json']))
docs=doc+inputs+[p for p in s.iterdir() if p.is_file() and p.suffix not in ['.zip','.pdf','.png','.tex']]
def run(t,n,*args):
 p=subprocess.run([sys.executable,'-B','-X','utf8','s03/'+n+'.py',*args],cwd=t,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 print(n,p.returncode,flush=True)
 assert not p.returncode,p.stdout[-900:]
for key,files in [('LEAN_VERIFIKATION',lean+base+src+[repro,Path('COLLATZ_S03_LEAN_PRUEFUNG.md'),Path('COLLATZ_S03_NANODA_PRUEFUNG.md')]),('MANUSKRIPTE',ms+[repro,s/'dependencies.svg',s/'gitter.svg']),('DOKUMENTATION',docs)]:
 target=Path('COLLATZ_S03_'+key+'.zip')
 payload={p.as_posix():data(p) for p in sorted(set(files))}
 payload['INHALT.md']=('# S03 '+key+'\n\nSiehe COLLATZ_S03_REPRODUZIERBARKEIT.md für diesen Teil. SHA256SUMS ist das Manifest aller Nutzdateien und dieses Verzeichnisses.\n\n'+'\n'.join('- '+n for n in payload)+'\n').encode()
 payload['SHA256SUMS']=''.join(sha(b)+'  '+n+'\n' for n,b in payload.items()).encode()
 side=Path(str(target)+'.sha256')
 if len(sys.argv)==1:
  with zipfile.ZipFile(target,'w') as z:
   for n,b in payload.items():z.writestr(zipfile.ZipInfo(n),b,zipfile.ZIP_DEFLATED)
  side.write_bytes((sha(target.read_bytes())+'  '+target.name+'\n').encode())
 assert sha(target.read_bytes())==side.read_text().split()[0]
 with tempfile.TemporaryDirectory() as tmp,zipfile.ZipFile(target) as z:
  t=Path(tmp)
  assert z.testzip() is None and sorted(z.namelist())==sorted(payload)
  z.extractall(t)
  for n,b in payload.items():assert (t/n).read_bytes()==b,n
  print(key,len(payload),sha(target.read_bytes()),flush=True)
  if len(sys.argv)==1:continue
  if key=='LEAN_VERIFIKATION':run(t,'kernel',str(Path(sys.argv[1]).resolve()))
  if key=='MANUSKRIPTE':
   import pymupdf
   run(t,'paper')
   for lang in ['DE','EN']:
    with pymupdf.open(t/s/(lang+'.pdf')) as a,pymupdf.open(s/(lang+'.pdf')) as b:
     assert len(a)==len(b)==2 and [p.get_text() for p in a]==[p.get_text() for p in b]
  if key=='DOKUMENTATION':
   for n in ['hunt','models','independent','small','structure','mutate','bounded','cuts','audit']:run(t,n)
   for n,b in payload.items():assert data(t/n)==b,n
