"""Package committed blobs exactly, with deterministic metadata and manifest."""
import hashlib,io,zipfile,subprocess as sp,sys,json,re
from pathlib import Path
assert __debug__
def git(*a):return sp.check_output(['git',*a])
rev=git('rev-parse',sys.argv[1] if len(sys.argv)>1 else 'HEAD').decode().strip()
def blob(n):return git('show',rev+':'+n)
def sha(v):return hashlib.sha256(v).hexdigest()
base=json.loads(blob('research/round50/build.json'))['base']
audit=json.loads(blob('research/round50/audit.json'))
tracked=set(git('ls-tree','-r','--name-only',rev).decode().splitlines())
paths=set(audit['documents'])
paths.update(['README.md','FORSCHUNGSSTATUS.md','COLLATZ_BEDINGUNGSKATALOG.md','COLLATZ_GEGEBENHEITEN_REGISTER.md',
              'FORSCHUNGSBERATUNG_RUNDE_48.md','formal/lean/lean-toolchain','formal/lean/lakefile.toml',
              'formal/lean/lake-manifest.json','audit_44/Inventory44.lean','audit_44/inspect44.py',
              'audit_44/clean44.py','tools47/check.py','tools47/coverage.py','tools47/models.py',
              'research/round47/coverage.json','research/round47/windows.json','research/round47/models.json'])
paths.update('formal/lean/'+n for n in audit['lean'])
for n in tracked:
    if n.startswith(('research/round50/','tools50/','manuscript50/','research/round48/','tools48/','research/round49/','tools49/')) or (n.startswith(('COLLATZ_RUNDE47_','COLLATZ_RUNDE48_','COLLATZ_RUNDE49_')) and n.endswith('.md')):
        paths.add(n)
for n in audit['documents']:
    for target in re.findall(r'\]\(([^)]+)\)',blob(n).decode('utf8')):
        if not target.startswith('https://'):paths.add(target.split('#')[0])
assert paths<=tracked,paths-tracked
assert all(n in paths for n in git('diff','--name-only',base,rev).decode().splitlines())
names=sorted(paths)
raw=io.BytesIO(sp.check_output(['git','cat-file','--batch'],input=''.join(rev+':'+n+'\n' for n in names).encode()))
files={}
for n in names:
    oid,t,size=raw.readline().split()
    assert t==b'blob'
    files[n]=raw.read(int(size))
    assert raw.read(1)==b'\n'
for folder,group in [('formal/lean/','lean'),('research/round50/','evidence')]:
    for n,h in audit[group].items():assert sha(files[folder+n].replace(b'\r\n',b'\n'))==h,n
all_files=files
for typ in ['DOKUMENTATION','MANUSKRIPTE','LEAN_VERIFIKATION']:
    out=Path('COLLATZ_RUNDE50_'+typ+'.zip')
    files={n:v for n,v in all_files.items() if typ=='DOKUMENTATION' or n in audit['documents'] or n.startswith(('tools50/','research/round50/','manuscript50/')) or (typ=='LEAN_VERIFIKATION' and n.startswith(('formal/lean/','audit_44/')))}
    files['REPRODUKTION.md']=files['tools50/REPRODUKTION.md']
    files['INHALT.md']=('# Runde 50 / '+typ+'\n\n'+'\n'.join('- '+n for n in sorted([*files,'INHALT.md','MANIFEST50.json']))+'\n').encode()
    manifest=dict(content=rev,base=base,sha256={s:sha(v) for s,v in files.items()})
    files['MANIFEST50.json']=(json.dumps(manifest,indent=2)+'\n').encode()
    buf=io.BytesIO()
    with zipfile.ZipFile(buf,'w') as z:
        for s,v in sorted(files.items()):z.writestr(zipfile.ZipInfo(s),v,compress_type=zipfile.ZIP_DEFLATED)
    if not out.exists():out.write_bytes(buf.getvalue())
    with zipfile.ZipFile(out) as z:
        assert z.testzip() is None and sorted(z.namelist())==sorted(files)
        assert all(z.read(n)==v for n,v in files.items())
    check=out.with_suffix('.zip.sha256')
    line=(sha(out.read_bytes())+'  '+out.name+'\n').encode()
    if not check.exists():check.write_bytes(line)
    assert check.read_bytes()==line
    print(rev,len(files),len(out.read_bytes()),line.decode())
