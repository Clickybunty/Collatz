from pathlib import Path
import subprocess as sp,io,zipfile,hashlib,sys,json,re
assert __debug__ and sys.argv[1] in ('build','check')
z=Path('COLLATZ_S01_DOKUMENTATION.zip')
sha=lambda b:hashlib.sha256(b).hexdigest()
paths=sp.check_output(['git','ls-files','--','s01','COLLATZ_S01_*.md','UEBERGABE_AN_CHATGPT_S01.md']).decode().splitlines()
paths=[n for n in paths if n!='s01/AUSLIEFERUNG.md']
raw=io.BytesIO(sp.check_output(['git','cat-file','--batch'],input=''.join('HEAD:'+n+'\n' for n in paths).encode()))
data={}
for n in paths:
    oid,kind,size=raw.readline().split()
    assert kind==b'blob'
    data[n]=raw.read(int(size))
    assert raw.read(1)==b'\n'
def read(s):return data[s].decode('utf-8-sig')
docs=re.findall(r'^\d\d\. (\S+\.md)$',read('COLLATZ_S01_FORSCHUNGSAUFTRAG.md'),re.M)
assert len(docs)==28 and all(n in data for n in docs)
assert len(re.findall(r'^\d\d\. ',read('COLLATZ_S01_ENTSCHEIDUNGSFRAGEN.md'),re.M))==40
import csv
sys.set_int_max_str_digits(0)
def report(name):return json.loads(read('s01/'+name+'.json'))
k=report('kernel')
assert k['positive'][0]==0 and k['negative'][0]!=0 and 'propext' in k['negative'][1]
assert len(k['roots'])==27 and len(report('build')['modules'])==108
assert len(report('words'))==7716 and report('extra')['cuts']==55781
assert [x['min_floor_gap'] for x in report('large')]==[15249,15249,11802]
assert len(list(csv.DictReader(io.StringIO(read('s01/transfer.csv')))))==586
for lang in ('DE','EN'):
    assert data['s01/'+lang+'.pdf'].startswith(b'%PDF')
    assert read('s01/'+lang+'.tex')
data['INHALT.md']=('# S01 · Sonderuntersuchung\n\n'+'\n'.join(f'{i}. [{n}]({n})' for i,n in enumerate(docs,1))+'\n\nWeitere Berichte, Daten und Skripte siehe SHA256SUMS und s01/REPRODUKTION.md.\n').encode()
data['SHA256SUMS']=''.join(sha(b)+'  '+n+'\n' for n,b in sorted(data.items())).encode()
if sys.argv[1]=='build':
    with zipfile.ZipFile(z,'w') as f:
        for n,b in sorted(data.items()):f.writestr(zipfile.ZipInfo(n,(2026,12,23,0,0,0)),b,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
    z.with_suffix('.zip.sha256').write_bytes((sha(z.read_bytes())+'  '+z.name+'\n').encode())
with zipfile.ZipFile(z) as f:
    assert f.testzip() is None and sorted(data)==sorted(f.namelist())
    for n,b in data.items():assert f.read(n)==b,n
    for line in f.read('SHA256SUMS').decode().splitlines():
        h,n=line.split('  ',1)
        assert sha(f.read(n))==h
assert z.with_suffix('.zip.sha256').read_text().split()[0]==sha(z.read_bytes())
print('OK',len(data),z.stat().st_size,sha(z.read_bytes()))
