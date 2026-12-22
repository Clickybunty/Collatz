from verify import *
stats=collections.Counter()
for l,A in [(2,4),(3,5),(3,6),(4,7)]:
 pool=[tuple(y-x for x,y in zip((0,)+p,p+(A,))) for p in itertools.combinations(range(1,A),l-1)]
 for length in range(3,6):
    for rest in itertools.product(pool,repeat=length-2):
        for first in pool:
            if all(w==first for w in rest):continue
            u=(first,first)+rest
            w=sum(u,())
            C=[val(x)[0] for x in u]
            b,D=val(w);g=gcd(b,D);q=D//g
            p=b//g;s=2**A;r=3**l
            y,t=divmod(r*p+q*C[0],s)
            assert not t and p!=y and (p-y)%(2*s)==0
            assert 2*s*s<=q*(max(C)-min(C)) and q>2**(l+1)
            stats[str((l,A,length))]+=1
print(sum(stats.values()))
write('mosaic.json',stats)
