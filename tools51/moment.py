from scipy.optimize import milp,LinearConstraint,Bounds
import numpy as np
from math import prod
import json
from pathlib import Path
assert __debug__
def U(x):
    t=3*x+1
    return t//(t&-t)
def val(x,p):
    a=0
    while x%p==0:
        a+=1
        x//=p
    return a
P=[p for p in range(5,200) if all(p%i for i in range(2,p))]
X=[x for x in range(5,1500,2) if x%3 and U(x)>1 and all(prod(p**val(z,p) for p in P)==z for z in [x,U(x)])]
Y=list(map(U,X))
rows=[[val(y,p)-val(x,p) for x,y in zip(X,Y)] for p in P]
rows+=[[y**i-x**i for x,y in zip(X,Y)] for i in (1,2)]
for y in sorted(set(Y)):
    if Y.count(y)>1: pass
for n in [2,1]:
    A=rows[:len(P)+n]
    B=[[int(z==y) for z in Y] for y in sorted(set(Y)) if Y.count(y)>1]
    result=milp(np.ones(len(X)),integrality=1,bounds=Bounds(0,1),constraints=[LinearConstraint(A,0,0),LinearConstraint(B,0,1),LinearConstraint([np.ones(len(X))],1,100)],options=dict(time_limit=50))
    print(n,len(X),result.message,flush=True)
    if result.x is not None:
        x=[v for v,b in zip(X,result.x) if b>.5]
        y=list(map(U,x))
        assert x and sorted(x)!=sorted(y) and prod(x)==prod(y) and len(set(y))==len(x)
        assert all(sum(a**i for a in x)==sum(a**i for a in y) for i in range(1,n+1))
        print(x,y,flush=True)
        Path('research/round51/search%d.json'%n).write_text(json.dumps(x))
