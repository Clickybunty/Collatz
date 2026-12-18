"""Search only. Validation uses integer arithmetic in check39.py."""
from scipy.optimize import linprog
from scipy.sparse import lil_matrix
from primes39 import grids,out
import json

def solve(data,q):
    # F(Ux)-F(x) >= m[word,slot], sum m >= 1 in every word.
    n=sum(map(len,data))
    A=lil_matrix((sum(len(g) for X in data for g in X)+len(data),q+n))
    b=[0]*A.shape[0]
    row=0
    j=q
    for X in data:
        A[row,j:j+len(X)]=-1
        b[row]=-1
        row+=1
        for g in X:
            for x in g:
                y=3*x+1
                y//=y&-y
                A[row,x%q]+=1
                A[row,y%q]-=1
                A[row,j]=1
                row+=1
            j+=1
    r=linprog([1]*q+[0]*n,A.tocsr(),b,bounds=[(0,None)]*q+[(None,None)]*n)
    if r.success:
        for d in range(1,1001):
            t=[round(z*d) for z in r.x[:q]]
            if all(abs(z*d-y)<1e-5 for y,z in zip(t,r.x)):return t

if __name__=='__main__':
    data=[X for i,X in grids()]
    for q in range(2,257):
        t=solve(data,q)
        if t:
            print(q,t)
            (out/'potential.json').write_text(json.dumps(t)+'\n')
            break
