"""Audit the archived transitive proof closure, then run Nanoda four times."""
import hashlib
import json
from pathlib import Path
import subprocess as sp
import sys
import tempfile
import zipfile

root = Path(__file__).resolve().parent
if not __debug__:
    raise RuntimeError("Enable assertions")
meta = json.loads((root/'kernel.json').read_bytes())
with zipfile.ZipFile(root/'proofs.zip') as archive:
    data = archive.read('supplement.ndjson')
assert hashlib.sha256(data).hexdigest() == meta['sha256']
names = {0: ''}
theorems, axioms = set(), set()
for line in data.splitlines():
    d = json.loads(line)
    if 'in' in d:
        part = d.get('str') or d['num']
        name = str(part.get('str',part.get('num')))
        prefix = names[part['pre']]
        names[d['in']] = (prefix+'.' if prefix else '')+name
    for kind in ['thm','axiom','def','opaque']:
        if kind in d:
            decl = d[kind]
            assert not decl.get('isUnsafe')
            if kind == 'axiom':
                axioms.add(names[decl['name']])
            if kind == 'thm':
                theorems.add(names[decl['name']])
assert set(meta['roots']) <= theorems
allowed = {'propext','Quot.sound','Classical.choice'}
assert axioms == allowed
assert len(meta['runs']) == 4
print(len(meta['roots']), 'roots,',len(theorems),'theorem declarations,',sorted(axioms))
exe = Path(sys.argv[1]).resolve()
assert hashlib.sha256(exe.read_bytes()).hexdigest() == meta['nanoda']
with tempfile.TemporaryDirectory() as work:
    d = Path(work)
    (d/'supplement.ndjson').write_bytes(data)
    for (cfg, _, _), omit in zip(meta['runs'],[None,'propext','Classical.choice','Quot.sound']):
        assert set(cfg['permitted_axioms']) == allowed-{omit}
        assert cfg['unpermitted_axiom_hard_error'] and cfg['export_file_path']=='supplement.ndjson'
        (d/'check.json').write_text(json.dumps(cfg))
        p = sp.run([exe,'check.json'],cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
        print(omit,p.returncode,p.stdout[:150])
        assert (p.returncode and omit.encode() in p.stdout) if omit else p.returncode==0
