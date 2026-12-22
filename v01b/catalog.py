from data import *
file='COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md'
rows={}
for i,l in enumerate(read(file).splitlines(),1):
 if l.startswith('| ') and ' · ' in l and not l.startswith('| ID'):
    a=l.split('|')
    rows[a[1].split()[0]]=dict(Quelle=file,Zeile=i,Alt=a[1].strip(),Aussage=a[2].strip(),Vorarbeit=a[3].strip(),Prüfbereich=a[4].strip())
early=[]
for l in read(d/'early.txt').splitlines():
 n,o,b,t=l.split(' ',3)
 early.append(dict(ID='Alt-'+n,Objekt=f'O{int(o):02}',Kategorie='B'+b,**rows[n],V01B=t))
assert len(rows)==len(early)==len({r['ID'] for r in early})==101
dump('frueh',early)
merged=[]
def record(n,o,b,s,f,t):
 merged.append(dict(ID=n,Objekt=o,Kategorie=b,Aussage=s,Quelle=f,Einordnung=t))
for r in early:record(r['ID'],r['Objekt'],r['Kategorie'],r['Aussage'],file+':'+str(r['Zeile']),r['V01B'])
for r,(o,b) in zip(json.loads(read('v01/bedingungen.json')),[(20,1),(14,6),(10,12),(6,1),(8,1),(4,1),(14,6),(15,5),(14,6),(9,1),(4,1),(4,5),(9,1),(11,12),(10,12),(4,2),(4,2),(4,2),(4,2),(4,5),(4,1),(4,1),(19,7),(9,5),(9,5),(4,2),(4,2)],strict=True):
 record(r['ID'],f'O{o:02}',f'B{b}',r['Aussage'],r['Fundstelle'],r['Voraussetzungen']+' / '+r['Beweis']+' / '+r['Grenze'])
for r in links:
 b='B6' if r['Klasse']=='L8' else {'O04':'B2','O13':'B13','O19':'B7','O21':'B12'}.get(r['Objekt'],'B14')
 i=int(r['PrüfID'][1:])
 if r['Objekt']=='O04' and r['Klasse']!='L8':
    b='B'+str({22:3,61:4,73:4,99:4,105:4,111:5,125:4,166:2,167:2,184:2,187:4,286:2,2:5,71:6,96:6,120:6}.get(i,1))
 record(r['PrüfID'],r['Objekt'],b,r['Typ'],r['Datei']+':'+str(r['Zeile']),r['Grund'])
dump('bedingungen',merged)
print('Alt',collections.Counter(x['Kategorie'] for x in early))
print('gesamt',collections.Counter(x['Kategorie'] for x in merged))
topics=['harmonisch|harmonic','verallgemeinerte harmon|generalized harmonic','kehrwert|reciprocal','summierbar|summab','gewichtete.*harmon|weighted harmonic','Euler.Maclaurin','verdichtungssatz|condensation test','abelsche|partial summation|partielle summation','Dirichlet.reih|Dirichlet series','majoris|majoriz','schur.konv|schur.conv','hardy.ungleich|hardy.s inequality','hölder|hoelder','tauber']
patterns=['0[,.]00418|0\\{,\\}00418','3\\s*\\^\\s*\\{?53\\b|3⁵³','Induktionsschritt|inductive step','∀.*∃|∃.*∀|gleichmäßige.*(Zeit|Schranke)|uniform.*(time|bound)','3∤|dreierfrei|durch drei|multiple of three','4N|4\\*N|4 N']
hits=[]
for f,v in files.items():
 if v['Typ'] not in ('.md','.tex','.lean','.py','.bib','.txt') or not Path(f).is_file():continue
 s=read(f)
 for j,rx in enumerate(topics+patterns):
    if not re.search(rx,s,re.I):continue
    for i,l in enumerate(s.splitlines(),1):
        m=re.search(rx,l,re.I)
        if m:hits.append(dict(Bereich='M'+str(j+1) if j<len(topics) else 'V'+str(j-len(topics)+1),Datei=f,Zeile=i,Text=l[max(0,m.start()-55):m.end()+95]))
dump('fundstellen',hits)
print(collections.Counter(r['Bereich'] for r in hits))
for i in range(14):
 t=next((x for x in hits if x['Bereich']=='M'+str(i+1) and 'AUFTRAG' not in x['Datei']),None)
 if t:print(i+1,t['Datei'],t['Zeile'])
