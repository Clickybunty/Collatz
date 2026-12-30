"""Reproduce Batch 001 with a fresh project or a supplied audited build."""
from pathlib import Path
import sys, subprocess, os, json, tempfile
here=Path(__file__).resolve().parent
os.chdir(here.parents[1])
if not __debug__ or len(sys.argv)>2:
    raise SystemExit('python -B -X utf8 research/hypothesensuche/run.py [BUILD]')
def run(name,*args):
    subprocess.run([sys.executable,'-B','-X','utf8',here/name,*args],check=True)
run('inventory.py')
if len(sys.argv)==2:
    run('generator.py',sys.argv[1])
else:
    sys.path.insert(0,'v01')
    import base
    with tempfile.TemporaryDirectory() as folder:
        tempfile.tempdir=folder
        base.out=Path(folder)
        spec=json.loads((here.parent/'ausschluss/build.json').read_bytes())
        base.base=spec['base']
        build=base.build()
        assert json.loads((base.out/'build.json').read_bytes())==spec
        run('generator.py',build)
