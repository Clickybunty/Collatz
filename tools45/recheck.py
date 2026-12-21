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
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[d,*paths])),LEAN_NUM_THREADS='1')
    names=re.findall(r"#print axioms (\S+)",(d/'Audit.lean').read_text())
    with (d/'proof.ndjson').open('wb') as stream:
        sp.run([lean.with_name('leanexport'),'CollatzFormal','--',*names],env=env,cwd=d,stdout=stream,check=True)
    print('export', (d/'proof.ndjson').stat().st_size,flush=True)
    cfg=dict(export_file_path='proof.ndjson',num_threads=2,permitted_axioms=['propext','Classical.choice','Quot.sound'],unpermitted_axiom_hard_error=True,nat_extension=True,string_extension=True)
    (d/'config.json').write_text(json.dumps(cfg))
    for exe in ['leanchecker','leanchecker-paranoid','nanoda_bin']:
        args=['config.json'] if exe=='nanoda_bin' else ['--from-export','proof.ndjson']
        p=sp.run([lean.with_name(exe),*args],env=env,cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=420)
        s=p.stdout.decode('utf8','replace')[:500]+'\nexit '+str(p.returncode)
        print(exe,s,flush=True)
        (result/(exe+'.txt')).write_text(s+'\n',encoding='utf8')
        assert p.returncode==0
    import hashlib
    cfg['permitted_axioms'].remove('propext')
    (d/'negative.json').write_text(json.dumps(cfg))
    p=sp.run([lean.with_name('nanoda_bin'),'negative.json'],env=env,cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
    print(p.returncode,p.stdout[:400])
    assert p.returncode and b'propext' in p.stdout
    report=dict(roots=names,config=json.loads((d/'config.json').read_text()),exportBytes=(d/'proof.ndjson').stat().st_size,
        nanodaSHA256=hashlib.sha256(lean.with_name('nanoda_bin.exe').read_bytes()).hexdigest(),
        accepted=True,withoutPropext=p.stdout.decode('utf8','replace')[:400])
    (pkg/'kernel.json').write_text(json.dumps(report,indent=2)+'\n')
