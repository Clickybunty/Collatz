"""Short relations, exact integer support with one shared endpoint."""
from naht_runde36 import *
from itertools import combinations

def pairs(w,X):
    paths=[]
    for a,b in product(X[0],X[1]):
        e=(b<<w[0])-3*a-1
        if w[0]==w[1] and e:continue
        c,r=divmod(3*b+1-e,2**w[1])
        if not r and c in X[2] and len({a,b,c})==3:paths.append([a,b,c])
    return paths

def compose(A,B):
    return [p+q[1:] for p in A for q in B if p[-1]==q[0] and not set(p[:-1])&set(q[1:])]

def compatible(w,p):
    E=[(y<<a)-3*x-1 for x,y,a in zip(p,p[1:],w)]
    return all(E[i]==E[j] for i,j in combinations(range(len(w)),2) if j-i<=3 and w[i]==w[j])

def run(cross=False):
    for name,d in data():
        if not d['localD03']:continue
        w,n,h=d['w'],d['n'],d['h']
        G=xs(w,n,h)
        if not all(G):continue
        for i in range(h+1,306-h-6):
            X=G[i:i+7]
            if max(map(len,X))>45:continue
            R=[pairs(w[j:j+2],G[j:j+3]) for j in (i,i+2,i+4)]
            if not all(R):continue
            A,B=compose(*R[:2]),compose(*R[1:])
            if cross:
                A=[p for p in A if compatible(w[i:i+4],p)]
                B=[p for p in B if compatible(w[i+2:i+6],p)]
            if not A or not B or compose(A,R[2]):continue
            if not all(any(exact(w[j:j+2],G[j:j+3])) for j in (i,i+2,i+4)):continue
            print(name,i,w[i:i+6],list(map(len,R)),len(A),len(B),A[0],B[0])
            save('cross' if cross else 'chain',dict(name=name,i=i,W=w[i:i+6],X=list(map(list,X)),R=R,AB=A,BC=B))
            return
    print('none')
if __name__=='__main__':
    run()
    run(True)
