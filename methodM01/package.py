"""Assemble or verify exact Git payload. No worktree harvesting."""
from pathlib import Path
import csv,hashlib,io,json,re,subprocess,sys,zipfile
assert __debug__
root=Path(__file__).resolve().parents[1]
def git(*args):return subprocess.check_output(['git',*args],cwd=root)
def sha(x):return hashlib.sha256(x).hexdigest()
base='ada959a693737eba15e525a1d6b5d74255a92c0e'
rev=git('rev-parse','--verify',sys.argv[-1]+'^{commit}').decode().strip()
def read(n):return git('show',rev+':'+n)
names=set(git('diff','--name-only',base,rev).decode().splitlines())
assert all(n.startswith(('COLLATZ_M01_','methodM01/')) or n in ('UEBERGABE_AN_CHATGPT_M01.md','pruefe_numerische_integritaet.py') for n in names)
assert not any('.zip' in n for n in names)
files={n:read(n) for n in sorted(names)}
expected=set(re.findall(r'^(?:COLLATZ_M01_\w+|UEBERGABE_AN_CHATGPT_M01)\.md$',files['COLLATZ_M01_FORSCHUNGSAUFTRAG.md'].decode(),re.M))
assert len(expected)>=27 and expected<=names,(len(expected),expected-names)
assert {'COLLATZ_M01_EXAKTE_NULL_UND_POSITIVITAET.md','COLLATZ_M01_NUMERISCHES_INTEGRITAETSAUDIT.md','pruefe_numerische_integritaet.py','methodM01/REPRODUKTION.md','methodM01/TransportM.lean','methodM01/replay_numeric.json','methodM01/numeric.json','methodM01/numeric_scan.csv','methodM01/data.json','methodM01/cuts.svg','methodM01/check.log'}<=names
for n in list(files):
    if not n.endswith('.md'):continue
    for target in re.findall(r'\]\(([^)]+)\)',files[n].decode()):
        if target.startswith(('https:','http:','#')):continue
        if target not in files:
            assert re.fullmatch('[A-Z_0-9]+[.]md',target),target
            files[target]=read(target)
for t in ('methods','scores'):
    rows=list(csv.reader(io.StringIO(files['methodM01/'+t+'.csv'].decode())))
    assert len(rows)==43 and len(set(map(len,rows)))==1
kernel=json.loads(files['methodM01/kernel.json'])
assert len(kernel['roots'])==8 and kernel['positive'][0]==0 and kernel['negative'][0]!=0
assert len(re.findall(rb'^@',files['methodM01/literature.bib'],re.M))==22
toc=['# M01','', 'Einstieg über COLLATZ_M01_ABSCHLUSS.md und methodM01/REPRODUKTION.md. Die historischen Texte sind Auszüge aus dem Projektbestand. Weiterführende Links in diesen Texten beziehen sich auf das Repository.', '', '## Dokumente und Prüfmaterial','']
for group in [sorted(names),sorted(set(files)-names)]:
    if group!=sorted(names):toc+=['','## Historische Referenztexte','']
    toc+=['- ['+n+']('+n+')' for n in group]
files['INHALT.md']=('\n'.join(toc)+'\n').encode()
files['MANIFEST.json']=(json.dumps(dict(content=rev,baseline=base,files={n:dict(bytes=len(v),sha256=sha(v)) for n,v in files.items()}),sort_keys=True,indent=2)+'\n').encode()
p=root/'COLLATZ_M01_DOKUMENTATION.zip'
side=p.with_suffix('.zip.sha256')
if '--verify' not in sys.argv:
    assert not p.exists() and not side.exists()
    with zipfile.ZipFile(p,'x') as z:
        for n in sorted(files):z.writestr(zipfile.ZipInfo(n),files[n],compress_type=zipfile.ZIP_DEFLATED)
    side.write_text(sha(p.read_bytes())+'  '+p.name+'\n',encoding='ascii',newline='\n')
with zipfile.ZipFile(p) as z:
    assert z.testzip() is None and sorted(z.namelist())==sorted(files)
    for n,v in files.items():assert z.read(n)==v,n
    for n,d in json.loads(z.read('MANIFEST.json'))['files'].items():assert sha(z.read(n))==d['sha256']
assert side.read_text().split()==[sha(p.read_bytes()),p.name]
print(rev,len(files),len(names),len(expected),p.stat().st_size,side.read_text().strip())
