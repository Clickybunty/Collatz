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
env=[s.split('\t') for s in read(base/'INVENTORY33.tsv').splitlines()]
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
for rnd in (32,33):
    log=read(base/f'AXIOMS{rnd}.txt')
    new=[s for s in env if s[2] in names and s[2].startswith(f'Collatz.R{rnd}.')]
    for _,_,name,ax,_ in new:
        statement = f"'{name}' depends on axioms: {ax[1:]}" if ax!='#[]' else f"'{name}' does not depend on any axioms"
        assert name in audit and statement in log,name
    print('checked',rnd,len(new))
out=Path('research/round33')
core=json.loads(read(out/'core.json'))
ids={r['id'] for r in core}
for r in core:
    assert set(r['dependencies']+r['synergies'])<=ids
    lean=r['lean_reference']
    if lean and '.' not in lean:
        assert 'Collatz.R33.'+lean in names
# Class, primary subject and qualification of Q through T
review="""A9 Paartypen, ganze Periode
A10 nur tatsächlich wiederholte Paare, alle drei Spannen
A2 zwei gleichzeitig geltende Höhenbedingungen
A9 Zählung, negative Untergrenzen ggf. leer
A4 beide logarithmischen Quotienten mit positiver Spannweite
A4 endliche Talmasse, Familienfolge getrennt
A8 gleicher Teiler an komplementären Schnitten
B2 strikte enge Höhenannahme erforderlich
A9 Anstiegsblock aus Tiefen-ggT, kein umgekehrter P10-Schluss
A10 innere Schwellen, kein Endpunkt
D11 endliche Hebung, kein unbegrenzter Vertreter
D11 Nennerformel für Abstand, inklusive Kürzung
A11 rational N≥7, für Zusatzzyklen automatisch, q=1 dann trivial als Nenner
B11 binär und k>4
A10 R14 §R05, gerichtete (1,2)-Startpaare über denselben Schnitt mit Nenner q, N≥7
A4 rationale Breite mit Nennerfaktor
B4 Folge wachsender k, keine Einzelwortbehauptung
B5 enge Höhenannahme wie Q08
B4 enge Perioden, impliziter Exponent
B8 Rang zwei vorausgesetzt, ggT einschließlich Periodenzeile
D11 normierte Abstände für beide vorhandenen Blocktypen
A10 N≥7, markierte Querungen, keine Gleichsetzung verschiedener Maxima
B8 geeigneter Flankenweg, j=0 ohne Ausschluss
A4 Übergangsentropie der ganzen Periode
A10 nur Teilmengen ab zwei Stellen, gleiche lokale Daten
B4 enge Periode, Grenzwert nur für Folgen
B4 Bereich des Entropieausdrucks strikt nach oben
B4 Familie mit wachsendem Minimum oder wachsender Länge
A2 universelle positive Konstante, spätere Verschärfung R19
A4 b positiv, dieselbe Zustandsgruppe und rückwärtige Fenster
A10 maximal belegte Schwellen, keine beliebige Schwelle
D11 volle Nennererkennung pro Anstieg, keine unabhängige Hürde
D11 zwei Extremabstände gemeinsam
B11 N≥7 und Erkennung unvollständig
B4 T01 und k>J notwendig""".splitlines()
rows=list(csv.DictReader(read(Path('research/round32/catalog.tsv')).splitlines(),delimiter='\t'))
source=read(Path('COLLATZ_BEDINGUNGSKATALOG.md')).splitlines()
codes=[r['ID'] for r in rows if r['audit12']=='-']
assert len(review)==len(codes)==35 and codes==[c+str(i+1).zfill(2) for c,n in zip('QRST',[10,9,7,9]) for i in range(n)]
groups=dict(zip('ABCDEFGHIJKLMNOP',[2,2,10,9,9,3,6,4,8,10,5,10,10,12,12,12]))
for row in rows:
    id=row['ID']
    row['source_row']=next(l for l in source if l.startswith('| '+id+' · '))
    if id in codes:
        info,note=review[codes.index(id)].split(' ',1)
        cl,group=info[0],int(info[1:])
    else:
        cl,group,note=row['audit12'],groups.get(id[0],1),'Audit Runde 12, dortige Einschränkungen beachten'
    row.update(primary=cl,topic=group,qualification=note)
