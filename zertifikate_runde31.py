"""Recheck the discoveries exactly, independently of any optimization solver."""
from suche_runde31 import model, propagate, solutions, Counter, F, require, gcd


def controls(w, x, g, runs):
    k, a = len(w), sum(w)
    v = x.index(max(x))
    n, m = F(x[0],g), F(x[v],g)
    h = sum(sum((w+w)[v:v+j])-sum(w[:j]) >= 2 for j in range(k))
    starts = [i for i in range(k) if w[i]==1<w[i-1]]
    for i in starts:
        l = next(j for j in range(k) if w[(i+j)%k]>1)
        require(x[i] >= g*(2**(l+1)-1) or k==10)
        require(x[(i+l)%k]+g == F(3,2)**l*(x[i]+g))
    require(F(3,2)**w.count(1) <= ((m+1)/(n+1))**len(starts))
    require(F(4,3)**(k-w.count(1)) <= ((m-1)/(n-1))**len(starts))
    require((m+1)/(n+1) <= F(3**v,2**sum(w[:v]))*((n+1)/n)**(v-w[:v].count(1)))
    require(m/n < F(2**sum(w[v:]),3**(k-v)))
    require(all(2**sum((w+w)[v:v+l]) > 3**l and
                2**sum((w+w)[k+v-l:k+v]) < (3+1/n)**l for l in range(1,k)))
    # Uniform depth budgets, including tours closing only after several laps.
    cuts = {sum(w[:i]):i for i in range(k)}
    for H in range(1,a+1):
        for start in cuts:
            sites = [(start+j*H)%a for j in range(a//gcd(a,H))]
            if not all(s in cuts for s in sites):
                continue
            blocks = []
            for t,s in enumerate(sites):
                i,j = cuts[s],cuts[sites[(t+1)%len(sites)]]
                blocks.append((w+w)[i:i+((j-i)%k or k)])
            if 3**max(map(len,blocks)) < 2**H:
                require(len(set(blocks)) == len(blocks))
    local = max(max(c.values()) for s in range(1,k) for c,_ in runs(s))
    multi = max(2*(3*((count-1)//2)+(count-1)%2)*max(
        3**j*2**sum(p[j:]) for j in range(l+1)) for l in range(k)
        for p,count in Counter((w+w)[i:i+l] for i in range(k)).items())
    print(k,"v,mU,mT,h",v,len(starts),k-w.count(1),h,"N,W",n,m-n,
          "local,M02",local,multi,"G03 remainder",x[0]%g)
    require(h >= 3 and n < 900 and x[0]%g != 0)


def verify(w, ds, mod=True, ordered=True):
    k = len(w)
    x,g,width,r = model(w)
    rows = [r(s,mod) for s in (1,2)]
    for s,d in enumerate(ds,1):
        require(len(d)==k)
        for c,dom in rows[s-1]:
            require(any(all(d[j]==v*n for j,v in c.items()) for n in dom))
        for i in range(gcd(k,s)):
            require(sum(d[i::gcd(k,s)]) == 0)
        if ordered:
            require(gcd(k,s)==1)
            z = [0]*k
            for j in range(k-1):
                z[(j+1)*s%k] = z[j*s%k]+d[j*s%k]
            require(max(z)-min(z)<=width and len(set(z))==k)
            require(sorted(range(k),key=x.__getitem__)==sorted(range(k),key=z.__getitem__))
            print("potential",s,z)
    if k < 100:
        controls(w,x,g,r)
        old = [model(w,True)[3](s,mod) for s in (1,2)]
        require(old == [model(w,True,True)[3](s,mod) for s in (1,2)])
        print("old,HH", [sum(len(dom) for rr in group for _,dom in rr)
                         for group in (old,rows)], "old triangle", propagate(old,k))
        require(propagate(rows,k) is not None)
        print("first empty triangle",propagate(rows,k))
    else:
        require(36 < width < 54 and x.index(max(x))==k-1)


if __name__ == "__main__":
    verify((1,2,1,1,3), [[6,-2,4,6,-14],[4,6,10,-8,-12]],False,False)
    verify(tuple(map(int,"11112112113211323")),[
        [48,72,108,162,-22,52,78,-10,28,42,-156,-22,52,78,-276,-76,-158],
        [72,108,162,44,66,238,92,138,154,-294,-370,90,298,-186,-400,-150,-62]])
    verify(tuple(map(int,"11131112111112111333131113123")),[
        [72,108,162,-282,72,108,162,-130,160,240,360,540,810,-706,808,1212,1818,
         -3456,-1296,-486,162,-342,120,180,270,-462,150,-148,-206],
        [156,234,-108,-162,180,270,20,30,400,600,900,1350,68,102,1372,2058,
         -1350,-3600,-1350,-480,-180,-270,252,378,-168,-252,2,-330,-122]])
    verify(tuple(map(int,"11212212211211211312222121111221112141133")),[
        [348,522,-454,742,-472,-354,406,-328,-246,412,618,-478,580,870,-718,1180,
         1770,-3114,786,-640,-480,-360,-270,406,-346,496,744,1116,1674,-1288,-966,
         1000,1500,2250,-2242,2434,-5698,1156,1734,-3120,-1170],
        [486,80,120,90,-574,184,138,-442,10,622,92,138,1438,356,534,2758,-1608,
         -2412,314,-928,-696,-522,112,84,126,1336,2004,3006,2,-2974,10,3052,4578,
         8,12,-3588,-5382,1570,-1098,-2514,-522]])
    reg = tuple(map(int,"1111212232"))
    x,g,W,r = model(reg)
    controls(reg,x,g,r)
    require(solutions(r(2),10,2) is None)
    for n in (301,302):
        verify((1,2,1,1,3)*(n-1)+(1,2,1,1,5),[[6,-10,4,6,-6]*n,
               [20,30,10,-24,-36]*n],ordered=False)
    z = [19,31,49]
    require(all(2**a*z[(i+1)%3] == 3*z[i]+5 for i,a in enumerate((1,1,3))))
    require(F(1024,243)**1 < (F(81,80)**5)**301 / F(256,243)**300)
    require(2**(665*1054-1) < 3**(665**2) < 2**(665*1054+1))
    require(gcd(665,1054) == 1)
    require(F(243,256)**301 < F(1,100))
    require(F(81,32)*F(243,256)**11 < F(3,2))
    require((F(1024,243)-F(3,2))*F(40,3) > 36)
    require((F(1024,243)*F(256,243)**289-F(81,32))*F(40,3)>36)
    print("OK")
