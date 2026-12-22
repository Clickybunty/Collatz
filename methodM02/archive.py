"""Deterministic M02 archive, independent replay of numerical outputs."""
from pathlib import Path
import hashlib,json,re,subprocess,sys,tempfile,zipfile,xml.etree.ElementTree as ET
assert __debug__
root=Path(__file__).resolve().parents[1]
def sha(b): return hashlib.sha256(b).hexdigest()
def check(p):
    for line in (p/'SHA256SUMS').read_text('utf8').splitlines():
        h,f=line.split('  ',1)
        assert sha((p/f).read_bytes())==h,f
    print('SHA256SUMS OK')
if sys.argv[1:]==['--check']:
    check(root)
    sys.exit()
assert len(sys.argv)==1
task=(root/'COLLATZ_M02_FORSCHUNGSAUFTRAG.md').read_text('utf8')
names=re.findall(r'^(?:COLLATZ_M02_|UEBERGABE_AN_CHATGPT_M02).*md$',task,re.M)
assert len(names)==len(set(names))==31
names+=['methodM02/'+s for s in 'Basin.lean verify.py kernel.json check.py results.json figures.py images.svg angles.svg catalog.json matrix.csv sources.bib initial.txt REPRODUKTION.md archive.py'.split()]
data={n:(root/n).read_bytes().replace(b'\r\n',b'\n') for n in names}
for n in ('lakefile.toml','lean-toolchain','lake-manifest.json'):
    data['pins/'+n]=(root/'formal/lean'/n).read_bytes().replace(b'\r\n',b'\n')
for n,b in data.items():
    if n.endswith('.md'):
        s=b.decode()
        assert not re.search(r'\w\?\w',s),n
        for link in re.findall(r'\]\(([^)]+)\)',s):
            if not link.startswith('https://'): assert link in data,(n,link)
    if n.endswith('.svg'): ET.fromstring(b)
    if n.endswith('.json'): json.loads(b)
c=json.loads(data['methodM02/catalog.json'])
assert [len(c[k]) for k in ('M01','scan','synergy')]==[42,64,24]
assert len(set(re.findall(rb'@misc\{(\w+),',data['methodM02/sources.bib'])))==15
ker=json.loads(data['methodM02/kernel.json'])
assert len(ker['roots'])==9 and ker['positive'][0]==0 and ker['negative'][0]!=0
assert 'sorryAx' not in ker['axioms']
assert not re.search(rb'\b(sorry|admit|axiom)\b',data['methodM02/Basin.lean'])
info={n:dict(bytes=len(data[n]),sha256=sha(data[n])) for n in sorted(data)}
data['MANIFEST.json']=(json.dumps(info,indent=2)+'\n').encode()
data['INHALT.md']=('# M02 · Inhalt\n\nEinstieg über [Abschluss](COLLATZ_M02_ABSCHLUSS.md).\n\n'+'\n'.join(f'- [{n}]({n})' for n in info)+'\n').encode()
data['SHA256SUMS']=''.join(f'{sha(data[n])}  {n}\n' for n in sorted(data)).encode()
path=root/'COLLATZ_M02_DOKUMENTATION.zip'
with zipfile.ZipFile(path,'w') as z:
    for n in sorted(data):
        i=zipfile.ZipInfo(n,(2026,12,22,0,0,0))
        i.create_system=3
        i.external_attr=0o100644<<16
        z.writestr(i,data[n],compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
with zipfile.ZipFile(path) as z, tempfile.TemporaryDirectory() as tmp:
    assert z.testzip() is None and z.namelist()==sorted(data)
    for n,b in data.items(): assert z.read(n)==b
    z.extractall(tmp)
    check(Path(tmp))
    for f in ('check','figures','archive'):
        subprocess.run([sys.executable,'-B','-X','utf8','methodM02/'+f+'.py',*(['--check'] if f=='archive' else [])],cwd=tmp,check=True)
print(path.name,len(data),sha(path.read_bytes()))
