"""Integer certificates. Run from repository root without -O."""
from pathlib import Path
import json,itertools,collections
from cells import out,coeff,trace
assert __debug__
def descent(n):
    x=n
    for j in range(1,501):
        x=3*x+1
        x//=x&-x
        if x<n:return j
    raise AssertionError(n)
H=4000000
steps=max(map(descent,range(3,H,4)))
a,b,c,h=1054,665,11025,6956
assert 3**b>2**a and b*c-a*h==1 and (3*H+1)**h<2**c*H**h
assert 21**b*(3*H+1)**(b*(b-1))<20**b*2**(47+a*(b-1))*H**(b*(b-1))
from fractions import Fraction as F
rate=8-5*F(c,h)-F(47,b)
t,w=F(1001042869,1000000000),F(10001,10000)
assert 1<t and t**665<2 and F(3*H+1,H)**665<2**1054*w
assert w*(1-t**-665)/(1-1/t)<480
print(steps,rate,rate*(b+h),flush=True)
J=206178386
power=3**20000
for k in range(20001,31202):
    power*=3
    assert 3*J*power < (3*J-k)*(1<<power.bit_length())
assert rate*31202>140
assert 20*3**(53*24)>21*2**(84*24)
assert 60001**200<2**317*20000**200
for i in range(1,8):
    assert 21*21001**i<20*2**((3**i).bit_length())*7000**i
    assert 20*3**i>21*2**((3**i).bit_length()-1)
Z=json.loads((out/'Z.json').read_text())
gaps=[y-x for x,y in zip(Z,Z[1:]+[Z[0]+12288])]
assert [x for x,g in zip(Z,gaps) if g==108]==[2543,9775]
def ok(d,s):
    return 20*3**d<21*2**s and 21*60001**d>=20*20000**d*2**s
assert [q for q in range(5) if ok(48+5*q,76+8*q)]==[1]
assert not ok(34,54) and not ok(46,73)
assert 3**306<2**485 and (60001**306>=20000**306*2**485)
def runs(w='',hist=()):
    yield w
    for sym,d,s in [('A',12,19),('B',17,27)]:
        new=[(d,s)]+[(d+i,s+j) for i,j in hist]
        if all(ok(*v) for v in new):yield from runs(w+sym,new)
paths=list(runs())
print(max(paths,key=len))
profiles={}
for j in range(7,10):
    data=json.loads((out/f'F{j}.json').read_text())
    ts=data['profiles']
    big=set(max(ts,key=len))
    stats=collections.Counter()
    for w,(xs,i) in data['words'].items():
        if not ts[i]:continue
        loss=set()
        if not w.startswith('1'*(j-5)):loss.update(range(60,3**j,81))
        if j==9 and w.startswith('12'):
            for r in (45,159,330):loss.update(range(r,3**j,729))
        assert big-set(ts[i])==loss and not set(ts[i])-big
        stats['three']+=len(xs)*sum(t%3==0 for t in ts[i])
        stats[w[:2]]+=len(xs)*len(ts[i])
    profiles[j]=stats
# All near maximal final depths. Retain the first genuine segment for each type.
witnesses=[]
for d,s in [(12,19),(17,27)]:
    for delta in range(3):
        count=0;good=0
        for places in itertools.combinations_with_replacement(range(d-1),delta):
            word=[1+places.count(i) for i in range(d-1)]+[s-d+1-delta]
            _,B=coeff(word)
            M=3**d
            r=B*pow(2**s,-1,M)%M
            count+=1
            if r%3==0:continue
            for z in range(r,r+M*60,M):
                if z<H or z%12288 not in Z:continue
                y=(2**s*z-B)//M
                if y%12288 not in Z or y<H:continue
                N=min(y,z)
                if 20*max(y,z)>21*N:continue
                assert trace(y,d)==tuple(word)
                states=[y]
                for i in word:states.append((3*states[-1]+1)>>i)
                if not all(20*x>21*N for x in states[1:-1]):continue
                assert states[-1]==z and len(set(states))==len(states)
                if not good:witnesses.append(dict(d=d,delta=delta,word=word,states=states))
                good+=1
                break
        print(d,delta,count,good)
result=dict(H=H,steps=steps,fractions=[a,b,c,h],rate=str(rate),gaps=collections.Counter(gaps),profiles=profiles,
    prefixes=paths,witnesses=witnesses)
(out/'bounds.json').write_text(json.dumps(result,indent=1)+'\n')
