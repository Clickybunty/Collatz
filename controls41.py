"""Additional independent finite controls. Read previous results without rewriting them."""
from research41 import affine,step,first,checks,middle,out,Path,json,Counter
checks()
def previous(j,file):
    return json.loads(Path(f'research/round{j}/{file}.json').read_text())
p=previous(37,'pilot')
assert p['29']['survivors']==[[103,46]] and p['29']['gap']==1
assert p['46']['survivors']==[[31,73],[47,73],[91,73]] and len(p['46']['rest'])>0
assert len(previous(39,'history'))==33 and len(previous(39,'cores'))==17
assert previous(39,'cores')['9'][1]==[229,841]
c=previous(39,'collision')
w=c['w']
assert len(w)==306 and sum(w)==485 and all(2**sum(w[:i])<3**i for i in range(1,306))
assert 2**485>3**306 and Counter(w[38:-38])=={1:125,2:105}
x=7279
for a in w[:38]:
    x,t=step(x)
    assert a==t
assert x==17063
z=13340496662713
for a in w[-38:]:
    z,t=step(z)
    assert a==t
assert z==7279 and middle()['firstFailure']==8
assert first(1008932249296231)==(559,1004771328803533,886)
assert step(19*1)[0]!=31
assert [3*x+5 for x in [19,31,49]]==[62,98,152]
assert 2**2>3 and 2<3 and 2**3>3
for q,p in [(12,19),(53,84),(306,485),(665,1054),(15601,24727)]:
    assert 2*abs(3**q-2**p)*q<min(3**q,2**p)
def delta(xs,m):
    return sum(step(x)[0]**m-x**m for x in xs)
assert delta([7,17],1)==0 and delta([7,17],2)==-48
assert all(delta([7,7,13],m)==0 for m in [1,2])
for m in range(4,201):
    h=m//4
    low=affine([1]*m+[2]*m)[0]
    T=low+6**(h+1)
    assert low<T<low+2**m*3**(m-1)<=affine([2]*m+[1]*m)[0]
    M=2**(3*m)
    x=((M-T)*pow(3**(2*m),-1,2*M))%(2*M)
    if x%3==0:
        x+=2*M
    y,r=divmod(3**(2*m)*x+T,M)
    assert not r and y%2 and y%3
    for _ in range(h):
        x,a=step(x)
        assert a==1
        y,r=divmod(4*y-1,3)
        assert not r and y%2 and y%3
print("R41 controls OK")
