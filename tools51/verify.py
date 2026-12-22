from pathlib import Path
import hashlib,json,zipfile
assert __debug__
def sha(b):return hashlib.sha256(b).hexdigest()
def verify(p):
    data=p.read_bytes()
    assert p.with_suffix('.zip.sha256').read_text().split()==[sha(data),p.name]
    with zipfile.ZipFile(p) as z:
        assert z.testzip() is None
        m=json.loads(z.read('MANIFEST51.json'))
        assert sorted(z.namelist())==sorted([*m['sha256'],'MANIFEST51.json'])
        for n,d in m['sha256'].items():assert sha(z.read(n))==d,n
        print(p.name,len(z.namelist()),sha(data))
        return m['content']
if __name__=='__main__':
    revisions={verify(Path('COLLATZ_RUNDE51_'+t+'.zip')) for t in ['DOKUMENTATION','MANUSKRIPTE','LEAN_VERIFIKATION']}
    assert len(revisions)==1
    print(revisions.pop())
