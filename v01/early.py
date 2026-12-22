from pathlib import Path
import json,pymupdf,hashlib
assert __debug__
out={}
for f in sorted(Path('.').glob('27*.pdf')):
    with pymupdf.open(f) as doc:
        out[str(f)]={'sha':hashlib.sha256(f.read_bytes()).hexdigest(),'pages':len(doc),'hits':{}}
        for i,page in enumerate(doc,1):
            t=''.join(page.get_text().lower().split()).replace(',','.')
            terms=[s for s in ['0.00418','induktionsschritt','inductionstep','universalkonvergenz','universalconvergence','universellenkonvergenz','∃k'] if s in t]
            if terms:out[str(f)]['hits'][i]=terms
j,p=665,1053
m=2**(p-j)
t=pow(3**j,-1,m)
assert 2*2**p<3**j and 1000*3**j<2002*2**p
for i in [0,1,100]:
    n=2**j*(t+i*m)-1
    x=n
    for b in range(p):
        assert x%2==int(b<j)
        if x%2:x=3*x+1
        x//=2
    assert x*m==3**j*(t+i*m)-1
    assert 0<1000*(x-2*n)<2*n
out['word']=[j,p-j]
out['t']=t
print(out)
Path('v01/early.json').write_text(json.dumps(out,indent=2))
