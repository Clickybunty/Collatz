"""Exact controls for first coefficient cuts. Run from repository root."""
from fractions import Fraction as F
import json
from pathlib import Path
from collections import Counter
if not __debug__:
    raise RuntimeError("Enable assertions")
out=Path("research/round41")
out.mkdir(exist_ok=True)

def step(x):
    y=3*x+1
    a=(y&-y).bit_length()-1
    return y>>a,a

def first(n):
    x=n
    p=1
    s=b=0
    seen=set()
    for j in range(1,5001):
        assert x not in seen and x>=n
        seen.add(x)
        b=3*b+(1<<s)
        x,a=step(x)
        s+=a
        p*=3
        if p<1<<s:
            assert b-((1<<s)-p)*n==(x-n)<<s
            return j,x,s
    raise RuntimeError(n)

def affine(w):
    s=b=0
    for a in w:
        b=3*b+(1<<s)
        s+=a
    return b,s

def worst(m):
    # Peak position p, all terms written relative to the peak.
    def term(j):
        if j>=0:
            return F(1<<(3**j).bit_length()-1,3**j)
        return F(3**(-j),1<<(3**(-j)).bit_length())
    row=[term(i) for i in range(-m+1,m)]
    value=sum(row[m-1:m-1+m])
    best=value,0
    for i in range(1,m):
        value+=row[m-1-i]-row[2*m-1-i]
        best=max(best,(value,i))
    return dict(m=m,peak=best[1],sum=str(best[0]),meanThird=str(best[0]/(3*m)))

def controls(limit):
    counts=Counter()
    for n in range(7003,limit+1,4):
        if n%3:
            j,x,s=first(n)
            counts[j]+=1
            assert x<n
    samples={}
    for n in [27,31,7279,63728127,12235060455,1008932249296231,
              180352746940718527,1236472189813512351,2602714556700227743]:
        samples[n]=first(n)
        assert samples[n][1]<n
    print(sum(counts.values()),max(counts),samples)
    return dict(counts=dict(sorted(counts.items())),samples=samples)

def envelope():
    # m is the largest possible B at the first cut of length j.
    p=1
    m=0
    miss=[]
    tail=[]
    maximum=(0,0)
    for j in range(1,20001):
        m=3*m+(1<<(p.bit_length()-1))
        p*=3
        power=1<<p.bit_length()
        D=power-p
        maximum=max(maximum,(m//D,j))
        if m>=7000*D:
            miss.append(j)
        if m>=7000*D+2*power:
            tail.append(j)
    print(len(miss),miss[:8],len(tail),tail[:8])
    return dict(bound=20000,maximum=maximum,unresolvedEquality=miss,unresolvedInterior=tail)

def middle():
    c=json.loads(Path('research/round39/collision.json').read_text())
    w,n=c['w'],c['n']
    k=len(w)
    h=k//8
    pref,mid,suf=w[:h],w[h:-h],w[-h:]
    x,z=c['path'][h],c['tail'][0]
    b,s=affine(mid)
    goal=(z<<s)-3**len(mid)*x
    top=affine(mid[::-1])[0]
    assert b<goal<top
    assert step(step(step(x)[0])[0])[1]==2 and mid[:3]==[1]*3
    num=0
    for t in range(1,len(mid)+1):
        # test the exact residual prefix against the independently fixed exponent budget.
        y,a=step(x)
        if a not in (1,2) or y<n:
            num=t
            break
        x=y
    assert num
    print('middle',num)
    return dict(Bmin=b,target=goal,Bmax=top,firstFailure=num)

def checks():
    assert affine([1,1,3])==(19,5) and affine([2,2])==(7,4)
    assert step(1)==(1,2) and step(3)[0]==step(13)[0]==5
    assert all(3**len(w)>=(1<<sum(w)) for w in [[1],[1,2],[2,1]])
    for x,p in [(2267,5),(3455,7),(755,11)]:
        assert (step(x)[0]-13)%(385//p)==0 and (step(x)[0]-13)%p
    for i in (29,46):
        assert str(i) in json.loads(Path("research/round37/pilot.json").read_text())
    for q,p in [(12,19),(53,84),(306,485),(665,1054),(15601,24727)]:
        assert abs(3**q-2**p)*q < min(3**q,2**p)
    return [worst(i) for i in [1,2,3,4,5,6,7,8,12,16,32,53,128,306]]

if __name__=="__main__":
    bounds=envelope()
    data=dict(cuts=controls(bounds['maximum'][0]),bound=bounds,middle=middle(),blocks=checks())
    print(data['blocks'][:5])
    (out/'results.json').write_text(json.dumps(data,indent=2)+'\n')
