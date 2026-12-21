import hashlib,json,subprocess,sys
from pathlib import Path
if not __debug__: raise RuntimeError("Run without -O")
for line in Path('SHA256SUMS').read_text().splitlines():
    digest,name=line.split('  ',1)
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==digest,name
assert json.loads(subprocess.check_output([sys.executable,'-B','control.py']))==json.loads(Path('control.json').read_text())
print('SHA256 and forward enumeration OK')
