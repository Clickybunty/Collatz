from pathlib import Path
import tempfile,subprocess as sp,sys,shutil,json
assert __debug__
with tempfile.TemporaryDirectory(prefix='v01br45_') as tmp:
 t=Path(tmp)
 shutil.copytree('research/round45/package/lean',t/'research/round45/package/lean')
 sys.path.insert(0,str(Path('tools45').resolve()))
 import lean
 lean.result=t/'research/round45'
 exec(compile(Path('tools45/recheck.py').read_bytes(),'tools45/recheck.py','exec'),{'__name__':'__main__'})
 files={p.name:p.read_text('utf8') for p in (t/'research/round45').rglob('*') if p.name in ('kernel.json','axioms.txt','leanchecker.txt','leanchecker-paranoid.txt','nanoda_bin.txt')}
 assert len(files)==5
 Path('v01b/package45.json').write_text(json.dumps(files,indent=2))
