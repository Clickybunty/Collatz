"""Source counts and comparison with Lean's imported environment."""
import re
from collections import Counter
from pathlib import Path
import subprocess

base=Path('formal/lean')
read=lambda p:p.read_text(encoding='utf-8-sig')
files=sorted((base/'CollatzFormal').glob('*.lean'))+[base/'CollatzFormal.lean']
audits=sorted(base.glob('Audit*.lean'))
allfiles=files+audits+[base/'Inventory32.lean',base/'Inventory35.lean']
env=[s.split('\t') for s in read(base/'INVENTORY37.tsv').splitlines()]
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
import json
import csv
if not __debug__: raise RuntimeError("Enable assertions")
assert len(names)==counts['theorem']+counts['lemma']
assert len(names-audit)==private and len(set(s[0] for s in env))==len(files)
for rnd in (32,33,34,35,36,37):
    log=read(base/f'AXIOMS{rnd}.txt')
    new=[s for s in env if s[2] in names and s[2].startswith(f'Collatz.R{rnd}.')]
    for _,_,name,ax,_ in new:
        statement = f"'{name}' depends on axioms: {ax[1:]}" if ax!='#[]' else f"'{name}' does not depend on any axioms"
        assert name in audit and statement in log,name
    print('checked',rnd,len(new))


import json
rows=json.loads(read(Path('research/round37/catalog.json')))
links=[x for r in rows for x in r['lean']]
assert len(rows)==len(set(r['id'] for r in rows))
assert len(links)==len(new) and set(links)=={s[2] for s in new}
print("catalog",len(rows),Counter(r['primary'] for r in rows))
