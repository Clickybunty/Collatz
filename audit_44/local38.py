"""Optional local supplement. Neither source nor local reports are published."""
from clean44 import base,out
from pathlib import Path
import tempfile,subprocess as sp,io,zipfile,sys,json,shutil,hashlib
scripts='reserve38 matching38 minimum38 phases38 compare38 verify38 pilot38'.split()
with tempfile.TemporaryDirectory() as t:
    data=sp.check_output(['git','archive','--format=zip','-0',base])
    zipfile.ZipFile(io.BytesIO(data)).extractall(t)
    runs={}
    for f in [*(Path(n+'.py') for n in scripts), *Path('research/round38').glob('*.json')]:
        p=Path(t)/f
        p.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(f,p)
        runs[f.as_posix()]={'sha256':hashlib.sha256(f.read_bytes()).hexdigest()}
    for n in scripts:
        f=n+'.py'
        proc=sp.run([sys.executable,'-X','utf8','-B',f],cwd=t,capture_output=True,timeout=1800)
        runs[f]['exit']=proc.returncode
        print(f,proc.returncode,proc.stderr.decode('utf8','replace')[-250:],flush=True)
        (out/'local38.json').write_text(json.dumps(runs,indent=1)+'\n')
    for f in Path('research/round38').glob('*.json'):
        old,new=json.loads(f.read_bytes()),json.loads((Path(t)/f).read_bytes())
        runs[f.as_posix()]['equal']=old==new
        if f.name=='pilot.json':
            for obj in (old,new):
                for row in obj.values(): row.pop('ms',None)
            runs[f.as_posix()]['equalExceptMs']=old==new
    (out/'local38.json').write_text(json.dumps(runs,indent=1)+'\n')
