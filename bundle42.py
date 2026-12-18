"""Bundle the report and its reproducible sources from the project root."""
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from hashlib import sha256
import re
if not __debug__:
    raise RuntimeError("Enable assertions")
archive=Path('COLLATZ_RUNDE42_DOKUMENTATION.zip')
docs=set(Path('.').glob('COLLATZ_RUNDE42_*.md'))
assert len(docs)==19
files=docs | {Path(n) for n in """
FORSCHUNGSBERATUNG_RUNDE_42.md UEBERGABE_AN_CHATGPT_RUNDE_42.md
README.md FORSCHUNGSSTATUS.md COLLATZ_BEDINGUNGSKATALOG.md
audit39.py audit42.py research42.py verify42.py controls41.py research41.py bounds42.py dual42.py bundle42.py
research/round39/local38.txt research/round39/cores.json research/round39/history.json
research/round39/collision.json research/round37/pilot.json
formal/lean/CollatzFormal.lean formal/lean/lean-toolchain formal/lean/lakefile.toml
formal/lean/lake-manifest.json formal/lean/Inventory35.lean formal/lean/Audit42.lean
formal/lean/INVENTORY42.tsv formal/lean/AXIOMS42.txt
""".split()}
for doc in docs:
    for ref in re.findall(r'\]\(([^)]+)\)',doc.read_text(encoding='utf8')):
        if ref.startswith("https://"): continue
        assert Path(ref).is_file(),ref
        files.add(Path(ref))
files.update(Path('formal/lean/CollatzFormal').glob('*.lean'))
files.update(Path('research/round42').glob('*.json'))
files.update(Path('research/round33')/(k+'.json') for k in ['legacy','core','survey'])
files.update(Path(f'research/round{i}/catalog.json') for i in [34,35,36,37,39,40,41])
def entry(z,name,b):
    z.writestr(ZipInfo(name),b,compress_type=ZIP_DEFLATED)
with ZipFile(archive,'w') as z:
    manifest=''
    for p in sorted(files,key=lambda p:p.as_posix()):
        b=p.read_bytes().replace(b'\r\n',b'\n')
        name=p.as_posix()
        entry(z,name,b)
        manifest+=sha256(b).hexdigest()+'  '+name+'\n'
    entry(z,'SHA256SUMS',manifest.encode())
with ZipFile(archive) as z:
    assert z.testzip() is None
    for line in z.read('SHA256SUMS').decode().splitlines():
        digest,name=line.split('  ',1)
        assert sha256(z.read(name)).hexdigest()==digest
    print(len(z.namelist()),'entries',archive.stat().st_size,'bytes',sha256(archive.read_bytes()).hexdigest())
