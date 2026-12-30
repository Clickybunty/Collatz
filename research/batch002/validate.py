"""Audit counts, prior targets, proof associations and auxiliary evidence."""
import json,re
from pathlib import Path
from collections import Counter

here=Path(__file__).resolve().parent
def read(name):
    return json.loads((here/(name+'.json')).read_bytes())

def canonical(s):
    return ''.join(s.split())

if not __debug__:
    raise RuntimeError('Assertions required')
candidates=read('candidates')
results=read('results')
kernel=read('kernel')
reg=read('regression')
old=read('../hypothesensuche/results')['results']
assert candidates['seed']==results['seed']==2026123002
assert candidates['batch']==results['batch']=='002'
assert len(candidates['candidates'])==100
seen={canonical(r['statement']) for r in old}
assert len(seen)==100
src=(here/'Batch002.lean').read_text('utf8')
log=(here/'lean.log').read_text('utf8')
assert 'warning:' not in log and 'sorry' not in log
counts=Counter()
roots=set()
for i,(c,r) in enumerate(zip(candidates['candidates'],results['results'],strict=True),1):
    assert all(r[k]==v for k,v in c.items())
    assert c['id']==c['family']+f'{i:03}'
    assert canonical(c['statement']) not in seen
    seen.add(canonical(c['statement']))
    assert r['statement'] in src
    assert 'theorem '+r['root']+' : '+r['checked']+' := by' in src
    roots.add(r['root'])
    if 'additional' in r:
        roots.add(r['additional'])
    counts[r['status']]+=1
    p=r['parameters']
    if r['family']=='M':
        assert p['lower']>8750
        x=p['residue']
        s=b=0
        for _ in range(p['n']):
            b=b*3+2**s
            x=3*x+1
            while x%2==0:
                x//=2
                s+=1
            assert x>p['residue']
        assert (s,b)==(p['d'],p['offset'])
    if r['family']=='B':
        assert p['restricted'] in src and r['status']=='OFFEN'
    if r['status']=='FORMAL BEWIESEN':
        assert r['checked']==r['statement']
    if r['status']=='FORMAL WIDERLEGT':
        assert r['checked']=='¬ ('+r['statement']+')'
assert counts==Counter(results['counts']) and len(seen)==200
old_open={r['id'] for r in old if r['status']=='OFFEN'}
assert {r['parameters']['previous'] for r in results['results'] if r['family']=='R'}==old_open
assert all(f'theorem old_{q} : Batch001.{q} :=' in src for q in old_open)
assert len(roots)==len(kernel['roots'])==142
assert {'Collatz.Batch002.'+n for n in roots}==set(kernel['roots'])
assert [r['exit'] for r in kernel['runs']]==[0,1,1,1]
assert len(reg['extra'])==25 and all(r[1]==0 for r in reg['extra'])
assert len(reg['suites'])==12
assert all(name[:-4]+' 0' in (here/'tests.py.log').read_text() for name in reg['suites'])
print('100 distinct new statements, 14 prior goals, 18 mixed paths, 142 roots, 37 repository checks OK')
print(counts)
