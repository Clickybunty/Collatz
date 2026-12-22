"""Validate report coverage, kernel roots, evidence and cross references."""
from pathlib import Path
import hashlib,json,re,subprocess,xml.etree.ElementTree as ET
assert __debug__
out=Path('research/round48')
def read(p):return Path(p).read_text(encoding='utf-8-sig')
def data(n):return json.loads(read(out/(n+'.json')))
def sha(p):return hashlib.sha256(Path(p).read_bytes().replace(b'\r\n',b'\n')).hexdigest()
base=data('build')['base']
order=read('COLLATZ_RUNDE48_FORSCHUNGSAUFTRAG.md')
req=re.findall(r'^- (\S+\.md)$',order.split('TEIL N –')[1],re.M)
assert len(req)==26 and len(set(req))==26
docs=sorted(set(req+['COLLATZ_RUNDE48_LOKALE_GRENZE.md','COLLATZ_RUNDE48_MASKENREICHWEITE.md','COLLATZ_ABHAENGIGKEITSGRAPH_RUNDE_48.md']))
for n in docs:
    s=read(n)
    assert len(s)>150 and '\ufffd' not in s,n
    if n.endswith('FORSCHUNGSAUFTRAG.md'):continue
    for target in re.findall(r'\]\(([^)]+)\)',s):
        if not target.startswith('https://'): assert Path(target.split('#')[0]).is_file(),(n,target)
    assert s.count('$')%2==0,n
assert list(map(int,re.findall(r'^(\d+)\. ',read('COLLATZ_RUNDE48_ABSCHLUSS.md'),re.M)))==list(range(1,33))
ET.parse(out/'phase.svg')
build=data('build')
assert len(build['modules'])==len(set(build['modules']))==101
decl=data('declarations')
roots=set(data('kernel')['roots'])
assert len(roots)==26 and roots=={d['name'] for d in decl if d['name'].startswith('Collatz.R48.') and d['kind']=='theorem'}
assert data('kernel')['positive'][0]==0 and data('kernel')['negative'][0]!=0
assert 'propext' in data('kernel')['negative'][1]
theorems=[r for r in decl if r['kind'] in ('theorem','lemma')]
assert len(theorems)==949 and sum(r['private'] for r in theorems)==20
assert len(read(out/'axioms.txt').splitlines())==949
assert len(read(out/'inventory.tsv').splitlines())==3860
for mod in build['modules']:
    if mod.endswith('48.lean'):
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',read('formal/lean/'+mod))
assert len(data('depth')['masks'])==3
assert [r['table'][-1]['pairs'] for r in data('models')]==[68752400,68689113,23773460]
assert data('cost')['thresholds']['old']-data('cost')['thresholds']['new']==504338
assert len(data('small'))==10
assert data('phase')['bounds']['665']==[46,47]
report=dict(required=req,documents=docs,lean={m:sha('formal/lean/'+m) for m in build['modules']},
            evidence={p.name:sha(p) for p in sorted(out.iterdir()) if p.is_file() and p.name!='audit.json'})
(out/'audit.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
print(len(req),len(docs),len(roots),len(theorems))
