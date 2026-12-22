from pathlib import Path
import subprocess as sp,sys,os,json,tempfile,csv,re,hashlib
assert __debug__
d=Path('v01b')
ref=Path(sys.argv[1])
lp,paths=json.loads((ref/'env.json').read_text())
assert ref.name.startswith('v01lean_')
base='5305b9055f345f2b9fb880378f03127bccf4a887'
def git(*a):return sp.check_output(['git',*a])
def rows(p):return list(csv.DictReader(open('v01/'+p+'.csv',encoding='utf8')))
versions={(x['Pfad'],x['Neu']):x['Commit'] for x in rows('versions')}
report=[]
for r in rows('leanversionen'):
 if r['Bereich']!='Historie':continue
 f,h=r['Pfad'],r['GitBlob']
 version=versions[f,h]
 b=git('show',h)
 assert hashlib.sha256(b).hexdigest()==r['SHA256']
 txt=b.decode()
 imports=re.findall('^import (.*)',txt,re.M)
 v=dict(file=f,oid=h,commit=version,imports=imports)
 report.append(v)
 if f.startswith('research/'):
    assert txt.splitlines()==git('show',base+':'+f).decode().splitlines()
    v['status']='R45 Zeilen identisch'
 elif f=='formal/lean/CollatzFormal.lean':
    v['status']='Importtreiber oder Sammelmodul'
    v['extra']=len([x for x in txt.splitlines() if x.strip() and not x.startswith('import ')])
 else:
    with tempfile.TemporaryDirectory(prefix='v01b_') as t:
        p=Path(t)
        name=Path(f).name
        if 'formal/lean/' in f:name='CollatzFormal/'+name
        (p/name).parent.mkdir(exist_ok=True)
        for key in ['lean-toolchain','lake-manifest.json']:
            assert git('show',version+':formal/lean/'+key)==git('show',base+':formal/lean/'+key)
        v['changed']=git('diff','--name-only',version,base,'--','formal/lean/CollatzFormal').decode().splitlines()
        names=re.findall(r'^(?:private )?(?:theorem|lemma) (\w+)',txt,re.M)
        (p/name).write_bytes(b)
        env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(ref),*paths]))
        x=sp.run([lp,'-o',name[:-5]+'.olean',name],cwd=t,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
        v.update(status=x.returncode,diagnostics=x.stdout.decode('utf8','replace')[-400:],names=names)
        print(name,x.returncode,flush=True)
 (d/'past.json').write_text(json.dumps(report,indent=1))
