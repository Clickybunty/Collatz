from base import *
import hashlib,shutil
assert __debug__
d=Path(sys.argv[1]).resolve()
assert d.name.startswith('v01lean_') and (d/'started').exists()
lp,paths=json.loads((d/'env.json').read_text())
lean=Path(lp)
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[d,*paths])),LEAN_NUM_THREADS='2')
exe=lean.with_name('nanoda_bin.exe' if os.name=='nt' else 'nanoda_bin')
def kernel(label,modules,names):
    print(label,len(names),flush=True)
    file=label+'.ndjson'
    with (d/file).open('wb') as h:
        p=sp.run([lean.with_name('leanexport'),*modules,'--',*names],env=env,cwd=d,stdout=h,stderr=sp.PIPE)
    assert p.returncode==0,p.stderr[-500:]
    cfg=dict(export_file_path=file,num_threads=2,permitted_axioms=['propext','Classical.choice','Quot.sound'],unpermitted_axiom_hard_error=True,nat_extension=True,string_extension=True)
    report=dict(roots=names,config=cfg.copy(),nanoda=hashlib.sha256(exe.read_bytes()).hexdigest(),bytes=(d/file).stat().st_size,exportDiagnostics=p.stderr.decode('utf8','replace')[:500])
    for neg in [False,True]:
        if neg:cfg['permitted_axioms']=['Classical.choice','Quot.sound']
        (d/(label+'-config.json')).write_text(json.dumps(cfg))
        p=sp.run([exe,label+'-config.json'],env=env,cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
        report['negative' if neg else 'positive']=[p.returncode,p.stdout[:600].decode('utf8','replace')]
        (out/(label+'.json')).write_text(json.dumps(report,indent=1))
        print(label,p.returncode,p.stdout[:300],flush=True)
        assert (p.returncode and b'propext' in p.stdout) if neg else p.returncode==0
def compile_file(f):
    n=Path(f).name
    shutil.copyfile(f,d/n)
    log=run(d,['-o',n[:-5]+'.olean',n],n+'.log')
    assert 'sorryAx' not in log
    (out/(n+'.txt')).write_bytes(log.encode())
    return re.findall(r"'([^']+)' (?:depends on axioms|does not depend on any axioms)",log)
if sys.argv[2]=='small':
    mods=['Revision','TransportM','Basin']
    names=sum((compile_file(f) for f in ['v01/Revision.lean','methodM01/TransportM.lean','methodM02/Basin.lean']),[])
    assert len(names)==27
    kernel('local',mods,names)
if sys.argv[2]=='full':
    names=[r['name'] for r in json.loads((out/'declarations.json').read_text()) if r['kind'] in ('lemma','theorem')]
    kernel('full',['CollatzFormal'],names)
if sys.argv[2]=='aux':
    xs=compile_file('audit_44/Escape44.lean')+compile_file('tools45/Bridge.lean')
    kernel('bridges',['Bridge'],xs)
    def audit(p):
        try:
            shutil.copyfile(p,d/p.name)
            s=run(d,[p.name],p.name+'.log')
            return [p.name,'OK',s.count('depends on axioms'),s.count('sorryAx')]
        except Exception as e:return [p.name,'error',str(e)[:280]]
    with concurrent.futures.ThreadPoolExecutor(2) as pool:
        rows=list(pool.map(audit,sorted([*src.glob('Audit*.lean'),*src.glob('Inventory*.lean')])))
    (out/'drivers.json').write_text(json.dumps(rows,indent=2))
