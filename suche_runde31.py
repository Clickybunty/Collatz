"""Exact search with signed odd run variables. No floating point decisions."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import Counter
from math import gcd
from pruefe_runde31 import require, affine


def model(w, old=False, upper_log=False):
    k, a = len(w), sum(w)
    b, g = affine(w)
    x = [b]
    for v in w:
        x.append((3*x[-1]+g) >> v)
    require(x.pop() == b)
    if min(x) != b or len(set(x)) != k or b <= g:
        return
    hh = F(affine(tuple((j+1)*a//k-j*a//k for j in range(k)))[0], g)
    rho = F(2**a, 3**k)
    if old:
        from pruefe_runde31 import log_bounds
        l,u = log_bounds(rho,16)
        hh = k/(3*(u if upper_log else l))
    t = [F(3**i, 2**sum(w[:i])) for i in range(k)]
    width = F(max(x)-b, g)

    def runs(s, mod=False):
        rows = []
        for i in range(k):
            if w[i-1] == w[(i+s-1)%k]:
                continue
            r = [i]
            while w[r[-1]] == w[(r[-1]+s)%k]:
                r.append((r[-1]+1)%k)
            p = 2**min(w[r[-1]], w[(r[-1]+s)%k])
            c = {j: p*3**l*2**sum(w[z] for z in r[l:-1]) for l, j in enumerate(r)}
            sign = 1 if x[i] < x[(i+s)%k] else -1
            bound = int(width)
            for j in r:
                u, v = sorted([j, (j+s)%k], key=x.__getitem__)
                bound = min(bound, width//c[j], hh*(rho*t[v]-max(1,t[u]))//c[j])
                require(x[v]-x[u] <= g*hh*(rho*t[v]-max(1,t[u])))
            dom = [sign*n for n in range(1, bound+1, 2) if not mod or all(
                (sign*n*c[j]-(-1)**w[(j+s-1)%k]+(-1)**w[j-1])%3 == 0 for j in r)]
            rows.append((c, dom))
        require(sorted(j for c,_ in rows for j in c) == list(range(k)))
        return rows
    return x, g, width, runs


def solutions(rows, k, s):
    m = gcd(k,s)
    states = {(0,)*m: ()}
    for c, dom in sorted(rows, key=lambda row: len(row[1])):
        col = [sum(v for j,v in c.items() if j%m == l) for l in range(m)]
        nxt = {}
        for v, path in states.items():
            for n in dom:
                key = tuple(v[i]+col[i]*n for i in range(m))
                nxt.setdefault(key, path+((c,n),))
        states = nxt
    if (0,)*m in states:
        d = [0]*k
        for c,n in states[(0,)*m]:
            for j,v in c.items():
                d[j] = v*n
        return d


def propagate(rows, k):
    # Arc consistency on triangles, merging repeated variables before projection.
    lookup = [{j:(l,v) for l,(c,_) in enumerate(rr) for j,v in c.items()} for rr in rows]
    dom = [list(map(lambda row: set(row[1]), rr)) for rr in rows]
    while True:
        changed = False
        for i in range(k):
            coef = Counter()
            for s,j in [(0,i),(0,(i+1)%k),(1,i)]:
                l,v = lookup[s][j]
                coef[s,l] += (-1)**s*v
            for key, a in coef.items():
                targets = {0}
                for (s,l),v in coef.items():
                    if (s,l) != key:
                        targets = {t-v*n for t in targets for n in dom[s][l]}
                s,l = key
                new = {n for n in dom[s][l] if a*n in targets}
                if not new:
                    return i
                if new != dom[s][l]:
                    changed = True
                    dom[s][l] = new
        if not changed:
            return None


def search(k):
    a = (3**k).bit_length()
    count = 0
    for extra in combinations_with_replacement(range(1,k),a-k):
        w = tuple(1+extra.count(i) for i in range(k))
        data = model(w)
        if not data:
            continue
        count += 1
        x,g,width,runs = data
        for mod in (True,False):
            rows = [runs(s,mod) for s in (1,2)]
            if any(not dom for rr in rows for _,dom in rr):
                continue
            fail = propagate(rows,k)
            if fail is None:
                continue
            d = [solutions(rr,k,s) for s,rr in enumerate(rows,1)]
            if all(d):
                print(k,count,w,mod,fail,d,width,flush=True)
                return
    print(k,count,"none",flush=True)


if __name__ == "__main__":
    for length in range(3,14):
        search(length)
