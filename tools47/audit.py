"""Check agreement of declaration inventory, both kernel exports, sources and reports."""
from pathlib import Path
import json,re
assert __debug__
p=Path('research/round47')
def data(n):return json.loads((p/(n+'.json')).read_text())
b=data('build')
assert len(set(b['modules']))==len(b['modules'])==96
for f in b['modules']:
    t=Path('formal/lean',f).read_text(encoding='utf8')
    if f.endswith('47.lean'):
        assert not re.search(r'\b(sorry|sorryAx|admit|axiom|native_decide)\b',t)
names={x['name'] for x in data('declarations') if x['module'].endswith('47') and x['kind']=='theorem'}
roots=set()
for key in ['kernel','full']:
    a=data(key)
    assert a['positive'][0]==0 and a['negative'][0]!=0 and 'propext' in a['negative'][1]
    assert set(a['config']['permitted_axioms'])=={'propext','Quot.sound','Classical.choice'}
    roots.update(a['roots'])
    print(key,len(a['roots']))
assert roots==names
log=(p/'axioms.txt').read_text(encoding='utf8')
assert all("'"+n+"'" in log for n in names)
print('covered',len(names))
n=data('coverage')['exclusive']
assert n==data('windows')['paired']==1008755705
assert (3*n+1)**63069<2**99962*n**63069 and 3**31867>2**50508
assert 31867*75235-47468*50508==47468*99962-63069*75235==1
assert 79335*20863>357*4625740
assert all(x['E']==227 and x['r']==0 for x in data('models'))
assert [len(x) for x in data('returns')]==[2,17,21]
