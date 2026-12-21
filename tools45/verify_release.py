"""Post-push verification from the repository root."""
from pathlib import Path
import subprocess as sp,zipfile,hashlib
assert __debug__
def git(*a):return sp.check_output(['git',*a]).strip()
sha=git('rev-parse','HEAD')
assert sha==git('rev-parse','origin/main')==git('ls-remote','origin','refs/heads/main').split()[0]
tracked=set(git('ls-tree','-r','--name-only','HEAD').decode().splitlines())
assert len([p for p in tracked if p.startswith('COLLATZ_RUNDE45_') and p.endswith('.md')])==16
assert 'UEBERGABE_AN_CHATGPT_RUNDE_45.md' in tracked
for l in Path('COLLATZ_RUNDE45_SHA256.txt').read_text().splitlines():
    h,f=l.split()
    assert f in tracked and hashlib.sha256(Path(f).read_bytes()).hexdigest()==h
    assert sp.check_output(['git','show','HEAD:'+f])==Path(f).read_bytes()
    with zipfile.ZipFile(f) as z:
        assert not z.testzip()
        prefix='research/round45/package/' if 'PUBLICATION' in f else ''
        for k in z.namelist():
            assert prefix+k in tracked,prefix+k
            assert Path(prefix+k).read_bytes()==z.read(k),k
            if prefix:assert sp.check_output(['git','show','HEAD:'+prefix+k])==z.read(k),k
        print(f,len(z.namelist()),h)
print('HEAD = origin/main = remote main',sha.decode())
