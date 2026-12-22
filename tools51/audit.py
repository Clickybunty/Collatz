from pathlib import Path
import fitz,json,re,subprocess,sys
assert __debug__
out=Path('research/round51')
load=lambda n:json.loads((out/(n+'.json')).read_text())
task=Path('COLLATZ_RUNDE51_FORSCHUNGSAUFTRAG.md').read_text(encoding='utf8')
docs=re.findall(r'^(?:COLLATZ_RUNDE51_\w+|UEBERGABE_AN_CHATGPT_RUNDE_51)\.md$',task.split('21. VERBINDLICHE DOKUMENTATION')[1],re.M)
assert len(docs)==35
for n in docs:
    body=Path(n).read_text(encoding='utf8')
    for target in re.findall(r'\]\(([^)]+)\)',body):
        if not target.startswith('https://'):assert Path(target).exists(),(n,target)
assert list(map(int,re.findall(r'^(\d+)\. ',Path('COLLATZ_RUNDE51_ABSCHLUSS.md').read_text(encoding='utf8'),re.M)))==list(range(1,41))
b=load('build');kernel=load('kernel')
assert len(b['modules'])==108 and all((Path('formal/lean')/m).exists() for m in b['modules'])
lean=Path('formal/lean/CollatzFormal/Balance51.lean').read_text(encoding='utf8')
assert not re.search(r'\b(sorry|admit|axiom)\b',lean)
assert kernel['roots']==['Collatz.R51.'+n for n in re.findall(r'^theorem (\w+)',lean,re.M)]
assert len(kernel['roots'])==14 and kernel['positive'][0]==0 and kernel['negative'][0]!=0 and 'propext' in kernel['negative'][1]
ax=(out/'axioms.txt').read_text(encoding='utf8').splitlines()
assert len(ax)==1000 and all(any(n in line for line in ax) for n in kernel['roots'])
assert len(load('declarations'))==1311
for l in ['DE','EN']:
    with fitz.open('manuscript51/Kern_'+l+'.pdf') as doc:
        assert len(doc)==4
        for p in doc:
            assert len(p.get_text())>350
            for box in p.get_text('blocks'):
                assert box[0]>=0 and box[2]<=p.rect.width+1 and box[3]<=p.rect.height+1
assert all(c['exact']==0 for c in load('branches'))
assert load('search1') in load('small')['(5, 8)']['found']
assert len(load('models'))==4 and len(load('joint')['lag'])==664
print('OK',len(docs),'required documents, 40 answers, 8 PDF pages, 108 modules, 1000 axiom reports, 14 kernel roots')
