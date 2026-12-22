"""Exact interval sieve and rational logarithm enclosures. Python 3.11+."""
from fractions import Fraction as F
from pathlib import Path
import json
from collections import Counter
out=Path('research/round47')
out.mkdir(exist_ok=True,parents=True)
assert __debug__
def ceil(a,b):return -(-a//b)
def log2ratio(k,A,terms=4):
    # log(2^A/3^k) = 2 atanh(z)
    p,q=2**A,3**k
    z=F(p-q,p+q)
    assert 0<z<F(1,2)
    a=sum(2*z**(2*i+1)/(2*i+1) for i in range(terms))
    return a,a+2*z**(2*terms+1)/((2*terms+1)*(1-z*z))
def fmt(x,digits=12):
    l=x*10**digits
    return [l.numerator//l.denominator,ceil(l.numerator,l.denominator)]
def capacity(n,k,l,h):
    return [fmt(F(480*k,665)-3*n*h)[0],fmt(F(480*k,665)-3*n*l)[1]]
def exclusion(k,l,h,price):
    a=F(480*k,665)-price
    r=ceil((a/(3*l)).numerator,(a/(3*l)).denominator)
    assert 3*(r-1)*h<a<=3*r*l
    return r
def uniform(n,k,b):
    # all integer words in one octave
    e=(n-1)//(2*3**b)
    g=b+1+e
    h=(2*e+4*(b+1))//3
    if n<=2*3**b or b>=5 and 31*n<256*3**b:g=b+1
    return ceil(k-min(g,h),b+1)
def words(n,k,bmax=20):
    # Track both endpoints in [n,2*n) via prefix linear inequalities.
    states=[(n,2*n-1,0,0,'')]
    tables=[]
    for b in range(1,bmax+1):
        nx=[];t=3**b;count=0;slots=[]
        for l,h,s,B,u in states:
            for a in (1,2):
                z=s+a;c=3*B+2**s;m=2**z
                lo=max(l,ceil(m*n-c,t));hi=min(h,((2*n-1)*m-c)//t)
                if lo>hi:continue
                r=(m-c)*pow(t,-1,2*m)%(2*m)
                first=lo+(r-lo)%(2*m)
                num=max(0,1+(hi-first)//(2*m))
                free=num-sum((num+2-i)//3 for i in range(3) if (first+2*m*i)%3==0)
                count+=free
                nx.append((lo,hi,z,c,u+str(a)))
                slots.append(((t*lo+c)//m,(t*hi+c)//m))
                if b>=10:
                    for x in range(first,hi+1,2*m):
                        y=x;w=''
                        for _ in range(b):
                            v=3*y+1;y=v//(v&-v)
                            assert n<=y<2*n
                            w+=str((v&-v).bit_length()-1)
                        assert w==u+str(a)
        states=nx
        assert len(nx)<=b+1
        tables.append(dict(b=b,words=len(nx),P=count,bound=ceil(k-count,b+1),
            uniform=uniform(n,k,b),paths=[u for l,h,z,c,u in nx]))
    return tables
def main():
    k=47468;A=75235
    l,h=log2ratio(k,A)
    assert 31*1044289613<256*3**17 and 2*3**18<1044278632
    data={'scale':10**12,'Kscaled18':[fmt(l,18)[0],fmt(h,18)[1]]}
    for n in [1044289613,1044278632]:
        tab=words(n,k)
        data[n]=dict(capacity=capacity(n,k,l,h),table=tab)
        print(n,data[n]['capacity'],max((t['bound'],t['b']) for t in tab),max((t['uniform'],t['b']) for t in tab))
    baseline=exclusion(k,l,h,0)
    assert baseline<1045000000
    data['thresholds']={str(u):exclusion(k,l,h,F(u,4)) for u in [0,1483,2373,2498,2637]}
    def excluded(n):return 3*n*l+F(max(uniform(n,k,b) for b in range(1,21)),4)>=F(480*k,665)
    # enumerate discontinuities for the strongest uniform rule up to b=20
    # the b=11 rule changes only at multiples of 2*3^11
    m=2*3**11
    bad=[]
    for j in range((baseline-1)//m+1):
        start=j*m+1;end=min(baseline,(j+1)*m)
        need=exclusion(k,l,h,F(uniform(end,k,11),4))
        if start<need:bad.append(min(end,need-1))
    n=max(bad)+1
    data['b11threshold']=n
    print(data['thresholds'],n,uniform(n,k,11))
    assert excluded(n)
    data['b11last']=uniform(n-1,k,11)
    assert 3*(n-1)*h+F(uniform(n-1,k,11),4)<F(480*k,665)
    bad=[]
    for j in range((baseline-1)//m+1):
        start=j*m+1;end=min(baseline,(j+1)*m)
        need=exclusion(k,l,h,F(5*uniform(end,k,11),16))
        if start<need:bad.append(min(end,need-1))
    data['paired']=max(bad)+1
    print('paired',data['paired'],uniform(data['paired'],k,11))
    bad=[]
    for j in range((baseline-1)//m+1):
        start=j*m+1;end=min(baseline,(j+1)*m)
        need=exclusion(k,l,h,F(uniform(end,k,11),3)-F(1,12))
        if start<need:bad.append(min(end,need-1))
    data['runs']=max(bad)+1
    print('runs',data['runs'],uniform(data['runs'],k,11))
    (out/'windows.json').write_text(json.dumps(data,indent=2)+'\n')
if __name__=='__main__':main()
