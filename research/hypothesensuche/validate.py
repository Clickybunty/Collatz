"""Independent checks for the Batch 001 manifest and the example depths."""
from collections import Counter
import json
from pathlib import Path

here = Path(__file__).resolve().parent
def read(name):
    return json.loads((here / (name+'.json')).read_bytes())

if not __debug__:
    raise RuntimeError("Enable assertions")
candidates, results, kernel = map(read, ['candidates','results','kernel'])
assert candidates['batch']==results['batch']=='001'
assert candidates['seed']==results['seed']==301994190537
assert len(set(kernel['roots']))==102 and kernel['exit']==0
source=(here/'Batch001.lean').read_text('utf8')
seen=set()
counts=Counter()
prefixes=set()
for i,(c,r) in enumerate(zip(candidates['candidates'],results['results'],strict=True),1):
    assert all(r[k]==v for k,v in c.items())
    assert c['id']==c['family']+f'{i:03}'
    assert c['statement'] in source and c['statement'] not in seen
    seen.add(c['statement'])
    assert r['lean_root'] in kernel['roots']
    assert {'FORMAL BEWIESEN':'','FORMAL WIDERLEGT':'_refuted','OFFEN':'_barrier'}[r['status']]==r['lean_root'].split(c['id'])[1]
    counts[r['status']]+=1
    p=c['parameters']
    if c['family']=='B':
        continue
    a=p['depths']
    assert len(a)==26 and min(a)>0 and sum(a)==41
    sums=[sum(a[:j]) for j in range(27)]
    assert all(t<=i*301994//190537 for i,t in enumerate(sums))
    assert any(t!=i*301994//190537-int(0<i*301994%190537<20000) for i,t in enumerate(sums[:26]))
    assert sum(3**(25-i)*2**t for i,t in enumerate(sums[:-1]))==p['offset']
    x=p['residue']
    assert 0<x<2**42 and x not in prefixes
    prefixes.add(x)
    for d in a:
        x,rem=divmod(3*x+1,2**d)
        assert rem==0 and x%2==1
    if 'witness' in p:
        assert p['witness']==[p['residue'],x]
assert len(seen)==100 and len(prefixes)==64 and counts==Counter(results['counts'])
print('100 unique propositions, 64 distinct residues and exact paths, 102 Nanoda roots OK')
print(counts)
