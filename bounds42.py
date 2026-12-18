"""Exact height envelope for one cycle. All ceilings, powers and final tests are integral."""
from fractions import Fraction as F
from research42 import out,json
def envelope(j):
    return sum(a*q**j/(1-q) for a,q in [(32,F(27,32)),(1,F(243,1024)),(31,F(3125,3456))])
def shell(h,n):
    # count sources by high-weight codes or by low-weight distinct images
    q=2**h
    assert n<=q
    bound=q//3+1
    high=q//2
    c=1
    power=1
    offset=(3**h-1)//q
    for s in range(1,h+1):
        high-=c
        c=c*(h-s)//s
        power*=3
        u=2*power+offset
        if u>2*q+n: break
        low=max(0,u-u//3-((n-1)-(n-1)//3))
        bound=min(bound,low+high)
    return F(bound,q)
def shared(start,stop):
    n=2**start
    available=[0]
    for s in range(1,stop+1):
        low=max(3**s,n)-1
        top=2*3**s+(3**s-1)//2**s
        available.append(max(0,top-top//3-(low-low//3)))
    total=0
    for h in range(start,stop):
        c=1
        used=0
        for s in range(1,h+1):
            take=min(c,available[s])
            available[s]-=take
            used+=take
            c=c*(h-s)//s
        total=2*total+used
    return F(total,2**(stop-1))
def estimate(start):
    n=2**start
    stop=max(200,2*start//5)
    v=sum(shell(h,n) for h in range(start,5*stop))+envelope(stop)
    assert v<envelope(start//5)
    w=shared(start,5*stop)+envelope(stop)
    return dict(binaryExponent=start,stop=5*stop,sharedCeiling=-(-w*10**9//1),scaledCeiling=-(-v*10**9//1),
                baseCeiling=-(-envelope(start//5)*10**9//1))
if __name__=='__main__':
    data=[estimate(i) for i in [28,40,62,71,128,256,512,1024]]
    print(data)
    (out/'bounds.json').write_text(json.dumps(data,indent=2)+'\n')
