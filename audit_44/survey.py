"""Read the pinned tree. Index evidence at file, page, clause and commit level."""
from catalog44 import git, z, read, dump, base, count
from pathlib import Path
import re, json, zipfile, io, hashlib, csv
import fitz

terms = ['Hypothese','Vermutung','Lemma','Satz','Theorem','Widerleg','Gegenmodell',
         'offen','hinreichend','notwendig','äquivalent','Induktion','Codex','ChatGPT',
         'Menicanin','Staubkorn','Dreierfreiheit','100 Prozent','4N','2N','Asymmetrie']
docs={}
suspicious={}
for f in z.namelist():
    suffix=Path(f).suffix.lower()
    if suffix in ('.md','.tex','.lean','.py'):
        lines=read(f).splitlines()
        docs[f]={t:[i for i,l in enumerate(lines,1) if t.casefold() in l.casefold()] for t in terms}
        docs[f]={k:v for k,v in docs[f].items() if v}
        if suffix=='.lean':
            for i,l in enumerate(lines,1):
                if l.strip().startswith('#print axioms '): continue
                if re.search(r'\b(sorry|sorryAx|admit|axiom|native_decide|unsafe|implemented_by|extern|ofReduceBool|ofReduceNat|axioms|opaque)\b|decide\s*\+native',l):
                    suspicious[f+':'+str(i)]=l
    if suffix=='.pdf':
        with fitz.open(stream=z.read(f),filetype='pdf') as pdf:
            docs[f]=[dict(page=p.number+1,chars=len(s),terms=[t for t in terms if t.casefold() in s.casefold()]) for p in pdf for s in [p.get_text()]]
    if suffix=='.zip':
        with zipfile.ZipFile(io.BytesIO(z.read(f))) as archive:
            assert archive.testzip() is None
            docs[f]={n: ('same' if n in z.namelist() and archive.read(n)==z.read(n) else 'other') for n in archive.namelist()}
dump('review.json',docs)
dump('trust.json',suspicious)
print('scan',suspicious)
print('pages',{f:len(v) for f,v in docs.items() if f.endswith('.pdf')})
print('files',count(Path(f).suffix for f in z.namelist() if not f.endswith('/')))
print('git',len(git('rev-list',base).splitlines()))
print('roles',count(r['role'] for r in csv.DictReader(open('audit_44/cores.tsv',encoding='utf8'),delimiter='\t')))
# Track earlier versions of each research file, including deleted texts.
history={}
for rev in git('rev-list','--reverse',base).decode().splitlines():
    for line in git('ls-tree','-rz',rev).split(b'\0'):
        if not line: continue
        meta,path=line.split(b'\t',1)
        f=path.decode()
        if Path(f).suffix.lower() not in ('.md','.tex','.lean','.py','.pdf'):continue
        sha=meta.split()[-1].decode()
        history.setdefault(sha,dict(first=rev,path=f))['last']=rev
batch=__import__('subprocess').check_output(['git','cat-file','--batch'],input=('\n'.join(history)+'\n').encode())
stream=io.BytesIO(batch)
for sha,r in history.items():
    header=stream.readline().split()
    assert header[0].decode()==sha
    body=stream.read(int(header[2]))
    assert stream.read(1)==b'\n'
    r['size']=len(body)
    if not body.startswith(b'%PDF'):
        txt=body.decode('utf8','replace')
        r['terms']={t:txt.casefold().count(t.casefold()) for t in terms if t.casefold() in txt.casefold()}
dump('versions.json',history)
print('versions',len(history))
