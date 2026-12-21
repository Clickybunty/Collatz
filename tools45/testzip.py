from lean import *
import zipfile
assert __debug__
lean,paths=environment()
paths=[p for p in paths if 'Matveev' not in str(p)]
log={}
with tempfile.TemporaryDirectory() as t:
    d=Path(t)
    with zipfile.ZipFile('COLLATZ_RUNDE45_PUBLICATION_PACKAGE.zip') as z:
        assert not z.testzip()
        z.extractall(d)
    log['control']=cmd([sys.executable,'-B','verify.py'],d)
    for l in ['DE','EN']:
        for tool in ['pdflatex','bibtex','pdflatex','pdflatex']:
            cmd([tool,'--disable-installer']+(['-interaction=nonstopmode','-halt-on-error'] if tool=='pdflatex' else [])+[l],d/'article')
        s=(d/'article'/(l+'.log')).read_text(errors='replace')
        assert 'Overfull' not in s and 'undefined' not in s and '6 pages' in s
        log[l]='6 pages'
    a=d/'lean'
    assert not list(a.rglob('*.olean'))
    for f in ['CollatzFormal/'+m for m in ['Definitions','Prefix45','Copy45','Adaptive45']]+['CollatzFormal']:
        run(a,lean,paths,['-o',f+'.olean',f+'.lean'])
    assert run(a,lean,paths,['Audit.lean']).strip()==(d/'axioms.txt').read_text(encoding='utf8').strip()
    log['lean']='fresh project oleans, cached dependencies, identical audit'
    print(log)
    (result/'testzip.json').write_text(json.dumps(log,indent=2)+'\n')
