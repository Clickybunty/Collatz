from pathlib import Path
import subprocess as sp,io,zipfile,hashlib,sys,json,re
assert __debug__ and sys.argv[1] in ('build','check')
z=Path('COLLATZ_V01_DOKUMENTATION.zip')
sha=lambda b:hashlib.sha256(b).hexdigest()
paths=sp.check_output(['git','ls-files','--','v01','COLLATZ_V01_*.md','UEBERGABE_AN_CHATGPT_V01.md']).decode().splitlines()
paths=[n for n in paths if n!='v01/AUSLIEFERUNG.md']
raw=io.BytesIO(sp.check_output(['git','cat-file','--batch'],input=''.join('HEAD:'+n+'\n' for n in paths).encode()))
data={}
for n in paths:
    oid,kind,size=raw.readline().split()
    assert kind==b'blob'
    data[n]=raw.read(int(size))
    assert raw.read(1)==b'\n'
def read(s):return data[s].decode('utf-8-sig')
docs=re.findall(r'^\d\d\. (\S+\.md)$',read('COLLATZ_V01_PRUEFAUFTRAG.md'),re.M)
assert len(docs)==30 and all(n in data for n in docs)
assert len(re.findall(r'^\d\d\. ',read('COLLATZ_V01_ENTSCHEIDUNGSFRAGEN.md'),re.M))==42
for name,count in [('full',1000),('local',27),('bridges',3)]:
    r=json.loads(read('v01/'+name+'.json'))
    assert len(set(r['roots']))==count and r['positive'][0]==0 and r['negative'][0]!=0 and 'propext' in r['negative'][1]
for n in ('bedingungen','befunde','pruefliste','historisch'):
    rows=json.loads(read('v01/'+n+'.json'))
    if n=='bedingungen':assert all(len(r)>=20 for r in rows)
    print(n,len(rows))
data['INHALT.md']=('# V01 · Teilrevision\n\n'+'\n'.join(f'{i}. [{n}]({n})' for i,n in enumerate(docs,1))+'\n\nWeitere Berichte, Daten und Skripte siehe SHA256SUMS und v01/REPRODUKTION.md.\n').encode()
data['SHA256SUMS']=''.join(sha(b)+'  '+n+'\n' for n,b in sorted(data.items())).encode()
if sys.argv[1]=='build':
    with zipfile.ZipFile(z,'w') as f:
        for n,b in sorted(data.items()):f.writestr(zipfile.ZipInfo(n,(2026,12,22,0,0,0)),b,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
    z.with_suffix('.zip.sha256').write_bytes((sha(z.read_bytes())+'  '+z.name+'\n').encode())
with zipfile.ZipFile(z) as f:
    assert f.testzip() is None and sorted(data)==sorted(f.namelist())
    for n,b in data.items():assert f.read(n)==b,n
    for line in f.read('SHA256SUMS').decode().splitlines():
        h,n=line.split('  ',1)
        assert sha(f.read(n))==h
assert z.with_suffix('.zip.sha256').read_text().split()[0]==sha(z.read_bytes())
print('OK',len(data),z.stat().st_size,sha(z.read_bytes()))
