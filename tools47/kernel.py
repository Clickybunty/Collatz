from base import *
import hashlib
assert __debug__
d=Path(sys.argv[1])
lean,paths=json.loads((d/'env.json').read_text())
lean=Path(lean)
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[d,*paths])),LEAN_NUM_THREADS='1')
skip=['Interval47'] if len(sys.argv)>2 else ['Small47','ThirtyFive47']
mods=sorted(p.stem for p in (src/'CollatzFormal').glob('*47.lean') if p.stem not in skip)
names=['Collatz.R47.'+n for f in mods for n in re.findall(r'^theorem ([\w.]+)',(d/f'CollatzFormal/{f}.lean').read_text(encoding='utf8'),re.M)]
with (d/'core.ndjson').open('wb') as stream:
    sp.run([lean.with_name('leanexport'),*['CollatzFormal.'+m for m in mods],'--',*names],env=env,cwd=d,stdout=stream,check=True)
cfg=dict(export_file_path='core.ndjson',num_threads=2,permitted_axioms=['propext','Classical.choice','Quot.sound'],unpermitted_axiom_hard_error=True,nat_extension=True,string_extension=True)
exe=lean.with_name('nanoda_bin.exe' if os.name=='nt' else 'nanoda_bin')
report=dict(roots=names,config=cfg.copy(),nanoda=hashlib.sha256(exe.read_bytes()).hexdigest(),exportBytes=(d/'core.ndjson').stat().st_size)
for neg in [False,True]:
    if neg: cfg['permitted_axioms']=['Classical.choice','Quot.sound']
    (d/'cfg47.json').write_text(json.dumps(cfg))
    p=sp.run([exe,'cfg47.json'],env=env,cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
    print(p.returncode,p.stdout[:500])
    report['negative' if neg else 'positive']=[p.returncode,p.stdout[:500].decode('utf8','replace')]
    assert (p.returncode and b'propext' in p.stdout) if neg else p.returncode==0
(out/('full.json' if len(sys.argv)>2 else 'kernel.json')).write_text(json.dumps(report,indent=2)+'\n')
