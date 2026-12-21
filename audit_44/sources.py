"""Download fixed Zenodo record via API and verify metadata. Does not execute downloads."""
import json, hashlib, subprocess, concurrent.futures
from clean44 import out
from urllib.parse import quote
def get(url):
    return subprocess.check_output(['curl','-fsSL','--max-time','120','--retry','1',url])
def check(f):
    b=get('https://zenodo.org/api/records/18601487/files/'+quote(f['key'])+'/content')
    assert 'md5:'+hashlib.md5(b).hexdigest()==f['checksum']
    return dict(name=f['key'],bytes=len(b),sha256=hashlib.sha256(b).hexdigest())
record=json.loads(get('https://zenodo.org/api/records/18601487'))
print(record['metadata']['title'],flush=True)
with concurrent.futures.ThreadPoolExecutor(4) as pool:
    rows=list(pool.map(check,record['files']))
(out/'zenodo.json').write_text(json.dumps(rows,indent=2)+'\n')
print(rows)
