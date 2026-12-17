"""Optional discovery only. Exact witnesses are checked separately."""
from random import Random
from scipy.optimize import milp, LinearConstraint, Bounds
import numpy as np
from suche_runde31 import affine, model, propagate


def ordered(rows, x, s, width):
    k = len(x)
    a = np.zeros((k,len(rows)), dtype=int)
    offset = np.zeros(k, dtype=int)
    for l,(c,dom) in enumerate(rows):
        for j,v in c.items():
            a[j,l] = 6*v
            offset[j] = v*min(dom)
    order = sorted(range(k),key=x.__getitem__)
    mat = np.zeros((k+1,k),dtype=int)
    mat[0] = 1
    for i in range(k):
        j = order[i-1]
        while j != order[i]:
            mat[i+1,j] = 1
            j = (j+s)%k
    lo = np.array([0,-int(width)]+[2]*(k-1))
    hi = np.array([0,-2]+[int(width)]*(k-1))
    res = milp(np.zeros(len(rows)), integrality=1,
               bounds=Bounds(0,[len(d)-1 for _,d in rows]),
               constraints=LinearConstraint(mat@a,lo-mat@offset,hi-mat@offset),
               options={"time_limit":0.4})
    if res.x is not None:
        return (a@np.rint(res.x).astype(int)+offset).tolist()


if __name__ == "__main__":
    rng = Random(31)
    for k in (17,29,41):
        for ind in range(3000):
            w = [1]*k
            for _ in range((3**k).bit_length()-k):
                w[rng.randrange(k)] += 1
            i = min(range(k),key=lambda j:affine(w[j:]+w[:j])[0])
            w = tuple(w[i:]+w[:i])
            data = model(w)
            if not data:
                continue
            x,g,W,r = data
            if W > 10000:
                continue
            rows = [r(s,True) for s in (1,2)]
            if any(not dom for rr in rows for c,dom in rr):
                continue
            f = propagate(rows,k)
            if f is None:
                continue
            d = [ordered(rr,x,s,W) for s,rr in enumerate(rows,1)]
            if all(d):
                print(ind,w,f,d,W,flush=True)
                break
