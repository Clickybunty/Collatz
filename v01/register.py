from catalog import *
sources=[]
bib=''
for i,f in enumerate(['COLLATZ_RUNDE44_LITERATUR.bib','methodM01/literature.bib','methodM02/sources.bib','research/round45/package/article/references.bib']):
    bib+=re.sub(r'(@\w+\s*\{)([^,]+),',lambda m:m[1]+'B'+str(i)+'_'+m[2]+',',read(f))+'\n'
for i,r in enumerate(json.loads(read(d/'external.json'))):
    url='https://github.com/'+r['repo']+'/blob/'+r['pin']+'/'+r['path']
    bib+='@misc{Code'+str(i)+', title={{'+r['repo'].replace('_',r'\_')+' / '+r['path'].replace('_',r'\_')+'}}, url={'+url+'}, note={Snapshot '+r['pin']+'}}\n'
    sources.append(dict(Quelle=url,Status='Dateiabgleich',Vergleich='SHA-256 gleich' if r[r['pin']]==r['HEAD'] and r['pin']!='HEAD' else 'separat prüfen',Kategorie='Quellennachweis',Priorität='offen'))
bib+='@misc{ReedV01,title={'+json.loads(read(d/'zenodo.json'))['title']+'},author={Jonathan Reed},year={2026},url={https://zenodo.org/records/18601487},note={v1.0}}\n'
write(d/'literatur.bib',bib)
for r in csv.DictReader(read('audit_44/literature.tsv').splitlines(),delimiter='\t'):
    sources.append(dict(Quelle=r['url'],Status='R44 übernommen',Vergleich=r['comparison'],Kategorie=r['id'],Priorität='kein neuer Nachweis'))
for l in read(d/'beitraege.txt').splitlines():
    a,b,c,e=l.split('|')
    sources.append(dict(Quelle=a,Status=b,Vergleich=c,Kategorie=e,Priorität='international offen'))
data('quellen',sources)
err=[]
for l in read(d/'befunde.txt').splitlines():
    err.append(dict(zip('ID Grad Runde Ort Original Problem Grund Gegenprobe Folge Korrektur Fassung Status Risiko'.split(),l.split('|'),strict=True)))
data('befunde',err)
write('COLLATZ_V01_FEHLERREGISTER.md','# Befunde und Prüfhinweise\n\nV01-01 prüft eine Frage des Auftrags. Sie war kein publizierter Projektsatz. V01-04 ist ein versionsgebundener Quellenbefund. Die Schwere bezeichnet den Effekt im jeweiligen Bezugsobjekt.\n\n'+md(err))
check=[]
for r in csv.DictReader(read(d/'inventory.csv').splitlines()):
    f=r['Pfad']
    r['Zusatz']=''
    if r['Bereich']=='Basis':
        if f in json.loads(read(d/'replay.json')) or f[:-3] in json.loads(read(d/'extra.json')) and f.endswith('.py'):r['Zusatz']='Laufprotokoll replay/extra beachten'
        if f.startswith('formal/lean/') and f[len('formal/lean/'):] in json.loads(read(d/'build.json'))['modules']:r['Zusatz']='Lean Neuaufbau'
        if f in {r['Herkunft'] for r in rows}|{'COLLATZ_RUNDE32_P9_EXTERNE_LEAN_ANALYSE.md','COLLATZ_EXTERNE_LEAN_FORSCHUNG.md','COLLATZ_M02_EULER_FUNKTION.md','COLLATZ_M02_ALGEBRAISCHE_UNABHAENGIGKEIT.md','COLLATZ_RUNDE47_GEGENMODELLE.md','COLLATZ_RUNDE51_MINDESTSTREUUNG.md','formal/lean/CollatzFormal/Definitions.lean','formal/lean/CollatzFormal/Interval47.lean','tools51/small.py','README.md','27JanuarCollatzSchrankeDe.TeX','27JanuarCollatzSchrankeEn.TeX','27JanuarCollatzSchrankeDe.pdf','27JanuarCollatzSchrankeEn.pdf','COLLATZ_NEUE_VORAUSSETZUNGEN_RUNDE_9.md','COLLATZ_BEDINGUNGSKATALOG.md','COLLATZ_RUNDE42_EINMUENDUNGSLEMMA.md','COLLATZ_RUNDE43_EINMUENDUNG.md','COLLATZ_M02_MATHEMATISCHE_VERWANDTSCHAFTEN.md'}:
            r['Status']=2
            r['Zusatz']+=' Ausgewählte Aussagen im Bericht rekonstruiert'
    check.append(r)
data('pruefliste',check)
print(len(sources),len(err),collections.Counter(x['Status'] for x in check))
