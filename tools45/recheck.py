from lean import *
lean,paths=environment()
paths=[p for p in paths if "Matveev" not in str(p)]
pkg=result/'package'
with tempfile.TemporaryDirectory(prefix='round45check_') as t:
    d=Path(t)/'lean'
    shutil.copytree(pkg/'lean',d)
    assert not list(d.rglob('*.olean'))
    for name in ['Definitions','Copy45','Prefix45','Adaptive45',None]:
        f='CollatzFormal/'+name if name else 'CollatzFormal'
        print(f,run(d,lean,paths,['-o',f+'.olean',f+'.lean']),flush=True)
    s=run(d,lean,paths,['Audit.lean'])
    assert s.count("depends on axioms:")+s.count("does not depend on any axioms")==14 and 'sorryAx' not in s
    (pkg/'axioms.txt').write_text(s,encoding='utf8')
    for exe in ['leanchecker','lean4lean']:
        s=run(d,lean.with_name(exe),paths,['-v','CollatzFormal'])
        print(exe,s,flush=True)
        (pkg/(exe+'.txt')).write_text(s+'\nexit 0\n',encoding='utf8')