assert len(rows)==len(set(r['ID'] for r in rows))==156
print('legacy',Counter(r['primary'] for r in rows))
print('core',Counter(r['primary'] for r in core))
print('combined',Counter(r['primary'] for r in rows+core))
def save(name,data):
    p=out/name
    if '--save' in __import__('sys').argv:
        p.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    assert json.loads(read(p))==data
save('legacy.json',rows)
survey=[]
for n,note in enumerate("""relative Extremgrenze, T03
enge Höhen, 4779 mod 5184 nur unter Vorbedingung
universelle Verstärkung von c um Faktor 336555
Nullstellen und Kongruenzen, Endlichkeit bedeutet keine Leerheit
Äquivalenzkriterium für Ausnahmen, ungeeignet als unabhängige Annahme
Hebungen, endliche Vertreter nicht beliebig lange identisch
Zählung verschiedener Zustände, Flucht getrennt
freie endliche Verkettungen haben Vertreter
Modellalphabet 1 und 12, kein allgemeines Bahnverbot
direkte 4N-Nähe bei festem k
Fensterkorrektur über rationale Rotation, alle Perioden
Blocklängen und E08, Zusatzannahmen erhalten
mindestens drei Extremtreffer mit j=0
gemeinsame Läufe und Budgetgrenzen
Potentiale, Dimension und E3
Startteiler und partielle Schließung""".splitlines(),17):
    fn=f'UEBERGABE_AN_CHATGPT_RUNDE_{n}.md'
    assert Path(fn).is_file()
    survey.append(dict(round=n,source=fn,focus=note,remaining="Einzelsätze außerhalb der verknüpften IDs"))
representatives="""A2 M>(2+c)N mit der in R17 formalisierten positiven Konstante
B5 4M<9N+5 impliziert M-2N=4779 mod 5184 und N≥19963
A2 M>(2+336555c)N für erste U-Rückkehr mit Länge >1, c wie R17
A6 Am Minimum endet die klassische Periode mit 4N,2N,N und 3y+1=2^a N für a≥2
D4 Konvergenz eines positiven ungeraden n genau bei A_k(n)>k log2(10/3)+log2(n) für mindestens ein k≥1
D5 Die positiven ungeraden Realisierungen eines endlichen Tiefenworts mit Summe S sind eine Klasse modulo 2^(S+1)
D4 Keine positive Flucht genau wenn für jeden positiven ungeraden Start irgendwann 2^A_k>3^k bei k≥1
D9 Jede freie endliche Verkettung positiver Tiefenblöcke hat positive ungerade Vertreter (Folge des R22-Kriteriums)
B9 Für unbeschränkte positive Bahn hat die Tiefenkomplexität liminf p(l)/l≥1/(log2(3)-1)
B6 Für festes k gilt |3U^k(N)+1-4N|≥max(0,min(bN,eN-C)) mit Parametern nach R26
A4 Für teilerfremde p,q mit q>0 gilt die Fensterkorrektur A_k/k-α≤Σ c(N 2^max(0,j/q-R))/q über 0≤j<q mit R wie R27
B9 Bei Blockzerlegung mit konstantem positiven Budget H und 3^l<2^H für jede Blocklänge ist Blockwiederholung ausgeschlossen
A10 Mindestens drei Extremtreffer einschließlich j=0 nach Definition R29
B10 1111212232 erfordert bei Verschiebung 2 gemeinsame Breite ≥88
B12 Für (12113)^(n-1)12115 ab n=301 bestehen beide E3-Einzelmodelle, gemeinsame Dreiecke scheitern
B12 Für W200 bei N=4991 hat die lokale Dreieckskette 100 Belegungen, mit 7 und 23 keine""".splitlines()
for r,info in zip(survey,representatives,strict=True):
    label,claim=info.split(' ',1)
    r.update(id='SURVEY'+str(r['round']),primary=label[0],topic=int(label[1:]),claim=claim)
save('survey.json',survey)
print('all rows',Counter(r['primary'] for r in rows+core+survey))
print('core rule links',sum(len(r['dependencies']) for r in core))
