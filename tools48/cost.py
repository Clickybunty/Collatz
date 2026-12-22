from fractions import Fraction as F
from pathlib import Path
import json
assert __debug__
k,A=47468,75235
D=2**A-3**k
# log(1/(1-z)), remainder <= z^(m+1)/((m+1)(1-z))
z=F(D,2**A)
lo=z+z*z/2+z**3/3
hi=lo+z**4/(4*(1-z))
l,h=F(10929654522855,10**18),F(10929654522856,10**18)
assert l<lo<hi<h
assert 10**9*D>10929*2**A
assert 3**53>2**84 and 3**665>2**1054
assert (30*10001)**665<2**33*(29*10000)**665
assert F(3*4000000+1,4000000)**665<2**1054*F(10001,10000)
def prices(n):
    e=(n-1)//(2*3**11)
    p=min(12+e,(2*e+48)//3)
    u=-((p-k)//12)
    return dict(old=F(u,3)-F(1,12),paired=F(5*u,16),
        lean=(F(30*(k-12-e),12)-F(33*k,665))/87,
        new=(F(30*(k-p),12)-F(33*k,665))/87)
def threshold(key):
    m=2*3**11
    bad=[]
    for j in range(1050000000//m+1):
        a,b=j*m+1,(j+1)*m
        t=(F(480*k,665)-prices(a)[key])/(3*l)
        if a<t:bad.append(min(b,-(-t.numerator//t.denominator)-1))
    n=max(bad)+1
    assert 3*(n-1)*h+prices(n-1)[key]<F(480*k,665)<=3*n*l+prices(n)[key]
    assert 3*1050000000*l>F(480*k,665)
    return n
tab={a:threshold(a) for a in prices(1)}
assert tab['old']==1006345722 and tab['paired']==1008755705
print(tab)
samples={}
for n in [1044289613,1044278632,1006100003,tab['new'],tab['lean']]:
    row=prices(n)|dict(capUpper=F(480*k,665)-3*n*l,capLower=F(480*k,665)-3*n*h)
    print(n,{a:float(x) for a,x in row.items()})
    samples[n]={a:str(x) for a,x in row.items()}
import sys
sys.path.insert(0,str(Path('tools47').resolve()))
from check import words
for n in samples:
    t=words(n,k)
    u=max(z['bound'] for z in t)
    assert (k+21)//22<u
    samples[n]['exactU']=u
    samples[n]['exactP']=t[10]['P']
    print(n,u,t[10]['P'])
    samples[n]['newExact']=str((F(30*(k-t[10]['P']),12)-F(33*k,665))/87)
Path('research/round48/cost.json').write_text(json.dumps(dict(thresholds=tab,samples=samples),indent=2)+'\n')
