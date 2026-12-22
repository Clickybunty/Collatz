from pathlib import Path
import tempfile,subprocess as sp,sys,json,zipfile,io,concurrent.futures,hashlib
assert __debug__
d=Path('v01b')
ref='5305b9055f345f2b9fb880378f03127bccf4a887'
raw=sp.check_output(['git','archive','--format=zip','-0',ref])
limit=900 if sys.argv[1:] == ['pilot39.py','tools46/children.py'] else 240
def run(f):
 with tempfile.TemporaryDirectory(prefix='v01br_') as tmp:
    t=Path(tmp)
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        for m in z.infolist():
            if not m.filename.endswith('.zip'):z.extract(m,tmp)
    base={p.relative_to(t):p.read_bytes() for p in t.rglob('*.json')}
    try:
        p=sp.run([sys.executable,'-B','-X','utf8',f],cwd=t,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=limit)
        code=p.returncode
        tail=p.stdout.decode('utf8','replace').replace(tmp,'TMP')[-200:]
    except sp.TimeoutExpired:code=f'Zeitlimit {limit}s';tail=''
    diff=[q.as_posix() for q,b in base.items() if not (t/q).exists() or (t/q).read_bytes()!=b]
    print(f,code,diff,flush=True)
    return dict(exit=code,tail=tail,different=diff)
with concurrent.futures.ThreadPoolExecutor(2) as pool:
    jobs={pool.submit(run,f):f for f in sys.argv[1:]}
    out={}
    for job in concurrent.futures.as_completed(jobs):
        out[jobs[job]]=job.result()
        (d/('long.json' if limit==900 else 'rest.json' if 'search39.py' in sys.argv else 'extended.json')).write_text(json.dumps(out,indent=2))
