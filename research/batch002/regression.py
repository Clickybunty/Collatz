"""Run the repository test drivers with separate output paths."""
import json, sys, tempfile, subprocess, shutil
from pathlib import Path
here=Path(__file__).resolve().parent
repo=here.parents[1]
build=Path(sys.argv[1]).resolve()
env=json.loads((build/'env.json').read_bytes())
with tempfile.TemporaryDirectory(dir=here.parent) as tmp:
    folder=Path(tmp)
    for name in ['tests.py','extra_tests.py']:
        driver=folder/name
        shutil.copyfile(repo/'research/hypothesensuche'/name,driver)
        p=subprocess.run([sys.executable,'-B','-X','utf8',driver,build],cwd=repo,
                         stdout=subprocess.PIPE,stderr=subprocess.STDOUT,encoding='utf8')
        print(p.stdout,flush=True)
        (here/(name+'.log')).write_text(p.stdout,encoding='utf8')
        p.check_returncode()
    logs={f.name:f.read_text('utf8').replace(str(build),'<BUILD>') for f in folder.glob('*.log')}
    extra=json.loads((folder/'extra.json').read_bytes())
    for item in extra:
        item[0]=item[0].replace(str(build),'<BUILD>')
    assert len(logs)==12 and len(extra)==25 and all(r[1]==0 for r in extra)
    (here/'regression.json').write_text(json.dumps(dict(suites=logs,extra=extra),
        ensure_ascii=False,indent=2)+'\n',encoding='utf8')
