from branch import *
from math import prod
assert __debug__
def search(k,A):
    count=[0]*k;found=[]
    def visit(X,p,q,delta):
        # remaining product of (3x+1)/(3x) must be p/q
        r=k-len(X)
        if p<=q:return
        count[len(X)]+=1
        x=X[-1]+2 if X else 5
        if r==1:
            y,rem=divmod(q,3*(p-q))
            if rem or y<x or y%2==0 or y%3==0:return
            if delta+step(y)[1]-y==0:found.append(X+[y])
            return
        while q*(3*x+1)**r>=p*(3*x)**r:
            if x%3:
                if k>=6:
                    Z=[i for i in range(x,x+4*r,2) if i%3][:r]
                    assert len(Z)==r
                    if q*prod(3*i+1 for i in Z)<p*prod(3*i for i in Z):break
                visit(X+[x],p*3*x,q*(3*x+1),delta+step(x)[1]-x)
            x+=2
    visit([],2**A,3**k,0)
    print(k,A,count,len(found),found[:4],flush=True)
    return dict(count=count,found=found)
if __name__=='__main__':
    data={str((k,A)):search(k,A) for k in range(1,10) for A in range((3**k).bit_length(),2*k+1)}
    assert [x for d in data.values() for x in d['found']]==[[7,65,1801,2123,2401],[7,73,737,1027,1265]]
    Path('research/round51/small.json').write_text(json.dumps(data,indent=1))
