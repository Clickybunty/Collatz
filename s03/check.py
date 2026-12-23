import sys
sys.path.insert(0,'v01')
from base import *
out=Path('s03')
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

for name in sys.argv[2:]:
 final=name.endswith('+')
 name=name.rstrip('+')
 src=Path(('s01/' if name=='Grain' else 's02/' if name in ['Diff','More','Prefix'] else 's03/')+name+'.lean').read_text('utf8')
 assert not re.search(r'\b(sorryAx|sorry|axiom|admit|native_decide)\b',src)
 names=re.findall(r'^theorem (\w+)',src,re.M)
 prefix='Collatz.Grain.' if name=='Grain' else 'Collatz.S02.' if name in ['Diff','More','Prefix'] else 'Collatz.S03.'
 text=src+'\n'+'\n'.join('#print axioms '+prefix+n for n in names)
 (d/(name+'.lean')).write_text(text,'utf8')
 p=sp.run([lean,'-o',name+'.olean',name+'.lean'],env=env,cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
 s=p.stdout.decode('utf8').replace('\r','')
 print('\n'.join(l for l in s.splitlines() if not l.startswith("'Collatz.")),flush=True)
 assert p.returncode==0 and 'sorryAx' not in s
 if final:
  (out/(name+'.txt')).write_bytes(s.encode())
  roots=re.findall(r"'([^']+)' (?:depends on axioms|does not depend on any axioms)",s)
  assert len(roots)==len(names)
  kernel(name+'Audit',[name],roots)
