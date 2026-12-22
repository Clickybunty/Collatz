from data import *
import io
rows=[]
def add(i,k,p,h,s,a,b,c,g,l,t):
 rows.append(dict(ID=i,Art=k,Quelle=p,Version=h,SHA256=s,Aussage=a,Status=b,Methode=c,Ergebnis=g,Abhängigkeiten=l,Rest=t))
def load(f):return json.loads(read(f+'.json'))
runs={}
for p,r in load('v01/replay').items():runs[p]=('V01',r['exit'])
for p,r in load('v01/extra').items():
 if p+'.py' in files:runs[p+'.py']=('V01 extra',r[0])
for f in ['replay','retry','extended','rest','long']:
 for p,r in load('v01b/'+f).items():runs[p]=(f,r['exit'])
runs['tools51/verify.py']=('Direktlauf R51, siehe numerische Revision',0)
if (d/'package45.json').exists():runs['tools45/recheck.py']=('package45',0)
runs['pruefe_numerische_integritaet.py']=('negative --examples',0)
runs['research/round45/package/control.py']=('control45',0)
assert all((d/f).exists() for f in ('negative.txt','control45.txt','verify51.txt'))
print(collections.Counter(v for v in runs.values()))
for i,r in enumerate(items,1):
 p=r['Pfad'];k=r['Bereich']
 a=r['Typ'];m=r['Test'];b='teilweise' if r['Status']==2 else 'automatisch';g=r['Zusatz'] or 'Inventar V01'
 if k=='Basis' and p in runs:
    mode,code=runs[p];m+=' / '+mode;g+=' / Exit '+str(code)
    if code not in (0,None):b='Lauf offen'
 if k=='Basis' and p=='COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md':b='teilweise';g+=' / 101 Registerzeilen'
 if k=='Basis' and p=='filtered_collatz_results.csv':b='teilweise';g+=' / controls.json'
 add(f'F{i:04}',k,p,r['GitBlob'] or old,r['SHA256'],a+' / Inhalt der Datei',b,m,g,'v01/pruefliste.json','Einzelaussagen und Beweisgrundlagen abgleichen')
for r in links:
 add(r['PrüfID'],'Zuordnung',r['Datei'],old,r['SHA'],r['Text'],'eingeordnet','Typ gegen Kurztext',r['Klasse']+' '+r['Grund'],r['ID']+' '+r['Name'],'Gesamtbeweis im Kontext prüfen')
extra=[
 'L8 Rückzug eines halboffenen Intervalls unter Pattern. Bei b=0 und i>0 erzwingt die Untergrenze n≤z. Nat-Subtraktion bei b<i ist abgeschnitten.',
 'L8 Bei 3^R∣n−1 liefert c=b−i≤R die Teilbarkeit des Versatzes. copyBack widerspricht z<n. Die Eigenschaft ist erst mit starts verfügbar.',
 'L1 starts und blocked liefern je u≥2,I,R,L ein eigenes n>L mit beiden Bewertungen. Keine universelle Wahl von n.',
 'L1 u=2. Negation von Window wird für alle drei beschränkten Zeugen entfaltet. I=R=0 zugelassen.',
 'L1 F und G total auf zwei natürlichen Parametern. Einsetzen bei (2,0) liefert ein festes Fenster vor Wahl von n.',
 'L1 Spezialfall F=u+C und G=r+C. Eine von n beliebig abhängige Wahl von C ist nicht ausgeschlossen.']
additional=[]
for line in read(d/'more.txt').splitlines():
 n,o,b,t=line.split(' ',3)
 i=len(extra)+1
 r=decs[i-1]
 assert r['Name'].split('.')[-1]==n and not r['Referenz']
 extra.append(o+' '+t)
 additional.append(dict(ID=f'T{i:04}',Objekt=o,Kategorie=b,Aussage=r['Typ'],Quelle=r['Datei']+':'+str(r['Zeile']),Einordnung=t))
