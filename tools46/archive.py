"""Package tracked research from a content commit. Execute in repository root."""
from pathlib import Path
import subprocess as sp,io,zipfile,hashlib,json,re,sys
assert __debug__
def git(*a):return sp.check_output(['git',*a])
rev=git('rev-parse',sys.argv[1] if len(sys.argv)>1 else 'HEAD').decode().strip()
paths=['COLLATZ_RUNDE46_*.md','FORSCHUNGSBERATUNG_RUNDE_46.md','UEBERGABE_AN_CHATGPT_RUNDE_46.md',
'COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_46.md','README.md','FORSCHUNGSSTATUS.md','COLLATZ_BEDINGUNGSKATALOG.md',
'tools46','research/round46','formal/lean/CollatzFormal','formal/lean/CollatzFormal.lean',
'formal/lean/lean-toolchain','formal/lean/lakefile.toml','formal/lean/lake-manifest.json',
'audit_44/Inventory44.lean','audit_44/inspect44.py','audit_44/clean44.py',
'audit_44/data/historical.json','audit_44/data/graph.json','COLLATZ_RUNDE41_KOEFFIZIENTENSCHNITT.md',
'research/round41/results.json','research/round41/replay.json','research41.py','verify41.py',
'COLLATZ_RUNDE42_KOMPENSATION.md','COLLATZ_RUNDE45_BEWEISREKONSTRUKTION.md']
bundle=zipfile.ZipFile(io.BytesIO(git('archive','--format=zip',rev,'--',*paths)))
files={s:bundle.read(s) for s in bundle.namelist() if not s.endswith('/')}
required=re.findall(r'^- \x60(\S+\.md)\x60',files['COLLATZ_RUNDE46_FORSCHUNGSAUFTRAG.md'].decode().split('## 20.')[1],re.M)
assert len(required)==22 and all(s in files for s in required)
assert all('formal/lean/'+s in files for s in json.loads(files['research/round46/build.json'])['modules'])
for s in git('diff','--name-only','f0257b8',rev).decode().splitlines():
    assert s in files or s.startswith('COLLATZ_RUNDE46_DOKUMENTATION.zip'),s
sha=lambda v:hashlib.sha256(v).hexdigest()
files['MANIFEST46.json']=json.dumps(dict(commit=rev,sha256={s:sha(v) for s,v in files.items()}),indent=2).encode()
z=Path('COLLATZ_RUNDE46_DOKUMENTATION.zip')
with zipfile.ZipFile(z,'w') as stream:
    for s,v in sorted(files.items()):stream.writestr(zipfile.ZipInfo(s),v,compress_type=zipfile.ZIP_DEFLATED)
with zipfile.ZipFile(z) as stream:
    assert stream.testzip() is None and all(stream.read(s)==v for s,v in files.items())
z.with_suffix('.zip.sha256').write_bytes((sha(z.read_bytes())+'  '+z.name+'\n').encode())
print(rev,len(files),sha(z.read_bytes()))
