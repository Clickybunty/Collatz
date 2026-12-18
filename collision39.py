"""Coincident short end representatives need not give a closed path."""
import json
from pathlib import Path
if not __debug__:raise RuntimeError
n,k,A=7279,306,485
h=k//8
assert n<2**h<3**h and 10*n.bit_length()<k
assert 3**k<2**A and n**k<<A<=(3*n+1)**k
p=[n]
front=[]
for _ in range(h+10):
    t=3*p[-1]+1
    a=(t&-t).bit_length()-1
    p.append(t>>a)
    front.append(a)
assert min(p[1:-1])>n and p[-1]==961
tail=[n]
back=[]
for _ in range(h):
    for a in range(1,10):
        y,r=divmod((tail[0]<<a)-1,3)
        if not r and y>n and y%3 and y not in tail+p[:h+1]:break
    else:raise AssertionError
    back.insert(0,a)
    tail.insert(0,y)
assert len(set(p[:h+1]+tail[:-1]))==2*h+1
R=A-sum(front[:h]+back)
L=k-2*h
assert p[h]*3**L<=tail[0]<<R and n**L*(tail[0]<<R)<=p[h]*(3*n+1)**L
w=front[:h]+[1]*(2*L-R)+[2]*(R-L)+back
assert len(w)==k and sum(w)==A and all(w!=w[i:]+w[:i] for i in range(1,k))
def affine(seq):
    b=s=0
    for a in seq:
        b=3*b+2**s
        s+=a
    return b,s
b,s=affine(w[:h])
d,t=affine(w[-h:])
assert n==(-b*pow(3**h,-1,2**s))%2**s==(d*pow(2**t,-1,3**h))%3**h
assert front[h:h+3]==[1,1,2] and w[h:h+3]==[1,1,1]
print(p[h],tail[0],R,s,t)
Path('research/round39/collision.json').write_text(json.dumps(dict(n=n,w=w,path=p,tail=tail))+'\n')