specific={}
for line in read(d/'priority.txt').splitlines():
 i,n,o,b,t=line.split(' ',4)
 i=int(i)
 assert decs[i-1]['Name'].split('.')[-1]==n
 specific[i]=(o,b,t)
for j in range(64):
 r=decs[811+j]
 assert r['Typ']==f'Collatz.R47.chunk 14 {j} = true' and r['Name'].endswith('batch'+str(j))
 specific[812+j]=('O19','B6',f'L8 Block {j} deckt {j*16384}≤r<{(j+1)*16384} ab. Test 4r+3 vor Schritt 330.')
for i,(o,b,t) in sorted(specific.items()):
 r=decs[i-1]
 if r['Referenz']:assert 45<=i<=50
 additional.append(dict(ID=f'T{i:04}',Objekt=o,Kategorie=b,Aussage=r['Typ'],Quelle=r['Datei']+':'+str(r['Zeile']),Einordnung=t))
dump('nachtrag',additional)
for i,r in enumerate(decs,1):
 p=r['Datei'];l=r['Referenz'];z=extra[i-1] if i<=len(extra) else l+' '+' '.join(specific[i]) if i in specific else l
 if i<=6:assert r['Name'].split('.')[-1]==['alignment','blocked','obstruction','fixedPair','noFunctions','noAdaptive'][i-1] and not l
 add(f'T{i:04}','Satz',p,old,files[p]['SHA256'],r['Name']+' '+r['Typ'],'teilweise' if z else 'automatisch','Typ und Axiome'+(' / R45 O14' if i<=6 else ' / R49 Anchor' if i<=8 else ' / R51 Balance' if i<=22 else ' / Balances' if i<=25 else ' / BalanceTest' if i<=34 else ' / Band46' if i<=40 else ' / Band48' if i<=44 else ' / Detailprüfung' if i in specific else ''),z or r['Axiome'],r['Direkt'],'Beweisumfeld prüfen' if z else 'Prosa und Objekt einzeln zuordnen')
for r in load('v01b/frueh'):
 p=r['Quelle']
 add(r['ID'],'Altkatalog',p,old,files[p]['SHA256'],r['Aussage'],'eingeordnet','Rekonstruktion',r['V01B'],r['Vorarbeit'],'Teilaussagen in anderen Fassungen verfolgen')
for k,f in [('Kern','bedingungen'),('Historischer Text','historisch')]:
 p='v01/'+f+'.json';h=sha(sp.check_output(['git','show',ref+':'+p]))
 for j,r in enumerate(load('v01/'+f),1):
    add(r['ID'] if k=='Kern' else f'H{j:04}',k,p,ref,h,r.get('Text',r.get('Aussage')),'übernommen','V01 Register',r.get('Beweis',r['ID']),r.get('Quelle',r.get('Fundstelle')),'Unterbehauptungen trennen und mit Original vergleichen')
commits=list(dict.fromkeys(x['Commit'] for x in csvrows('v01/versions.csv')))
raw=io.BytesIO(sp.check_output(['git','cat-file','--batch'],input=('\n'.join(commits)+'\n').encode()))
for j,h in enumerate(commits,1):
 oid,k,n=raw.readline().split();assert oid.decode()==h and k==b'commit'
 b=raw.read(int(n));assert raw.read(1)==b'\n'
 add(f'C{j:03}','Commit','v01/versions.csv',h,sha(b),'Änderung der Forschungsfassung','automatisch','Git-Objekt',b.split(b'\n\n',1)[1].decode('utf8','replace').splitlines()[0],'Diff zur Vorgängerversion','Semantische Änderungen isolieren')
assert len(rows)==len(set(r['ID'] for r in rows))
dump('pruefliste',rows)
print(len(rows),collections.Counter((r['Art'],r['Status']) for r in rows))
print([(r['ID'],r['Quelle']) for r in rows if r['Status']=='Lauf offen'])
print('Python',sum(r['Typ']=='.py' for r in files.values()))
