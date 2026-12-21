"""Offline replays, one disposable tree per program. No historical writer touches the working tree."""
from clean44 import base,out
from pathlib import Path
import ast, concurrent.futures,io,json,os,re,sys,subprocess as sp,tempfile,zipfile,hashlib,platform,importlib.metadata
def git(*args):
    return sp.check_output(['git',*args])
def sha(b):
    return hashlib.sha256(b).hexdigest()
files=git('ls-tree','-r','--name-only',base).decode().splitlines()
scripts=sorted([f for f in files if f.endswith('.py')],key=lambda f:(not f.startswith(('verify','pruefe','bounds','dual','check','research4')),f))
def replay(f):
    ref=base
    if f.startswith(('audit','bundle')) and f!='audit43.py':
        ref=git('log','-1','--format=%H',base,'--',f).decode().strip()
    record=dict(file=f,commit=ref)
    with tempfile.TemporaryDirectory() as d:
        data=git('archive','--format=zip','-0',ref)
        with zipfile.ZipFile(io.BytesIO(data)) as z:
            z.extractall(d)
            p=Path(d)/f
            code=p.read_text(encoding='utf-8-sig')
            tree=ast.parse(code)
            record.update(asserts=sum(isinstance(t,ast.Assert) for t in ast.walk(tree)),numeric=sorted(set(re.findall(r'\b(?:float|Decimal|Fraction|numpy|scipy|mpmath|math|linprog|milp|log2|log|isqrt|pow)\b',code))),division=sum(isinstance(x,ast.Div) for x in ast.walk(tree)))
            if f=='quellen_runde32.py':
                return dict(record,status='static: external downloads')
            env=dict(os.environ,PYTHONUTF8='1',PYTHONDONTWRITEBYTECODE='1',OPENBLAS_NUM_THREADS='1',OMP_NUM_THREADS='1')
            if f=='audit_runde32.py':env['GIT_DIR']=str(Path('.git').resolve())
            try:
                r=sp.run([sys.executable,'-B',f],cwd=d,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=1200)
                log=r.stdout.decode('utf8','replace').replace(d,'TEMP').replace('\r','')
                record.update(status='exit '+str(r.returncode),tail=log[-550:],outputHash=sha(log.encode()))
            except sp.TimeoutExpired:
                record.update(status='timeout 1200s')
            if f=='pilot37.py' and record['status']=='exit 0':
                key='research/round37/pilot.json'
                def values(b):
                    return {k:{i:j for i,j in v.items() if i not in ('ms','bytes')} for k,v in json.loads(b).items()}
                record['equalExceptTimeMemory']=values(z.read(key))==values((Path(d)/key).read_bytes())
            record['different']=[n for n in z.namelist() if not n.endswith('/') and (not (Path(d)/n).is_file() or (Path(d)/n).read_bytes().replace(b'\r\n',b'\n')!=z.read(n).replace(b'\r\n',b'\n'))]
            record['new']=[p.relative_to(d).as_posix() for p in Path(d).rglob('*') if p.is_file() and p.relative_to(d).as_posix() not in z.namelist()][:20]
            return record
if __name__=='__main__':
    dest=out/'replay.json'
    rows={}
    if len(sys.argv)>1:
        rows=json.loads(dest.read_text())['results']
        scripts=sys.argv[1:]
    versions={'python':platform.python_version()}
    for package in ('numpy','scipy','mpmath','matplotlib','Pillow','sympy'):
        try: versions[package]=importlib.metadata.version(package)
        except importlib.metadata.PackageNotFoundError: pass
    with concurrent.futures.ThreadPoolExecutor(3) as pool:
        for fut in concurrent.futures.as_completed([pool.submit(replay,f) for f in scripts]):
            rec=fut.result()
            rows[rec['file']]=rec
            print(len(rows),rec['file'],rec['status'],flush=True)
            dest.write_text(json.dumps(dict(versions=versions,results=rows),indent=1,sort_keys=True)+'\n')
