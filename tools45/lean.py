"""Isolated project compilation. Run from repository root with Python -B."""
from pathlib import Path
import tempfile,subprocess as sp,os,json,shutil,re,sys,graphlib,concurrent.futures
root=Path.cwd()
src=root/'formal/lean'
result=root/'research/round45'
result.mkdir(exist_ok=True,parents=True)
os.environ.update(ELAN_HOME=str(Path.home()/'.elan'),LEAN_NUM_THREADS='3')
os.environ['PATH']=str(Path.home()/'.elan/bin')+os.pathsep+os.environ['PATH']
def cmd(args,cwd=src):
    return sp.check_output(args,cwd=cwd).decode('utf8').strip()
def environment():
    prefix=Path(cmd(['lean','--print-prefix']))
    lp=cmd(['lake','env','python','-c','import os;print(os.environ["LEAN_PATH"])'])
    paths=[(src/p).resolve() for p in lp.split(os.pathsep) if p]
    paths=[p for p in paths if not p.is_relative_to(src/'.lake/build')]
    assert all(not (p/'CollatzFormal').exists() for p in paths)
    return prefix/'bin/lean',paths
def run(d,lean,paths,args):
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[d,*paths])))
    p=sp.run([lean,*args],cwd=d,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
    s=p.stdout.decode('utf8','replace').replace('\r','')
    if p.returncode: raise RuntimeError(s[:8000])
    return s
def trial():
    lean,paths=environment()
    with tempfile.TemporaryDirectory(prefix='r45test_') as t:
        d=Path(t)
        (d/'CollatzFormal').mkdir()
        old=src/'.lake/build/lib/lean/CollatzFormal'
        for f in old.glob('*.olean*'):
            if not f.name.startswith(('Copy45','Prefix45','Adaptive45','Link45')):
                shutil.copyfile(f,d/'CollatzFormal'/f.name)
        for name in ['Copy45','Prefix45','Adaptive45','Link45']:
            f='CollatzFormal/'+name+'.lean'
            if not (src/f).exists(): continue
            shutil.copyfile(src/f,d/f)
            print(name,run(d,lean,paths,['-o',f[:-5]+'.olean',f]),flush=True)
if __name__=='__main__':trial()
