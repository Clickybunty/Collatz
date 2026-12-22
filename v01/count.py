"""R51: independently count last-slot calls by intervals, without importing small.py."""
from math import isqrt
import json
from pathlib import Path
assert __debug__
def upto(n):
    return 2*(n//6)+(n%6>=1)+(n%6>=5)
def count(p,q,x,r):
    if p<=q:return 0,0
    if r==2:
        # 9(p-q)y^2 - 6qy - q <= 0
        hi=(q+isqrt(p*q))//(3*(p-q))
        assert q*(3*hi+1)**2>=p*(3*hi)**2
        assert q*(3*hi+4)**2<p*(3*hi+3)**2
        lo=max(x,q//(3*(p-q))+1)
        return max(0,upto(hi)-upto(x-1)),max(0,upto(hi)-upto(lo-1))
    total=passed=0
    while q*(3*x+1)**r>=p*(3*x)**r:
        if x%3:
            a,b=count(3*x*p,(3*x+1)*q,x+2,r-1)
            total+=a
            passed+=b
        x+=2
    return total,passed
t,p=count(256,243,5,5)
assert p==json.loads(Path('research/round51/small.json').read_text())['(5, 8)']['count'][-1]
print(t,p,t-p)
Path('v01/count.json').write_text(json.dumps(dict(calls=t,afterFilter=p,rejected=t-p)))
