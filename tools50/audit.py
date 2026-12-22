"""Validate report coverage, kernel roots, evidence and cross references."""
from pathlib import Path
import hashlib,json,re,subprocess,xml.etree.ElementTree as ET
assert __debug__
out=Path('research/round50')
def read(p):return Path(p).read_text(encoding='utf-8-sig')
def data(n):return json.loads(read(out/(n+'.json')))
def sha(p):return hashlib.sha256(Path(p).read_bytes().replace(b'\r\n',b'\n')).hexdigest()
base=data('build')['base']
order=read('COLLATZ_RUNDE50_FORSCHUNGSAUFTRAG.md')
req=re.findall(r'^(\w+\.md)$',order,re.M)
assert len(req)==len(set(req))==32
docs=sorted(set(req+'FORSCHUNGSBERATUNG_RUNDE_50.md COLLATZ_RUNDE50_ENERGIEBILANZ.md COLLATZ_RUNDE50_FLIPPER_HYPOTHESE.md COLLATZ_RUNDE50_MATHEMATISCHE_ANLAGE.md COLLATZ_RUNDE50_PUBLIKATIONSSTRATEGIE.md COLLATZ_RUNDE50_STRATEGIEVORSCHLAG.md COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_50.md COLLATZ_BEDINGUNGSKATALOG_RUNDE_50.md'.split()))
for n in docs:
    s=read(n)
    assert len(s)>150 and '\ufffd' not in s,n
    if n.endswith('FORSCHUNGSAUFTRAG.md'):continue
    for target in re.findall(r'\]\(([^)]+)\)',s):
        if not target.startswith('https://'): assert Path(target.split('#')[0]).is_file(),(n,target)
    assert s.count('$')%2==0,n
assert list(map(int,re.findall(r'^(\d+)\. ',read('COLLATZ_RUNDE50_GESAMTSYNTHESE.md'),re.M)))==list(range(1,26))

build=data('build')
assert len(build['modules'])==len(set(build['modules']))==107
decl=data('declarations')
roots=set(data('kernel')['roots'])
assert len(roots)==29 and roots=={d['name'] for d in decl if d['name'].startswith('Collatz.R50.') and d['kind']=='theorem'}
assert data('kernel')['positive'][0]==0 and data('kernel')['negative'][0]!=0
assert 'propext' in data('kernel')['negative'][1]
theorems=[r for r in decl if r['kind'] in ('theorem','lemma')]
assert len(theorems)==986 and sum(r['private'] for r in theorems)==20
assert len(read(out/'axioms.txt').splitlines())==986
assert len(read(out/'inventory.tsv').splitlines())==3981
for mod in build['modules']:
    if mod.endswith('50.lean'):
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',read('formal/lean/'+mod))
assert len(data('chains'))==5
assert len(decl)==1296
assert len(data('checks')['holes'])==6
assert data('rest')[0]['tests']['72']==[421,925,6]
for n in ['rest','gate']:ET.parse(out/(n+'.svg'))
for lang in ['DE','EN']:
    pdf=Path('manuscript50/Kern_'+lang+'.pdf')
    assert pdf.read_bytes().startswith(b'%PDF-') and pdf.with_suffix('.tex').is_file()
report=dict(required=req,documents=docs,lean={m:sha('formal/lean/'+m) for m in build['modules']},
            evidence={p.name:sha(p) for p in sorted(out.iterdir()) if p.is_file() and p.name!='audit.json'})
(out/'audit.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
print(len(req),len(docs),len(roots),len(theorems))
