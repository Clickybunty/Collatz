import numpy as np
from scipy.optimize import milp,LinearConstraint, Bounds
from math import prod
from collections import Counter
def U(x):
 y=3*x+1
 return y//(y&-y)
def fac(n):
 c=Counter();p=3
 while n>1:
  while n%p==0:c[p]+=1;n//=p
  p+=2
 return c
# Optional discovery only. Exact independent witnesses are fixed in check.py.
for N in [7]:
 X=[x for x in range(N,1600,2) if x%3 and U(x)>=N]
 ps=set().union(*(fac(x) for x in X))
 X=[x for x in X if set(fac(U(x)))<=ps]
 V=[fac(x) for x in X]
 for v,x in zip(V,X):v.subtract(fac(U(x)))
 A=[[v[p] for v in V] for p in ps]
 A.append([x-U(x) for x in X])
 A.extend([[int(x%6==1)-int(U(x)%6==1) for x in X],[int(x%4==1)-int(U(x)%4==1) for x in X]])
 from scipy.sparse import csr_matrix
 H=csr_matrix([[int(U(x)==y) for x in X] for y in set(map(U,X))])
 c=np.ones(len(X));low=c*0;low[0]=1
 r=milp(c,integrality=c,bounds=Bounds(low,1),constraints=[LinearConstraint(csr_matrix(A),0,0),LinearConstraint(H,0,1),LinearConstraint([int(U(x)==N) for x in X],1,1)],options={'time_limit':20})
 if r.x is not None:
  z=[x for x,u in zip(X,r.x) if u>.5];print(z,list(map(U,z)),prod(z)==prod(map(U,z)))
 else: print(r.message)
