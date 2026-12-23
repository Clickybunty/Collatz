from pathlib import Path
import subprocess as sp,sys,os,json,tempfile,hashlib,zipfile
assert __debug__
out=Path('s03')
audits=sorted(out.glob('*Audit.json'))
roots=[n for p in audits for n in json.loads(p.read_bytes())['roots']]
mods=[p.stem[:-5] for p in audits]
assert len(roots)==len(set(roots))==59
pack=out/'proofs.zip'
with tempfile.TemporaryDirectory() as tmp:
 t=Path(tmp);file=t/'proofs.ndjson'
 if sys.argv[1]=='export':
  base=Path(sys.argv[2]).resolve()
  lean,paths=json.loads((base/'env.json').read_text())
  exe=Path(lean).with_name('nanoda_bin.exe')
  env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[base,*paths])))
  with file.open('wb') as h:
   sp.run([Path(lean).with_name('leanexport'),*mods,'--',*roots],cwd=base,stdout=h,env=env,check=True)
  with zipfile.ZipFile(pack,'w',zipfile.ZIP_DEFLATED) as z:z.write(file,file.name)
 else:
  exe=Path(sys.argv[1]).resolve()
  with zipfile.ZipFile(pack) as z:z.extract(file.name,t)
 cfg=json.loads(audits[0].read_bytes())['config']
 cfg['export_file_path']=file.name
 meta=dict(roots=roots,modules=mods,sha256=hashlib.sha256(file.read_bytes()).hexdigest(),nanoda=hashlib.sha256(exe.read_bytes()).hexdigest(),runs=[])
 for missing in [None,'propext','Classical.choice','Quot.sound']:
  config=dict(cfg,permitted_axioms=[x for x in cfg['permitted_axioms'] if x!=missing])
  (t/'config.json').write_text(json.dumps(config))
  p=sp.run([exe,'config.json'],cwd=t,stdout=sp.PIPE,stderr=sp.STDOUT)
  print(missing,p.returncode,p.stdout[:150],flush=True)
  assert (p.returncode and missing.encode() in p.stdout) if missing else p.returncode==0
  meta['runs'].append([config,p.returncode,p.stdout[:240].decode('utf8','replace')])
 if sys.argv[1]=='export':(out/'kernel.json').write_text(json.dumps(meta,indent=1))
 else:assert meta['sha256']==json.loads((out/'kernel.json').read_bytes())['sha256']
