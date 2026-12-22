from data import *
import io,zipfile
a=csvrows('v01/leanversionen.csv')
groups=collections.defaultdict(list)
for r in a:groups[r['SHA256']].append(r)
out=[]
for h,group in groups.items():
 r=min(group,key=lambda x:(x['Bereich']=='Lokal',x['Pfad'].count('!')))
 p,*rest=r['Pfad'].split('!')
 b=Path(p).read_bytes() if r['Bereich']=='Lokal' else sp.check_output(['git','cat-file','blob',r['GitBlob']])
 for part in rest:
    with zipfile.ZipFile(io.BytesIO(b)) as z:b=z.read(part)
 assert sha(b)==h,r
 s=b.decode('utf-8-sig').replace('\r\n','\n')
 out.append(dict(SHA256=h,LF=sha(s.encode()),Anzahl=len(group),Quelle=r['Pfad'],Imports=' | '.join(re.findall('^import (.*)',s,re.M)),Umfang=' '.join(sorted(set(x['Bereich'] for x in group)))))
dump('gruppen',out)
print(len(a),len(out),len(set(x['LF'] for x in out)))
