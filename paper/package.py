"""Create the supplement archive from a committed publication tree."""
from pathlib import Path
from hashlib import sha256
import io
import subprocess as sp
import sys
import zipfile

root = Path(__file__).resolve().parents[1]
def git(*args):
    return sp.check_output(['git',*args],cwd=root)

def digest(b):
    return sha256(b).hexdigest()

if not __debug__:
    raise RuntimeError('Assertions required')
rev = git('rev-parse',sys.argv[1]+'^{commit}').decode().strip()
paths = ['paper','research/ausschluss','formal/lean/CollatzFormal',
         'formal/lean/CollatzFormal.lean','formal/lean/lean-toolchain',
         'formal/lean/lake-manifest.json','formal/lean/lakefile.toml',
         'v01/base.py','COLLATZ_ABC_PRUEFBERICHT.md']
target = root/'COLLATZ_NACHTRAG_A.zip'
with zipfile.ZipFile(io.BytesIO(git('archive','--format=zip',rev,'--',*paths))) as src:
    items = {n:src.read(n) for n in src.namelist() if not n.endswith('/')}
assert len([p for p in items if p.startswith('formal/lean/') and p.endswith('.lean')]) == 109
items['SOURCE.txt'] = ('https://github.com/Clickybunty/Collatz/tree/'+rev+'\n').encode()
items['SHA256SUMS'] = ''.join(digest(items[n])+'  '+n+'\n' for n in sorted(items)).encode()
with zipfile.ZipFile(target,'w') as archive:
    for name in sorted(items):
        info = zipfile.ZipInfo(name,(2026,12,29,0,0,0))
        info.create_system = 3
        archive.writestr(info,items[name],compress_type=8,compresslevel=9)
with zipfile.ZipFile(target) as archive:
    assert not archive.testzip() and all(archive.read(k)==v for k,v in items.items())
target.with_suffix('.zip.sha256').write_bytes((digest(target.read_bytes())+'  '+target.name+'\n').encode())
for p in root.glob('*.zip'):
    with zipfile.ZipFile(p) as z:
        assert not z.testzip(),p
    side = p.with_suffix('.zip.sha256')
    if side.exists():
        assert side.read_text('utf-8-sig').split()[0].lower()==digest(p.read_bytes()),p
print(len(items),'entries,',target.name,digest(target.read_bytes()))
