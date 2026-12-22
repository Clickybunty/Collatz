from pathlib import Path
import tempfile,subprocess as sp,sys,json,zipfile,io,re,hashlib
assert __debug__
d=Path('v01b')
ref='5305b9055f345f2b9fb880378f03127bccf4a887'
files=json.loads(Path('v01/pruefliste.json').read_text('utf8'))
prev=json.loads(Path('v01/replay.json').read_text())
extra=json.loads(Path('v01/extra.json').read_text())
report={}
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
raw=sp.check_output(['git','archive','--format=zip','-0',ref])
with tempfile.TemporaryDirectory(prefix='v01bn_') as tmp:
 t=Path(tmp)
 with zipfile.ZipFile(io.BytesIO(raw)) as z:
    for m in z.infolist():
        if not m.filename.endswith('.zip'):z.extract(m,tmp)
 baseline={f.relative_to(t):digest(f) for f in t.rglob('*.json')}
 for item in files:
    f=item['Pfad']
    if item['Bereich']!='Basis' or item['Typ']!='.py' or f in prev or f[:-3] in extra:continue
    s=(t/f).read_text('utf-8-sig')
    if len(sys.argv)>1 and f not in sys.argv[1:]:continue
    a=report[f]=dict(risk=sorted(set(re.findall(r'\b(?:float|exp|log|isclose|log2|round|range|numpy|Pool|ThreadPoolExecutor|uint64|int64|timeout|assert|break|continue|exit|return|ceil|floor)\b',s))),exit=None)
    if re.search('audit|kernel|archive|package|bundle|rebuild|base|finish|try[.]|quellen|plot|figure|verify_release|/lean|testzip|/replay',f):continue
    if re.search(r'subprocess|import os|socket|https?://|rmtree|requests|multiprocessing|os\.system|unlink|Popen|webbrowser',s):continue
    try:
        p=sp.run([sys.executable,'-B','-X','utf8',f],cwd=t,stdout=sp.PIPE,stderr=sp.STDOUT,timeout=45)
        a.update(exit=p.returncode,tail=p.stdout.decode('utf8','replace')[-200:].replace(tmp,'TMP'))
    except sp.TimeoutExpired:a['exit']='Zeitlimit 45s'
    a['different']=[q.as_posix() for q,h in baseline.items() if not (t/q).exists() or digest(t/q)!=h]
    print(f,a['exit'],flush=True)
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        for q in a['different']:z.extract(q,tmp)
    (d/('retry.json' if len(sys.argv)>1 else 'replay.json')).write_text(json.dumps(report,indent=1))
(d/('retry.json' if len(sys.argv)>1 else 'replay.json')).write_text(json.dumps(report,indent=1))
