"""Exact integer and rational controls. Run from repository root with Python 3."""
from fractions import Fraction as R
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Enable assertions")
out = Path("research/round40")
out.mkdir(exist_ok=True)

def step(x):
    y = 3*x+1
    a = (y & -y).bit_length()-1
    return y >> a, a

def drop(n):
    x = n
    for j in range(1, 2001):
        x, _ = step(x)
        if x < n:
            return j
    raise RuntimeError(n)

def check(n):
    k = drop(n)
    x = n
    q = R(1)
    F = R(0)
    A = L = B = 0
    low = None
    for j in range(1,k+1):
        y,a = step(x)
        assert y%2 and (y<<a)==3*x+1 and x>=n
        L = 4*L+((x-1)<<A)
        B = 3*B+(1<<A)
        A += a
        d = R(x-1,3*x)
        F += d
        q *= 1-R(3,4)*d
        assert F>=j*R(n-1,3*n)
        assert 4**j*n*q == y<<A == 4**j*n-L == 3**j*n+B
        assert abs(R(n,y)-1)>=R(2,y)
        if j<k:
            low = min(low or y,y)
        x=y
    assert x<n
    return dict(n=n,S=k,K=10*n.bit_length()+1,end=x,innerMin=low,mod3=n%3,A=A)

# Selected A060412 starts. Recompute the first drop in U steps.
starts=[27,31,7279,63728127,217740015,1200991791,1827397567,2788008987,
        12235060455,898696369947,2081751768559,13179928405231,31835572457967,
        70665924117439,739448869367967,1008932249296231,118303688851791519,
        180352746940718527,1236472189813512351,2602714556700227743]
rows = [check(n) for n in starts]
best, champions = R(0), []
for n in range(3,1000000,2):
    t = R(drop(n),10*n.bit_length()+1)
    if t>best:
        champions = [n]
        best=t
    elif t==best:
        champions.append(n)
assert champions==[27] and best==R(37,51)
print(best,champions,[r['n'] for r in rows if r['S']>=r['K']])
target = 1008932249296231
assert drop(target)==559 and target%12==7
assert step(5380971996246565)==(target,4)
# Every fitting total exponent must be at least bit_length(3**k).
power=1
for length in range(1,8*559):
    power*=3
    assert 10000*((1<<power.bit_length())-power) >= power
assert R(8*559,3*target-8*559)<R(1,10000)
for x,p in [(2267,5),(3455,7),(755,11)]:
    y,a=step(x)
    assert a==1 and x%108==107
    assert (y-13)%(385//p)==0 and (y-13)%p

def boxes(t):
    c=json.loads(Path("research/round39/collision.json").read_text())
    w,n=c["w"],c["n"]
    k=len(w)
    h=k//8
    q=k-h
    T=[R(1)]
    for a in w:
        T.append(T[-1]*R(3,2**a))
    beta=1+R(1,3*n)
    ans=[]
    for i in range(h+1,q):
        P=c["path"][h]*T[i]/T[h]
        W=c["tail"][0]*T[i]/T[q]
        l=max(n+2,n*T[i],P,W/beta**(q-i))
        u=min(n*T[i]*beta**i,P*beta**(i-h),W)
        m=2**(w[i]+1)
        z=(2**w[i]-1)*pow(3,-1,m)%m
        r=0
        for a in w[i-t:i]:
            r=(3*r+1)*pow(2**a,-1,3**t)%3**t
        z+=m*((r-z)*pow(m,-1,3**t)%3**t)
        m*=3**t
        first=z-((z-l)//m)*m
        count=max(0,1+(u-first)//m)
        if count:
            assert l<=first<=u and first-m<l and first+m*count>u
            assert step(first)[1]==w[i] and first%3**t==r
        ans.append(dict(i=i,lo=-(-l//1),hi=u//1,first=first,stride=m,count=count))
    return ans

data={t:boxes(t) for t in (1,3,4)}
for t,b in data.items():
    print(t, next((r for r in b if not r['count']),None), next((r for r in b if r['count']>1),None))
(out/"checks.json").write_text(json.dumps(dict(records=rows,maximum=str(best),starts=champions,
    count=499999,boxes=data),indent=1)+"\n")
