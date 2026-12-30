"""Historical checkers and explicit Lean test modules, isolated from tracked outputs."""
import concurrent.futures, json, os, shutil, subprocess as sp, sys, tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
repo=here.parents[1]
build=Path(sys.argv[1]).resolve()
lean,paths=json.loads((build/'env.json').read_bytes())
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[build,*paths])),
         GIT_DIR=str(repo/'.git'),GIT_WORK_TREE=str(repo),PYTHONUTF8='1')
with tempfile.TemporaryDirectory() as folder:
    root=Path(folder)
    for f in sp.check_output(['git','ls-tree','-rz','--name-only','8e8a22c'],cwd=repo).decode().split('\0'):
        if f:
            (root/f).parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(repo/f,root/f)
    jobs=[([lean,str(p.relative_to(root))]) for p in (root/'formal/lean/CollatzFormal').glob('*Test.lean')]
    scripts=sorted(p.name for p in root.glob('pruefe*.py'))+sorted(p.name for p in root.glob('verify*.py'))
    scripts+=['research/visualizations/round24/verify.py','v01b/controls.py','research/ausschluss/verify_lean.py']
    jobs.extend([[sys.executable,'-B','-X','utf8',p]+([str(build)] if p.endswith('verify_lean.py') else []) for p in scripts])
    def run(args):
        p=sp.run(args,cwd=root,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
        print(args[1] if args[0]==lean else args[4],p.returncode,flush=True)
        return [' '.join(args[1:]),p.returncode,p.stdout.decode('utf8','replace')]
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        results=list(pool.map(run,jobs))
    (here/'extra.json').write_text(json.dumps(results,indent=2,ensure_ascii=False)+'\n',encoding='utf8')
    sys.exit(int(any(row[1] for row in results)))
