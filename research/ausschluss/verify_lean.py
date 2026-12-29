"""Rebuild supplement modules and independently check all named theorem roots."""
import hashlib, json, os, re, subprocess as sp, sys, zipfile
from pathlib import Path
out = Path(__file__).resolve().parent
os.chdir(out.parents[1])
sys.path.insert(0, 'v01')
import base
if not __debug__:
    raise RuntimeError("Enable assertions")
if len(sys.argv) == 1:
    base.base = json.loads((out/'build.json').read_bytes())['base']
    base.out = out
    d = base.build()
else:
    d = Path(sys.argv[1]).resolve()
lean, paths = json.loads((d/'env.json').read_bytes())
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str,[d,*paths])))
exe = Path(lean).with_name('nanoda_bin.exe')
modules = ['PrefixA','CoverA','FamilyA']
roots = ['Collatz.R44.escapeIff']
(d/'ArchiveCheck.lean').write_text('import CollatzFormal.Escape44\n#print axioms '+roots[0]+'\n')
logs = [base.run(d,['ArchiveCheck.lean'],'ArchiveCheck.log')]
for mod in modules:
    f = mod+'.lean'
    src = (out/f).read_text('utf8')
    assert not re.search(r'\b(sorryAx|sorry|axiom|admit|native_decide|unsafe)\b',src)
    names = ['Collatz.Supplement.'+n for n in re.findall(r'^theorem (\w+)',src,re.M)]
    roots.extend(names)
    (d/f).write_text(src+'\n'+'\n'.join('#print axioms '+n for n in names),'utf8')
    log = base.run(d,['-o',mod+'.olean',f],f+'.log')
    assert 'sorryAx' not in log and all("'"+n+"'" in log for n in names)
    logs.append(log)
    print(f,len(names),flush=True)
(out/'axioms.txt').write_bytes(''.join(logs).encode())
file = d/'supplement.ndjson'
with file.open('wb') as h:
    sp.run([Path(lean).with_name('leanexport'),'CollatzFormal.Escape44',*modules,'--',*roots],cwd=d,env=env,stdout=h,check=True)
cfg = dict(export_file_path=file.name,num_threads=2,unpermitted_axiom_hard_error=True,
           nat_extension=True,string_extension=True)
meta = dict(roots=roots,sha256=hashlib.sha256(file.read_bytes()).hexdigest(),
            nanoda=hashlib.sha256(exe.read_bytes()).hexdigest(),runs=[])
allowed = ['propext','Classical.choice','Quot.sound']
for missing in [None,*allowed]:
    cfg['permitted_axioms'] = [x for x in allowed if x!=missing]
    (d/'supplement.json').write_text(json.dumps(cfg))
    p = sp.run([exe,'supplement.json'],cwd=d,stdout=sp.PIPE,stderr=sp.STDOUT)
    print(missing,p.returncode,p.stdout[:350],flush=True)
    assert (p.returncode and missing.encode() in p.stdout) if missing else p.returncode==0
    meta['runs'].append([cfg.copy(),p.returncode,p.stdout[:400].decode('utf8','replace')])
(out/'kernel.json').write_text(json.dumps(meta,indent=2)+'\n')
with zipfile.ZipFile(out/'proofs.zip','w',8) as z:
    z.write(file,file.name)
