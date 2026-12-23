from verify import val, gcd, write

X = (1, 1, 3)
assert __debug__
for m in range(1, 257):
    B,D = val(X*m+(2,))
    assert 5*B-19*D == -14*32**m
    assert gcd(B,D) == (7 if m%6==3 else 1)
    assert 7*D >= gcd(B,D)*32**m
    B,D = val(X*m+(1,2,2))
    assert gcd(B,D) == (5 if m%5==3 else 1)
    B,D = val((1,)+(2,)*m)
    assert B-D == 2*3**m
    if m>=5:
        assert B%D == 2*3**m
for n in (5,9,13):
    m=(2**n-2)//5
    w=X*m+(2,)
    starts=set()
    a=0
    for d in w:
        starts.add(a)
        a+=d
    assert a==2**n and gcd(*val(w))==1
    assert not any(all((j+i*a//4)%a in starts for i in range(4)) for j in starts)
import json
from pathlib import Path
cuts=singles=0
for row in json.loads((Path(__file__).with_name('words.json')).read_text()):
    if not row['positive'] or not any(b>row['D'] for b in row['tops']):
        continue
    w=row['w']
    i=w.index(1)
    w=w[i:]+w[:i]
    for j in range(1,len(w)):
        C,H=val(w[:j])
        E,J=val(w[j:])
        K=H*E-J*C
        assert K==row['tops'][i]-row['tops'][(i+j)%len(w)]
        assert abs(K)>=2*row['g']
        if j==1:
            assert gcd(K,row['D'])==row['g']
            singles+=1
        cuts+=1
assert singles==7363
write("extra.json",dict(m=[1,256],families=3,quarter_checks=[5,9,13],cuts=cuts,singles=singles))
