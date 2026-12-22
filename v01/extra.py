from inventory import *
import os,sys,tempfile
assert __debug__
records={}
with tempfile.TemporaryDirectory() as td:
    dest=Path(td)
    with zipfile.ZipFile(io.BytesIO(git('archive','--format=zip','-0',base))) as z:
        for i in z.infolist():
            if not i.filename.endswith('.zip'):z.extract(i,td)
    env=dict(os.environ,GIT_DIR=str(Path('.git').resolve()),GIT_WORK_TREE=td)
    for f in ['audit_44/checks','methodM01/replay_numeric','tools50/residue','tools50/chains','tools51/audit','research/visualizations/round24/verify']:
        p=sp.run([sys.executable,'-B','-X','utf8',f+'.py'],cwd=dest,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
        records[f]=[p.returncode,p.stdout.decode('utf8','replace')[-350:].replace(td,'TMP')]
        print(f,records[f][0],flush=True)
    for f in ['audit_44/data/checks.json','methodM01/replay_numeric.json','research/round50/chains.json','research/round50/residue.json']:
        if (dest/f).exists():records[f]=json.loads((dest/f).read_bytes())==json.loads(git('show',base+':'+f))
(out/'extra.json').write_text(json.dumps(records,indent=2))
