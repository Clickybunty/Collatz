"""Rebuild only the project, in a new directory. No old project oleans."""
from pathlib import Path
import tempfile, subprocess as sp, os, re, json, concurrent.futures, graphlib, sys
os.environ.update(ELAN_HOME=str(Path.home()/'.elan'))
os.environ['PATH']=str(Path.home()/'.elan/bin')+os.pathsep+os.environ['PATH']
base='ad3f33edf16353f9ffd94c361bc3a1c20c6e25d8'
src=Path('formal/lean').resolve()
out=Path('research/round45').resolve()
out.mkdir(parents=True,exist_ok=True)
def get(*args,cwd=src):
    return sp.check_output(args,cwd=cwd).decode('utf8').strip()
def build():
    assert __debug__
    tmp=Path(tempfile.mkdtemp(prefix='collatz45_')).resolve()
    print(tmp,flush=True)
    (tmp/'CollatzFormal').mkdir()
    versions={}
    for pkg in json.loads((src/'lake-manifest.json').read_text())['packages']:
        d=src/'.lake/packages'/pkg['name']
        rev=get('git','rev-parse','HEAD',cwd=d)
        assert rev==pkg['rev'],(pkg['name'],rev)
        versions[pkg['name']]=rev
    lean=get('lean','--print-prefix')+'/bin/lean'
    lp=get('lake','env','printenv','LEAN_PATH') if os.name!='nt' else get('lake','env','python','-c','import os;print(os.environ["LEAN_PATH"])')
    paths=[str(Path(s).resolve()) if Path(s).is_absolute() else str((src/s).resolve()) for s in lp.split(os.pathsep) if s]
    paths=[s for s in paths if not Path(s).is_relative_to(src/'.lake/build')]
    assert all(not (Path(s)/'CollatzFormal').exists() for s in paths)
    (tmp/'env.json').write_text(json.dumps([lean,paths]))
    files=get('git','ls-tree','-r','--name-only',base,'--','CollatzFormal.lean','CollatzFormal').splitlines()
    files.extend('CollatzFormal/'+m+'45.lean' for m in ['Copy','Prefix','Adaptive','Link'])
    graph={}
    for f in files:
        if not f.endswith('.lean'): continue
        p=tmp/f
        p.write_bytes((src/f).read_bytes())
        graph[f]=[m.replace('.','/')+'.lean' for m in re.findall(r'^import (CollatzFormal[.\w]*)',p.read_text(encoding='utf8'),re.M)]
    ts=graphlib.TopologicalSorter(graph)
    ts.prepare()
    done=[]
    def compile_one(f):
        run(tmp,['-o',f[:-5]+'.olean',f],f+'.log')
        return f
    with concurrent.futures.ThreadPoolExecutor(3) as pool:
        tasks=set()
        while ts.is_active():
            tasks.update(pool.submit(compile_one,f) for f in ts.get_ready())
            batch,tasks=concurrent.futures.wait(tasks,return_when=concurrent.futures.FIRST_COMPLETED)
            for future in batch:
                f=future.result()
                ts.done(f)
                done.append(f)
                print(len(done),f,flush=True)
    assert set(done)==set(graph)
    evidence=dict(base=base,lean=get(lean,'--version'),external=versions,modules=sorted(done))
    (out/'build.json').write_text(json.dumps(evidence,indent=2)+'\n')
    return tmp
def run(tmp,args,log):
    lean,paths=json.loads((tmp/'env.json').read_text())
    env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(tmp)]+paths),LEAN_NUM_THREADS='3')
    proc=sp.run([lean,*args],cwd=tmp,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
    (tmp/log).write_bytes(proc.stdout)
    if proc.returncode: raise RuntimeError(proc.stdout.decode('utf8')[-2500:])
    return proc.stdout.decode('utf8').replace('\r','')
if __name__=='__main__':
    tmp=Path(sys.argv[1]) if len(sys.argv)>1 else build()
    sys.path.insert(0,str(Path('audit_44').resolve()))
    import inspect44,shutil,hashlib
    inspect44.out=out
    inspect44.inspect_project(tmp)
    shutil.copy('audit_44/Escape44.lean',tmp)
    run(tmp,['-o','Escape44.olean','Escape44.lean'],'escape.log')
    shutil.copy('tools45/Bridge.lean',tmp)
    (out/'bridge.txt').write_text(run(tmp,['Bridge.lean'],'bridge.log'),encoding='utf8')
    hashes={f:hashlib.sha256((tmp/f).read_bytes()).hexdigest() for f in json.loads((out/'build.json').read_text())['modules']}
    (out/'sources.json').write_text(json.dumps(hashes,indent=2)+'\n')
