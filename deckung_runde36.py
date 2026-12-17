"""Exhaustive relaxation for H: even before the local block tests."""
from naht_runde36 import save,Counter
from suche_runde35 import domain
from math import prod

def level(k,cap=300000):
    cnt=Counter()
    # a real candidate has N>=5, so 2^A <= (16/5)^k
    for A in range((3**k).bit_length(),((16**k)//(5**k)).bit_length()):
        # monotone N upper bound, use integers only
        n=5
        while (n**k<<A)<=(3*n+1)**k:
            if n%3:
                cnt['anchors']+=1
                def visit(j,s,xs,prev):
                    cnt['nodes']+=1
                    if cnt['nodes']>cap:raise OverflowError
                    if j==k:
                        if s==A and n in domain(n,n,prev,1):
                            cnt['boxes']+=1
                            if prod(3*x[0]+1 for x in xs)<prod(x[0] for x in xs)<<A:return
                            if prod(3*x[-1]+1 for x in xs)>prod(x[-1] for x in xs)<<A:return
                            cnt['product']+=1
                            if 'sample' not in cnt:cnt['sample']=str((n,A,[a.step//6 for a in xs]))
                        return
                    lo=max(n+2,1+(n*3**j-1)//(1<<s))
                    hi=((3*n+1)**j//n**(j-1))>>s
                    if lo>hi:return
                    if j<=k//8:
                        y=(3*xs[-1][0]+1) >> prev
                        if not lo<=y<=hi:return
                        lo=hi=y
                    for a in range(2 if j==k-1 else 1,A-s-(k-j-1)+1):
                        G=domain(lo,hi,prev,a)
                        if G:visit(j+1,s+a,xs+[G],a)
                try:
                    if n%4==3:visit(1,1,[range(n,n+1,12)],1)
                except OverflowError:
                    cnt['capped']=1
                    return dict(cnt)
            n+=2
    return dict(cnt)
if __name__=='__main__':
    out={}
    for k in range(2,42):
        out[k]=level(k)
        print(k,out[k],flush=True)
    save('H',out)
