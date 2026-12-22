from pathlib import Path
import csv,json,re,glob,collections,itertools
assert __debug__
d=Path('v01')
def write(name,s):Path(name).write_text(s,encoding='utf8',newline='\n')
def data(name,rows):
    write(d/(name+'.json'),json.dumps(rows,ensure_ascii=False,indent=1)+'\n')
    with (d/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
        c=csv.DictWriter(f,fieldnames=rows[0],lineterminator='\n')
        c.writeheader()
        c.writerows(rows)
def read(p):return Path(p).read_text(encoding='utf-8-sig')
def md(rows):
    def row(r):return '| '+' | '.join(str(v).replace('|','&#124;').replace('\n',' ') for v in r)+' |\n'
    return row(rows[0])+row(['---']*len(rows[0]))+''.join(row(r.values()) for r in rows)
history=[]
for key,r in json.loads(read('audit_44/data/historical.json')).items():
    history.append(dict(ID='Alt-'+key,Quelle=r['source'],Text=json.dumps(r['original'],ensure_ascii=False),Status='3'))
for i,r in enumerate(csv.DictReader(read('audit_44/cores.tsv').splitlines(),delimiter='\t'),2):
    history.append(dict(ID='Kern-'+r['id'],Quelle='audit_44/cores.tsv:'+str(i),Text=json.dumps(r,ensure_ascii=False),Status='3'))
for p in sorted(glob.glob('COLLATZ*BEDINGUNGSKATALOG*.md')+['COLLATZ_M02_FORSCHUNGSARCHITEKTUR.md']):
    if 'V01' in p:continue
    for i,line in enumerate(read(p).splitlines(),1):
        if line.startswith(('|','* ','- ')) and not line.startswith(('|-','|ID','|Kennung')):
            history.append(dict(ID='Fund-'+str(len(history)+1),Quelle=p+':'+str(i),Text=line,Status='3'))
data('historisch',history)
rows=[]
for i,line in enumerate(read(d/'kern.txt').splitlines(),1):
    obj,a,scope,proof,src,dep,limit,lean,gain=line.split('|')
    file,ln=src.split(':')
    assert int(ln)<=len(read(file).splitlines()),file
    rows.append(dict(ID='V'+str(i),Aussage=a,Erklärung=gain,Definitionsbereich=scope,Objekt=obj,Voraussetzungen=scope,Quantor='für jede Instanz im Bereich',Rolle='notwendig' if obj!='O' else 'Äquivalenz',Geltung='unter der angegebenen Prämisse',Beweis=proof,Herkunft=file,Runde=re.sub(r'COLLATZ_|\.md','',file).split('_')[0],Fundstelle=src,Abhängigkeiten=dep,Grenze=limit,Lean=lean,Numerik='test.py' if i in (1,2,3,7,8,9,10) else 'siehe Prüfprotokolle, kein numerischer Beweis allein',Literatur='Literaturvergleich, keine Priorität beansprucht',Eigenständigkeit='Folge' if dep!='-' else 'Grundlage',Gewinn=gain))
data('bedingungen',rows)
write('COLLATZ_V01_BEDINGUNGSKATALOG.md','# V01 · Rekonstruierter Kern\n\nObjekte gemäß Definitionsregister. D bezeichnet stets eine primitive positive Zusatzperiode am Minimum N. Für Größen des Bandmodells gelten die Definitionen in RUNDE47_ZERLEGUNG. Beweisverweise und Grenzen sind Teil der Einträge. Die drei Formate enthalten dieselben Felder. [Historische Rohzeilen](v01/historisch.csv) sind gesonderte Prüfaufträge, auch bei gleicher Notation. Ihre Zahl ist keine Satzanzahl.\n\n'+md(rows))
edges=[]
for r in rows:
    for s in r['Abhängigkeiten'].split(','):
        if s!='-':
            assert int(s)<int(r['ID'][1:])
            edges.append(('V'+s,r['ID']))
write(d/'graph.dot','digraph V01 {\n'+''.join(' '+r['ID']+';\n' for r in rows)+''.join(' '+x+' -> '+y+';\n' for x,y in edges)+'}\n')
inv=[l.split('\t',5) for l in read(d/'inventory.tsv').splitlines()]
names={r[2] for r in inv}
links={(r[2],s.partition(':')[2]) for r in inv for s in r[4].split('|') if s.partition(':')[2] in names}
write(d/'lean.tsv','Nutzer\tReferenz\n'+''.join(x+'\t'+y+'\n' for x,y in sorted(links)))
decl=json.loads(read(d/'declarations.json'))
ts={r['name'] for r in decl if r['kind'] in ('theorem','lemma')}
print(len(history),len(rows),len(names),len(links),len(ts),len({r[5] for r in inv if r[2] in ts}))
# Independent finite comparison universe. X and Y are lists of equal mass.
models=json.loads(read('research/round51/models.json'))
from math import prod
from collections import Counter
cases=[(n,r['X'],r['Y']) for n,r in models.items()]+[('fix',[1],[1]),('swap',[5,7],[7,5]),('sum',[5,11],[7,9]),('dup',[5,5],[5,5]),('gap',[3],[5])]
def mask(x,y):
    return dict(Produkt=prod(x)==prod(y),Summe=sum(x)==sum(y),Quadrat=sum(t*t for t in x)==sum(t*t for t in y),Mod5=Counter(t%5 for t in x)==Counter(t%5 for t in y),Permutation=sorted(x)==sorted(y),Frei=all(t%3 for t in x),Injektiv=len(set(y))==len(y),Zusatz=min(x)>1)
m={n:mask(x,y) for n,x,y in cases}
data('ausschluss',[dict(Modell=n,X=x,Y=y,**m[n]) for n,x,y in cases])
def matrix(key,f):
    data(key,[{'Test':a,**{b:f(a,b) for b in m['fix']}} for a in m['fix']])
matrix('vertraeglichkeit',lambda a,b:','.join(n for n,v in m.items() if v[a] and v[b]) or '?')
matrix('redundanz',lambda a,b:'ja' if a==b or (a=='Permutation' and b in ('Produkt','Summe','Quadrat','Mod5')) else next((n for n,v in m.items() if v[a] and not v[b]),'?'))

