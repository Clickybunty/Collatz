"""Independent enumeration of smaller odd starts, with no pruning by depth."""
import json
def v(x,p):
    a=0
    while x%p==0:
        a+=1
        x//=p
    return a
def path(x,k):
    yield x
    for _ in range(k):
        x=3*x+1
        x >>= v(x,2)
        yield x
def test():
    assert __debug__
    count=0
    pairs=0
    high=0
    examples=[]
    for n in range(3,12001,4):
        u=v(n+1,2)
        a=1 if n%3==1 else 3 if n%9==3 else 0
        if not a or n==a: continue
        r=min(5,v(n-a,3))
        y=list(path(n,9))
        I=0
        while I<9 and v(3*y[I]+1,2)==1+(I+1==u):
            I+=1
        assert min(y[:I+1])==n
        # First visit is sufficient since the deadline is an upper bound.
        visits={}
        for z in range(1,n,2):
            for b,x in enumerate(path(z,I+r)):
                if x not in visits or b<visits[x]: visits[x]=b
        for i,x in enumerate(y[:I+1]):
            assert visits.get(x,i+r+1)>i+r,(n,i,x)
        count+=1
        pairs+=(I+1)*(r+1)
        if I+r>high or n in (19,27,51):
            high=max(high,I+r)
            examples.append([n,a,u,I,r,y[:I+1]])
    assert list(path(11,2))==[11,17,13]
    assert list(path(7,3))[-1]==13
    print(json.dumps(dict(starts=count,windows=pairs,records_n_anchor_u_I_R_path=examples),indent=1))
if __name__=='__main__': test()
