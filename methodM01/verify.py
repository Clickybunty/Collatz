"""Use the project's pinned external Lean packages. Build only the standalone module."""
from pathlib import Path
import tempfile,subprocess as sp,os,json,hashlib
assert __debug__
root=Path(__file__).resolve().parent
src=root.parent/'formal/lean'
os.environ.update(ELAN_HOME=str(Path.home()/'.elan'))
os.environ['PATH']=str(Path.home()/'.elan/bin')+os.pathsep+os.environ['PATH']
d=Path(tempfile.mkdtemp(prefix='checkM01_'))
lean=Path(sp.check_output(['lean','--print-prefix'],cwd=src).decode().strip())/'bin/lean'
lp=sp.check_output(['lake','env','python','-c','import os;print(os.environ["LEAN_PATH"])'],cwd=src).decode().strip()
env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(d)]+[str((src/p).resolve()) for p in lp.split(os.pathsep) if p]))
(d/'TransportM.lean').write_bytes((root/'TransportM.lean').read_bytes())
r=sp.run([lean,'-o','TransportM.olean','TransportM.lean'],env=env,cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
s=r.stdout.decode('utf8').replace('\r','')
print(s)
assert "sorryAx" not in s
assert not r.returncode and s.count('depends on axioms')+s.count('does not depend on any axioms')==8
names=['MethodM.'+n for n in 'single coarea dual signedBound forcedOne shortExact shortClass distinctBlocks'.split()]
with (d/'export.ndjson').open('wb') as f:
 sp.run([lean.with_name('leanexport'),'TransportM','--',*names],env=env,cwd=d,stdout=f,check=True)
exe=lean.with_name('nanoda_bin.exe' if os.name=='nt' else 'nanoda_bin')
out=dict(lean=sp.check_output([lean,'--version']).decode().strip(),roots=names,axioms=s,nanoda=hashlib.sha256(exe.read_bytes()).hexdigest())
for neg in [False,True]:
 cfg=dict(export_file_path='export.ndjson',num_threads=2,permitted_axioms=['Classical.choice','Quot.sound']+([] if neg else ['propext']),unpermitted_axiom_hard_error=True,nat_extension=True,string_extension=True)
 (d/'cfg.json').write_text(json.dumps(cfg))
 p=sp.run([exe,'cfg.json'],env=env,cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
 print(p.returncode,p.stdout[:400])
 assert (p.returncode and b'propext' in p.stdout) if neg else p.returncode==0
 out['negative' if neg else 'positive']=[p.returncode,p.stdout[:500].decode()]
(root/'kernel.json').write_text(json.dumps(out,indent=2)+'\n')
