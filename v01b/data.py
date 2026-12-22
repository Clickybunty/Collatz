from pathlib import Path
import json,csv,hashlib,collections,re,subprocess as sp
assert __debug__
d=Path('v01b')
ref='aca0f6f8d3976022718cdce90e73bce41e4c0e1b'
old='5305b9055f345f2b9fb880378f03127bccf4a887'
def read(p):return Path(p).read_text('utf-8-sig')
def csvrows(p):return list(csv.DictReader(open(p,encoding='utf-8-sig',newline='')))
def dump(n,rows):
 (d/(n+'.json')).write_text(json.dumps(rows,ensure_ascii=False,indent=1)+'\n','utf8',newline='\n')
 if isinstance(rows,list):
    with open(d/(n+'.csv'),'w',encoding='utf8',newline='') as f:
        c=csv.DictWriter(f,fieldnames=rows[0],lineterminator='\n')
        c.writeheader();c.writerows(rows)
def sha(b):return hashlib.sha256(b).hexdigest()
prior={}
for p in [*Path('v01').glob('*'),*Path('.').glob('COLLATZ_V01_*.md'),Path('UEBERGABE_AN_CHATGPT_V01.md')]:
 if not p.is_file():continue
 s=read(p)
 size=len(csvrows(p)) if p.suffix=='.csv' else len(json.loads(s)) if p.suffix=='.json' else len(s.splitlines())
 prior[p.as_posix()]=[sha(p.read_bytes()),size]
dump('eingang',prior)
items=json.loads(read('v01/pruefliste.json'))
files={r['Pfad']:r for r in items if r['Bereich']=='Basis'}
inv={r[2]:r for r in (l.split('\t',5) for l in read('v01/inventory.tsv').splitlines())}
ns={r['name']:r for r in json.loads(read('v01/declarations.json'))}
edges=collections.defaultdict(set)
for x in csv.DictReader(open('v01/lean.tsv',encoding='utf8'),delimiter='\t'):edges[x['Nutzer']].add(x['Referenz'])
def closure(n):
 seen=set();todo=[n]
 while todo:
    m=todo.pop()
    if m not in seen:
        seen.add(m);todo.extend(edges[m]-seen)
 return seen
def path(m):return 'formal/lean/'+m.replace('.','/')+'.lean'
def source(r):
 p=path(r['module'])
 line=r['line']-1
 s=read(p).splitlines()
 assert r['name'].split('.')[-1] in s[line],(r,s[line])
 block=[]
 for l in s[line:]:
    block.append(l)
    if ':=' in l:break
 return '\n'.join(block)
ratings={}
for p in sorted(d.glob('ratings*.txt')):
 for l in read(p).splitlines():
    ran,o,v,t=l.split(' ',3)
    ab=list(map(int,ran.split('-')))
    for i in range(ab[0],ab[-1]+1):
        assert i not in ratings
        ratings[i]=(f'O{int(o):02}','L'+v,t)
assert set(ratings)==set(range(1,323))
links=[]
for i,r in enumerate([a for a in csvrows('v01/zuordnung.csv') if a['Name']],1):
 n=r['Name'];m=ns[n];p=path(m['module'])
 assert inv[n][5]==r['Typ'] and m['line']==int(r['Zeile'])
 o,v,t=ratings[i]
 if 126<=i<=158:
    score=int(r['Typ'].split('=')[-1])
    assert score>0 and n.endswith('drift'+str(i-126))
    t=f'Zeile {i-126}, Score {score}. '+t
 deps=closure(n)-{n}
 defs=sorted(k for k in deps if k in ns and ns[k]['kind'] not in ['theorem','lemma'])
 links.append(dict(PrüfID=f'L{i:03}',**r,Objekt=o,Klasse=v,Grund=t,Datei=p,SHA=files[p]['SHA256'],Signatur=source(m),Direkt=' '.join(sorted(edges[n])),Definitionen=' '.join(defs),TransitivanVon=len(deps)))
dump('semantik',links)
print(collections.Counter(r['Klasse'] for r in links))
decs=[]
for n,m in ns.items():
 if m['kind'] not in ('lemma','theorem'):continue
 a=inv[n]
 decs.append(dict(Name=n,Datei=path(m['module']),Zeile=m['line'],Typ=a[5],Axiome=a[3],Direkt=' '.join(sorted(edges[n])),Referenz=next((x['PrüfID'] for x in links if x['Name']==n),'')))
dump('saetze',decs)
print(len(decs),len(links))
