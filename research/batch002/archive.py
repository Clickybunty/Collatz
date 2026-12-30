"""Build the Batch 002 delivery from immutable Git blobs, never the work tree."""
from pathlib import Path
import subprocess as sp, zipfile, hashlib, sys, json

here=Path(__file__).resolve().parent
repo=here.parents[1]
def git(*args):
    return sp.check_output(['git',*args],cwd=repo)
sha=git('rev-parse','--verify',sys.argv[1]+'^{commit}').decode().strip()
prefix='research/batch002/'
files=git('ls-tree','-rz','--name-only',sha,'--',prefix).decode().split('\0')
payload={f[len(prefix):]:git('show',sha+':'+f) for f in files if f}
assert all('/' not in f and not f.endswith('.zip') for f in payload)
assert {'README.md','TESTS.md','FORMAL_RESULTS.md','REJECTED_RESULTS.md','results.json',
        'candidates.json','generator.py','run.py','General002.lean','Batch002.lean',
        'kernel.json','lean.log','regression.json'}<=payload.keys()
assert len(json.loads(payload['results.json'])['results'])==100
payload['COMMIT_SHA.txt']=(sha+'\n').encode()
def digest(data):
    return hashlib.sha256(data).hexdigest()
payload['SHA256SUMS.txt']=''.join(digest(payload[f])+'  '+f+'\n' for f in sorted(payload)).encode()
target=repo/'COLLATZ_NACHTRAG_A01.zip'
with zipfile.ZipFile(target,'w') as z:
    for name in sorted(payload):
        info=zipfile.ZipInfo(name,(2026,12,30,0,0,0))
        info.create_system=3
        z.writestr(info,payload[name],compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
with zipfile.ZipFile(target) as z:
    assert z.testzip() is None and z.namelist()==sorted(payload)
    assert all(z.read(f)==data for f,data in payload.items())
print(sha,len(payload),target.name,digest(target.read_bytes()),'OK')
