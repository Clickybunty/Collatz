"""Run Batch 002 only. An optional prebuilt project tree can be supplied."""
from pathlib import Path
import tempfile, hashlib, subprocess as sp, json, os, sys, re
here=Path(__file__).resolve().parent
repo=here.parents[1]
os.chdir(repo)
if not __debug__:
    raise RuntimeError('Assertions required')
spec=json.loads((here.parent/'ausschluss/build.json').read_bytes())

def run(build,work):
    for f in spec['modules']:
        assert (build/f).read_bytes()==(repo/'formal/lean'/f).read_bytes()
    lean,paths=json.loads((build/'env.json').read_bytes())
    lean=Path(lean)
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[work,build,*paths])))
    def check(src):
        code=src.read_text('utf8')
        assert not re.search(r'\b(sorryAx|sorry|axiom|admit|native_decide|unsafe)\b',code)
        (work/src.name).write_text(code,encoding='utf8')
        p=sp.run([lean,'-o',src.stem+'.olean',src.name],cwd=work,env=env,
                 stdout=sp.PIPE,stderr=sp.STDOUT,encoding='utf8')
        print(src.name,p.returncode,flush=True)
        if p.returncode or 'warning:' in p.stdout:
            print('\n'.join(s for s in p.stdout.splitlines() if 'error:' in s or 'warning:' in s)[:2400])
            print('\n'.join(s for s in p.stdout.splitlines() if 'depends on axioms' not in s)[:1200])
            raise RuntimeError(src.name)
        return p.stdout
    check(here.parent/'ausschluss/PrefixA.lean')
    check(here.parent/'hypothesensuche/Search.lean')
    check(here/'General002.lean')
    check(here.parent/'hypothesensuche/Batch001.lean')
    from generator import generate, write
    rows=generate()
    log=check(here/'Batch002.lean')
    write('lean.log',log)
    from audit import audit
    audit(rows,log,work,env,lean)

with tempfile.TemporaryDirectory() as tmp:
    work=Path(tmp)
    if len(sys.argv)==2:
        build=Path(sys.argv[1]).resolve()
    else:
        sys.path.insert(0,'v01')
        import base
        tempfile.tempdir=tmp
        base.out=work
        base.base=spec['base']
        build=base.build()
        assert json.loads((work/'build.json').read_bytes())==spec
    run(build,work)
