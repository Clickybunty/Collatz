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
env=[s.split('\t') for s in read(base/'INVENTORY35.tsv').splitlines()]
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
for rnd in (32,33,34,35):
    log=read(base/f'AXIOMS{rnd}.txt')
    new=[s for s in env if s[2] in names and s[2].startswith(f'Collatz.R{rnd}.')]
    for _,_,name,ax,_ in new:
        statement = f"'{name}' depends on axioms: {ax[1:]}" if ax!='#[]' else f"'{name}' does not depend on any axioms"
        assert name in audit and statement in log,name
    print('checked',rnd,len(new))

import sys
old=Path('research/round33')
rows=[r for group in ('legacy','core','survey') for r in json.loads(read(old/(group+'.json')))]
assert len(rows)==200
rows+=json.loads(read(Path('research/round34/catalog.json')))
assert len(rows)==219
spec="""B gridPoint late sharpLate | Späte Nullwege im alten Profil unter homogener Mindestlage
B distinctSlope | Ausschluss endlich vieler Kollisionen durch zusätzliche Gitterpunkte
A anchor | Neu verankerte Produkthüllen zwischen beliebigen Stellen
B window20A window20B noWeight20B | Gemischte Vorzeichentrennungen in beiden Typen
C | Altes und verankertes Profil an demselben Wort
B commonStrip stripStable | Unbeschränkt wachsende h mit beiden Trennungsarten
D dustRatio | Umrechnung der positiven Asymmetrien
A dust dustSum | Gewichteter Rückgang auf Cycle
B noCyclicPotential | Strikt fallendes periodisches Potential unmöglich
A rankSum | Rangsumme für primitive ungerade Zustände
A | Mindestmasse durch dreierfreie und hohe Ränge
A | Strikte Jensen-Grenze und Varianzterm
B assignmentDual dual79 | Injektive Zuordnung und duale Obergrenze
D cycleMass | Globale erste Momentenidentität
D thread pathBalance asymm | Gewichtete Teilbilanz mit Rand und Fehler
D zeroTrap | Nullsumme nichtnegativer Fehler erzwingt Exaktheit
B strict35 gap35 pairGap | Strikte und diskrete Kapazitätstrennung am gemeinsamen Fenster
C | Globales Moment und lokaler Konflikt am selben Wort
D scaleStep shiftOperator cDifference | Skalierung und Fortpflanzung bei festem c
B localFive | Lokale Restklasse erzwingt Zuschlag mindestens fünf
E | Globaler Momententest genügt für alle lokalen Teilbilanzen (widerlegt)
B | Für jedes genügend große h beide L4-Typen mit wachsender exakter Reserve
E | Ausschluss über alle verbleibenden Wortklassen durch gemeinsame Teilmomente (offen)"""
extra=[]
for j,line in enumerate(spec.splitlines(),1):
    head,claim=line.split(' | ')
    primary,*links=head.split()
    extra.append(dict(id=f'R35.{j:02}',primary=primary,claim=claim,
                      lean=['Collatz.R35.'+v for v in links]))
refs=[x for r in extra for x in r['lean']]
assert set(refs)=={s[2] for s in new} and len(refs)==len(new)
out=Path('research/round35')
def check(file,obj):
    if '--save' in sys.argv:file.write_text(json.dumps(obj,indent=1,ensure_ascii=False)+'\n',encoding='utf8')
    assert json.loads(read(file))==obj
check(out/'catalog.json',extra)
print('catalog',len(rows+extra),Counter(r['primary'] for r in rows+extra))
graph=[s.split('\t') for s in read(base/'GRAPH35.tsv').splitlines()]
assert [r[:4] for r in graph]==[r[:4] for r in env]
edges={n:set(filter(None,u[2:-1].split(', '))) for _,_,n,_,u in graph}
assert set.union(*edges.values())<=set(edges)
def reachable(n):
    seen=set()
    todo=[n]
    while todo:
        j=todo.pop()
        if j in seen:continue
        seen.add(j)
        todo.extend(edges[j]-seen)
    return seen-{n}
assert 'Collatz.R35.pathBalance' in reachable('Collatz.R35.cycleMass')
assert 'Collatz.R34.windowB' in reachable('Collatz.R34.cycleB')
oldnames=names-{s[2] for s in new}
assert len(oldnames)==488 and not any(reachable(n)&set(refs) for n in oldnames)
deps={n:sorted(reachable(n)&names) for n in sorted(names)}
check(out/'dependencies.json',deps)
print('edges',sum(map(len,edges.values())),sum(map(len,deps.values())))
print('Cycle reaches',sum('Collatz.Cycle' in reachable(n) for n in oldnames),
      sum('Collatz.Cycle' in reachable(n) for n in names))
print('cycleMass',deps['Collatz.R35.cycleMass'])
