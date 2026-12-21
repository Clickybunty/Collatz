from pathlib import Path
from hashlib import sha256
import json,shutil,zipfile,sys
assert __debug__
root=Path('research/round45')
d=root/'package'
def digest(b):return sha256(b).hexdigest()
def archive(name,files):
    path=Path('COLLATZ_RUNDE45_'+name+'.zip')
    with zipfile.ZipFile(path,'w',compression=zipfile.ZIP_DEFLATED) as z:
        for key,f in sorted(files.items()):z.write(f,key)
    with zipfile.ZipFile(path) as z:
        assert not z.testzip() and set(z.namelist())==set(files)
        for k,f in files.items():assert z.read(k)==f.read_bytes()
    print(path,len(files),digest(path.read_bytes()))
if 'docs' not in sys.argv:
    shutil.copy('tools45/control.py',d)
    shutil.copy(root/'control.json',d)
    files={f.relative_to(d).as_posix():f for f in d.rglob('*') if f.is_file() and (f.suffix in ['.lean','.toml','.tex','.pdf','.bib','.py','.md','.json','.txt'] or f.name=='lean-toolchain') and f.name!='manifest.json' and '.lake' not in f.parts}
    def hashes():return {k:digest(f.read_bytes()) for k,f in sorted(files.items())}
    (d/'manifest.json').write_text(json.dumps(dict(round=45,status='review draft',lean='4.36.0',dependencies='lean/lake-manifest.json',sha256=hashes()),indent=2)+'\n')
    files['manifest.json']=d/'manifest.json'
    (d/'SHA256SUMS').write_text(''.join(f'{v}  {k}\n' for k,v in hashes().items()))
    files['SHA256SUMS']=d/'SHA256SUMS'
    archive('PUBLICATION_PACKAGE',files)
else:
    files=list(Path().glob('COLLATZ_RUNDE45_*.md'))+[Path('UEBERGABE_AN_CHATGPT_RUNDE_45.md')]
    assert len(files)==17
    files+=[f for f in root.iterdir() if f.is_file()]+list(Path('tools45').glob('*.py'))+[Path('tools45/Bridge.lean')]
    files+=list(Path('audit_44').glob('*.lean'))+[Path('audit_44')/n for n in ('clean44.py','inspect44.py','literature.tsv')]
    files+=[Path('formal/lean')/n for n in json.loads((root/'build.json').read_text())['modules']+['lean-toolchain','lake-manifest.json','lakefile.toml']]
    files+=list(Path().glob('COLLATZ_RUNDE43_*.md'))+list(Path().glob('COLLATZ_RUNDE44_*.md'))
    import subprocess
    tracked=set(subprocess.check_output(['git','ls-tree','-r','--name-only','ad3f33e']).decode().splitlines())
    files=[f for f in files if not f.name.startswith(('COLLATZ_RUNDE43_','COLLATZ_RUNDE44_')) or f.name in tracked]
    with zipfile.ZipFile('COLLATZ_RUNDE45_PUBLICATION_PACKAGE.zip') as z:
        assert not z.testzip()
        files.extend(d/n for n in z.namelist())
    archive('DOKUMENTATION',{f.as_posix():f for f in files})
