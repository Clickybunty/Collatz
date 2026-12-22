from verify import *
import subprocess as sp,sys,io
def git(*args):return sp.check_output(['git',*args]).decode().splitlines()
rev=git('rev-parse',sys.argv[1])[0]
base='d598349431a42a7cba71c09b10b75856fcd3bd91'
names=set(git('diff','--name-only',base,rev))
assert all(n.startswith(('COLLATZ_RUNDE51_','UEBERGABE_AN_CHATGPT_RUNDE_51','tools51/','research/round51/','manuscript51/','formal/lean/CollatzFormal')) for n in names)
for n in git('ls-tree','-r','--name-only',rev):
    if n.startswith('formal/lean/') and n.endswith(('.lean','.toml','.json','lean-toolchain')):names.add(n)
    if n.endswith('.md') and ('M01' in n or 'RUNDE51_' in n or n=='FORSCHUNGSBERATUNG_RUNDE_51.md'):names.add(n)
names.update(['audit_44/Inventory44.lean','audit_44/inspect44.py','audit_44/clean44.py'])
raw=io.BytesIO(sp.check_output(['git','cat-file','--batch'],input=''.join(rev+':'+n+'\n' for n in sorted(names)).encode()))
data={}
for n in sorted(names):
    oid,t,size=raw.readline().split()
    assert t==b'blob'
    data[n]=raw.read(int(size))
    assert raw.read(1)==b'\n'
for typ in ['DOKUMENTATION','MANUSKRIPTE','LEAN_VERIFIKATION']:
    p=Path('COLLATZ_RUNDE51_'+typ+'.zip')
    files={n:v for n,v in data.items() if typ=='DOKUMENTATION' or n.startswith(('research/round51/','tools51/')) or (typ=='MANUSKRIPTE' and n.startswith('manuscript51/')) or (typ=='LEAN_VERIFIKATION' and n.startswith(('formal/lean/','audit_44/','COLLATZ_RUNDE51_LEAN_PRUEFUNG')))}
    files['REPRODUKTION.md']=data['tools51/REPRODUKTION.md']
    files['INHALT.md']=('# Runde 51 / '+typ+'\n\n'+'\n'.join('- '+n for n in sorted([*files,'INHALT.md','MANIFEST51.json']))+'\n').encode()
    files['MANIFEST51.json']=(json.dumps(dict(content=rev,base=base,sha256={n:sha(v) for n,v in files.items()}),indent=2)+'\n').encode()
    buf=io.BytesIO()
    with zipfile.ZipFile(buf,'w') as z:
        for n,v in sorted(files.items()):z.writestr(zipfile.ZipInfo(n),v,compress_type=zipfile.ZIP_DEFLATED)
    if not p.exists():p.write_bytes(buf.getvalue())
    with zipfile.ZipFile(p) as z:
        assert all(z.read(n)==v for n,v in files.items())
    check=p.with_suffix('.zip.sha256')
    if not check.exists():check.write_bytes((sha(p.read_bytes())+'  '+p.name+'\n').encode())
    assert verify(p)==rev
