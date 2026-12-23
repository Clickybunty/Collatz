from pathlib import Path
import json,csv,re
rows=[]
for f in ['bedingungen','nachtrag']:
 for x in json.loads(Path('v01b/'+f+'.json').read_text('utf8')):
    n=x['ID'];c=x['Kategorie'];t=x['Aussage']+' '+x['Einordnung']
    if n.startswith('V'):
        code='EL EL L CE CE CE DEK EFK DIE K ABF ABK L L L ABC ABD AB ABF ABF E ABE L K K CD CDE'.split()[int(n[1:])-1];why='Kern V01'
    elif n.startswith('Alt-'):
        code=dict(zip('0ABCDEFGHIJOKLM','CDEK CE CE CE BC ABCD DE ABEF ABF CD CE L CE DE CD'.split()))[n[4]]
        code={'Alt-G03':'EFK','Alt-G10':'K','Alt-J01':'K','Alt-E08':'ABDEJ'}.get(n,code)
        why='Altgruppe '+n[4]
    else:
        why='Typindex'
        code=''.join(m for m,p in zip('ABCDEFGHI',[r'\.k\b|\bk\b|Länge',r'total |budgetAt|Quote|\.S |excess',r'\.a |Tiefe|\.v |Wort|Bewertung',r'Präfix|Fenster|\.S |Mask',r'\.x |\.B |Zähler|Minimum|Höhe|Boden',r'\.d\b|\.D |Potenzvergleich','gcd|ggT',r'\.q\b|Nenner','Rest.*[Zz]ähler']) if re.search(p,t)) or 'L'
    if c=='B5' and 'K' not in code:code+='K'
    if int(c[1:])>=6 and 'L' not in code:code+='L'
    rows.append(dict(ID=n,Objekt=x['Objekt'],Quelle=x['Quelle'],Rolle=c,Index=code,Basis=why,Reichweite=x['Einordnung']))
assert len(rows)==len({r['ID'] for r in rows})==586
with open('s01/transfer.csv','w',encoding='utf8',newline='') as f:
 w=csv.DictWriter(f,fieldnames=rows[0],lineterminator='\n');w.writeheader();w.writerows(rows)
