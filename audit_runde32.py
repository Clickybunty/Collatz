"""Source counts and comparison with Lean's imported environment."""
import re
from collections import Counter
from pathlib import Path
import subprocess

base=Path('formal/lean')
read=lambda p:p.read_text(encoding='utf-8-sig')
files=sorted((base/'CollatzFormal').glob('*.lean'))+[base/'CollatzFormal.lean']
audits=sorted(base.glob('Audit*.lean'))
allfiles=files+audits+[base/'Inventory32.lean']
env=[s.split('\t') for s in read(base/'INVENTORY32.tsv').splitlines()]
allowed={'propext','Classical.choice','Quot.sound'}
for module,kind,name,ax,uses in env:
    if kind=='axiom' or set(re.findall(r'[\w.]+',ax))-allowed:
        raise ValueError((module,name,ax))
print('environment',Counter(s[1] for s in env),len(set(s[0] for s in env)))
names=set()
counts=Counter()
private=0
for f in files:
    mod='.'.join(f.relative_to(base).with_suffix('').parts)
    t=read(f)
    for visibility,kind,name in re.findall(
            r'^(?:(private|noncomputable) )?(theorem|lemma|def|structure|inductive|abbrev) ([^\s(:{]+)',t,re.M):
        counts[kind]+=1
        if kind in ('theorem','lemma'):
            private+=visibility=='private'
            candidates=[s[2] for s in env if s[0]==mod and s[1]=='thm'
                        and s[2].endswith('.'+name) and (s[2].startswith('_private')==(visibility=='private'))]
            if len(candidates)!=1:
                raise ValueError((mod,name,candidates))
            names.add(candidates[0])
print('declarations',counts,private,len(names))
print('axioms',Counter(s[3] for s in env if s[2] in names))
for ff in (files,allfiles):
    lines=[line for f in ff for line in read(f).splitlines()]
    print('files lines nonempty',len(ff),len(lines),sum(bool(s.strip()) for s in lines))
audit=set(re.findall(r'^#print axioms ([\w.\u0080-\uffff\']+)', '\n'.join(map(read,audits)),re.M))
print('audit names, matched, unmatched',len(audit),len(audit&names),sorted(audit-names)[:8])
r32=[s for s in env if s[2] in names and s[2].startswith('Collatz.R32.')]
for _,_,name,ax,_ in r32:
    statement = f"'{name}' depends on axioms: {ax[1:]}" if ax!='#[]' else f"'{name}' does not depend on any axioms"
    if name not in audit or statement not in read(base/'AXIOMS32.txt'):
        raise ValueError(name)
print('R32 checked',len(r32))
catalog=read(Path('COLLATZ_BEDINGUNGSKATALOG.md'))
rows=re.findall(r'^\| ([A-Z]?\d\d) · ([^|]+)',catalog,re.M)
tags=[s.split('·')[-1].strip().split('/') for _,s in rows]
print('catalog',len(rows),len(set(i for i,_ in rows)),Counter(t for group in tags for t in group))
baseline='a6dd4d70840e37376488176885b168b48c665bda'
md=subprocess.check_output(['git','ls-tree','-r','--name-only',baseline]).decode().splitlines()
print('baseline markdown',sum(f.endswith('.md') for f in md))
print('current inventory by language',Counter(Path(f).suffix for f in md).most_common(10))

prior=read(Path('COLLATZ_KATALOG_AUDIT_RUNDE_12.md'))
group={}
for section in re.split(r'^## ',prior,flags=re.M):
    if re.match('[ABCDE] – ',section):
        for key in re.findall(r'^\| ([A-Z]?\d\d) · ',section,re.M):
            group[key]=section[0]
print('reviewed classes',Counter(group.values()))
out=Path('research/round32')
out.mkdir(parents=True,exist_ok=True)
with (out/'catalog.tsv').open('w',encoding='utf-8',newline='') as outp:
    print('ID','domain_and_tags','audit12','references_in_derivation',sep='\t',file=outp)
    for code,tag in rows:
        line=next(l for l in catalog.splitlines() if l.startswith('| '+code+' · '))
        deriv=re.split(r' \| ',line)[2]
        refs=sorted(set(re.findall(r'(?<![\w.])[A-Z]\d\d\b',deriv))&dict(rows).keys()-{code})
        print(code,tag.strip(),group.get(code,'-'),','.join(refs) or '-',sep='\t',file=outp)
print('catalog status',len(group),len(rows)-len(group))
print('complete Lean imports',len({s[0] for s in env})==len(files))
