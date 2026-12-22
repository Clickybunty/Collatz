from pathlib import Path
import tempfile,subprocess as sp,sys,json
assert __debug__
with tempfile.TemporaryDirectory() as tmp:
 t=Path(tmp)
 (t/'research').mkdir()
 f='research/round37/pilot.json'
 sp.run([sys.executable,'-B',str(Path('pilot37.py').resolve())],cwd=t,check=True,stdout=sp.PIPE)
 a,b=[json.loads(p.read_bytes()) for p in (Path(f),t/f)]
 assert a.keys()==b.keys()
 changed={k:sorted(x for x in a[k].keys()|b[k].keys() if a[k].get(x)!=b[k].get(x)) for k in a}
 Path('v01b/pilotcheck.json').write_text(json.dumps(changed,indent=2))
 print(set(x for r in changed.values() for x in r))
