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
env=[s.split('\t') for s in read(base/'INVENTORY34.tsv').splitlines()]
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
for rnd in (32,33,34):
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
entries="""A envelope exactStep | Profil B am angenommenen Minimum und verschwindende Schrittfehler
D difference lattice | Gemeinsamer Fehler erzwingt die kgV-Differenz
B rounded boundLow boundHigh attain | Scharfes Maximum bei einseitigen Endgrenzen
B short77 grid77middle | Schnitt 77 mit reduzierten Endbedingungen
D lowerPath minimal | Minimalweg genau bei Erfüllbarkeit der Kette
B gridCost | Eine positive Komponente verbraucht eine Gitterstufe
B | Überlappende Pflichtgruppen durch duale Kosten begrenzen
B separate | Gewichtete Negativität verbietet gemeinsame Nichtnegativität
D | Gewicht existiert genau bei disjunkter konvexer Hülle und Orthant
B obstruction | Nichtnegative Mischung zweier Punkte verhindert ein Gewicht
B windowA | Gewicht (1,1) trennt Fenster 1313 in der angegebenen Box
B windowB projectB witnessesB twoBranches noWeightB | Diskrete Trennung in der Box 1221
B cycleB | Kein Cycle mit Minimum 16367, Budget 126 und sechs Kontexttiefen
B | Innere Bindung allein reicht in B nach beidseitiger Rundung
B shift shiftBox floorStable transferFloor | Translation bei stabilem Boden und festen Klassen
B | Fortsetzung mit zwei zufälligen Blockphasen und Restkorrektur
C | Beide Vorzeichenmechanismen trennen nach zwölf Startschritten
E | Ein einziges Gewicht genügt für jede diskrete Trennung (widerlegt)
E | Existenz unter wachsender Präfix- und Suffixprüfung (offen)"""
extra=[]
for i,line in enumerate(entries.splitlines(),1):
    head,claim=line.split(' | ')
    primary,*links=head.split()
    extra.append(dict(id=f'R34.{i:02}',primary=primary,claim=claim,
                      lean=['Collatz.R34.'+x for x in links]))
refs=[x for r in extra for x in r['lean']]
assert set(refs)=={s[2] for s in new} and len(refs)==len(new)
out=Path('research/round34/catalog.json')
if '--save' in sys.argv: out.write_text(json.dumps(extra,indent=2,ensure_ascii=False)+'\n',encoding='utf8')
assert json.loads(read(out))==extra
print('catalog',len(rows+extra),Counter(r['primary'] for r in rows+extra),
      'linked rows',sum(bool(r['lean']) for r in extra),'references',len(refs))
