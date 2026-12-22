from pathlib import Path
import collections,json,csv,re,hashlib
assert __debug__
d=Path('v01')
def get(n):return json.loads(Path(n).read_text('utf8'))
def save(n,rows):
    with (d/n).open('w',encoding='utf8',newline='') as f:
        csv.writer(f,lineterminator='\n').writerows(rows)
decl={r['name']:r for r in get(d/'declarations.json')}
inv={r[2]:r for r in (l.split('\t',5) for l in (d/'inventory.tsv').read_text('utf8').splitlines())}
hist=get('audit_44/data/historical.json')
rows=[['ID','Quelle','Text','Name','Modul','Zeile','Axiome','Typ','Status']]
for i,h in hist.items():
    r=h['original']
    for n in r.get('lean',[]) or ['']:
        a=decl.get(n,{})
        rows.append([i,h['source'],r.get('claim',r.get('statement',r.get('source_row',''))),n,a.get('module',''),a.get('line',''),*([inv[n][3],inv[n][5]] if a else ['','']),'Typ zugeordnet' if a else 'Name offen' if n else 'ohne direkte Namensliste'])
save('zuordnung.csv',rows)
print(collections.Counter(r[-1] for r in rows[1:]))
basis=get(d/'pruefliste.json')
byhash=collections.defaultdict(list)
for r in basis:
    if r['Bereich']=='Basis':byhash[r['SHA256']].append(r['Pfad'])
s=[['Pfad','GitBlob','SHA256','Bereich','Bytegleich mit Basis']]
for r in basis:
    if r['Typ']=='.lean':s.append([r['Pfad'],r['GitBlob'],r['SHA256'],r['Bereich'],' '.join(byhash[r['SHA256']])])
save('leanversionen.csv',s)
print(collections.Counter((r[3],bool(r[-1])) for r in s[1:]))
items=[['Runde','Bereich','Pfad','SHA256','Prüfstatus']]
for i in list(range(1,52))+['M01','M02']:
    pat=re.compile(r'(?:runde|round|tools|audit)[ _-]*0*'+str(i)+r'(?!\d)' if type(i)==int else i,re.I)
    hits=[r for r in basis if r['Bereich'] in ('Basis','Lokal') and pat.search(r['Pfad'])]
    for r in hits:items.append([i,r['Bereich'],r['Pfad'],r['SHA256'],r['Status']])
    if not hits:items.append([i,'kein eindeutiger Dateiname','','',6])
save('runden.csv',items)
print([r[0] for r in items if r[-1]==6])
assert all(set(re.findall(r"[\w.]+",r[3]))<={'propext','Classical.choice','Quot.sound'} for r in inv.values())
