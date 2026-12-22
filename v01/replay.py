from inventory import *
import tempfile,os
assert __debug__
scripts='''tools51/branch tools51/dp tools51/small tools51/check tools51/joint tools51/budget
tools47/check tools47/coverage tools47/replay tools47/models
tools49/bounds tools49/sieve tools48/cost tools48/phase tools48/depth tools48/models
methodM02/check methodM01/check audit_44/checks tools45/control tools46/cert tools46/independent
pruefe_plus_eins pruefe_operations_rhythmus check39 verify37 verify39 verify41 verify42 verify43'''.split()+['pruefe_runde'+str(i) for i in range(29,37)]
scripts+=['tools50/'+s for s in 'check cases bounds verify counter'.split() if Path('tools50/'+s+'.py').exists()]
report={}
with tempfile.TemporaryDirectory() as tmp:
    wd=Path(tmp)
    with zipfile.ZipFile(io.BytesIO(git('archive','--format=zip','-0',base))) as z:
        for i in z.infolist():
            if not i.filename.endswith('.zip'):z.extract(i,tmp)
    def snap():return {f.relative_to(wd).as_posix():(f.stat().st_mtime_ns,f.stat().st_size) for f in wd.rglob('*') if f.is_file()}
    before=snap()
    for name in scripts:
        n=name+'.py'
        if not (wd/n).exists():continue
        env=dict(os.environ,MPLCONFIGDIR=str(wd/'.mpl'),OMP_NUM_THREADS='1',OPENBLAS_NUM_THREADS='1')
        try:
            r=sp.run([sys.executable,'-B','-X','utf8',n],cwd=wd,stdout=sp.PIPE,stderr=sp.STDOUT,env=env,timeout=600)
            log=r.stdout.decode('utf8','replace').replace(tmp,'TEMP').replace('\r','')
            row=dict(exit=r.returncode,tail=log[-360:])
        except sp.TimeoutExpired:row=dict(exit='timeout')
        after=snap()
        row['json']={}
        for f,v in after.items():
            if before.get(f)!=v and f.endswith('.json') and f in before:
                row['json'][f]=json.loads((wd/f).read_bytes())==json.loads(git('show',base+':'+f))
        before=after
        report[n]=row
        print(n,row['exit'],row['json'],flush=True)
        (out/'replay.json').write_text(json.dumps(report,indent=2))
