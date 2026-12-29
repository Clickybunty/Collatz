"""Transversal greedy algorithm, exhaustive independent small comparisons."""
from reserve38 import *
def assign(X,fixed,lower):
    used=set(fixed.values())
    if len(used)<len(fixed) or any(x not in X[i] for i,x in fixed.items()):return None
    free=[i for i in range(len(X)) if i not in fixed]
    M={}
    def augment(x,seen):
        for i in free:
            if i in seen or x not in X[i]:continue
            seen.add(i)
            if i not in M or augment(M[i],seen):
                M[i]=x
                return True
        return False
    for v in sorted(set().union(*X)-used,reverse=lower):
        augment(v,set())
        if len(M)==len(free):break
    if len(M)<len(free):return None
    return [M[i] if i in M else fixed[i] for i in range(len(X))]

def combine(*windows):
    J={}
    for part in windows:
        for i,x in part.items():
            if i in J and J[i]!=x:return None
            J[i]=x
    return J if len(set(J.values()))==len(J) else None

def interval(X,*windows):
    J=combine(*windows)
    if J is None:return
    paths=[assign(X,J,s) for s in (True,False)]
    if paths[0] is not None:return [prod(map(f,path)) for path in paths]

def check():
    count=0
    values=[5,7,11,13]
    options=[list(g) for r in range(1,5) for g in combinations(values,r)]
    for X in product(options,repeat=3):
        ways=[t for t in product(*X) if len(set(t))==3]
        for J in [{}]+[{0:x} for x in X[0]]+[{0:X[0][0],2:X[2][-1]}]:
            P=[prod(map(f,t)) for t in ways if all(t[i]==x for i,x in J.items())]
            assert interval(X,J)==([min(P),max(P)] if P else None)
            count+=1
    assert combine({0:5,1:7},{1:7,2:11})=={0:5,1:7,2:11}
    assert combine({0:5,1:7},{1:5}) is None
    for r in range(2,13):
        X=[[2*i+1,2*(r+i)+1] for i in range(r)]+[list(range(1,2*r,2))]
        J={i:2*i+1 for i in range(r)}
        assert interval(X,J) is None
        for i in J:assert interval(X,{j:v for j,v in J.items() if j!=i})
    print(count,'matching tests')
if __name__=='__main__':check()
