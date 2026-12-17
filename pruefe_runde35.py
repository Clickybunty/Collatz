"""Independent exact verifier. Uses no discovery code or stored domain lists."""
import sys,json
from math import ceil,floor,prod,gcd
from itertools import product,accumulate,combinations
from fractions import Fraction as Q
from pathlib import Path
from collections import Counter
import zuordnung_runde35 as assignment

root=Path('research/round35')
if not __debug__: raise RuntimeError('Assertions required')

def m02(w):
    k=len(w)
    cost=0
    for length in range(k):
        classes=Counter(tuple(w[(j+d)%k] for d in range(length)) for j in range(k))
        if len(classes)==k:return cost
        for seq,t in classes.items():
            if t==1:continue
            for m in range(length+1):
                cost=max(cost,2**(sum(seq[m:])+1)*3**m*((3*(t-1))//2))
    raise AssertionError('period')

def dual(E):
    for x,y in E:
        if min(x,y)>=0:return ['positive',x,y]
    for (x,y),(u,v) in product(E,E):
        if x>0 and v>0 and x*v>=y*u:
            return ['B',[x,y],[u,v],-u,x]
    for c in range(2,10000):
        for a in range(1,c):
            b=c-a
            t=max(a*x+b*y for x,y in E)
            if t<0:return ['A',a,b,t]
    raise AssertionError('no certificate')

def inspect(file):
    d=json.loads(file.read_text())
    w,n,h,i,H=[d[key] for key in ('w','n','h','i','H')]
    k=len(w);q=k-h;A=w[i:i+4]
    S=list(accumulate(w,initial=0))
    assert k==306 and sum(w)==485 and min(w)>0 and S[i]==d['s'] and w[i-1:i+5]==H
    assert 85<=i<=235 and 1001<=n<=99001 and n>900+h and h in (14,20)
    assert w[-1]>1 and all(w[j:j+7]!=[1]*7 for j in range(k))
    assert sorted(A[:2])==sorted(A[2:]) and A[0]!=A[1]
    assert all(w!=w[j:]+w[:j] for j in range(1,k))
    B=1+Q(1,3*n)
    T=[Q(3**j,2**s) for j,s in enumerate(S)]
    assert 1<1/T[-1]<=B**k
    for m in (5,7):
        x=n
        for a in w:x=(3*x+1)*pow(2**a,-1,m)%m
        assert (x-n)%m==0
    prefix=[n];suffix=[n]
    for a in w:
        y,r=divmod(3*prefix[-1]+1,2**a)
        if r or y%2==0 or y%3==0 or y<=n:break
        prefix.append(y)
    for a in reversed(w):
        y,r=divmod(2**a*suffix[-1]-1,3)
        if r or y%2==0 or y%3==0 or y<=n:break
        suffix.append(y)
    assert min(len(prefix),len(suffix))>=h+9
    assert len(set(prefix[:h+1]+suffix[1:h+1]))==2*h+1
    fixed={j:prefix[j] for j in range(h+1)}
    fixed.update({k-j:suffix[j] for j in range(h+1)})
    orig=[(max(n+2,ceil(n*T[j])),floor(n*T[j]*B**j)) for j in range(k)]
    M=max(t[1] for t in orig)
    assert M==d['M'] and m02(w)==d['m02'][0]<=M-n
    old=[(fixed[j],fixed[j]) if j in fixed else orig[j] for j in range(k)]
    def cut(j):
        if j in fixed:return old[j]
        l,r=old[j]
        P=T[j]*prefix[h]/T[h]
        R=T[j]*suffix[h]/T[q]
        return max(l,ceil(P),ceil(R/B**(q-j))),min(r,floor(P*B**(j-h)),floor(R))
    new=[cut(j) for j in range(k)]
    def phase(box):
        failures=[]
        for j in range(k):
            if w[j]!=1 or w[j-1]==1:continue
            t=next(t for t in range(1,7) if w[j+t]>1)
            lo,hi=box[j];a,b=box[j+t]
            lo=max(lo,ceil(Q((a+1)*2**t,3**t))-1)
            hi=min(hi,floor(Q((b+1)*2**t,3**t))-1)
            if lo>hi or (hi+1+2**(t+1))//2**(t+2)==(lo+2**(t+1))//2**(t+2):failures.append(j)
        return failures
    assert not phase(old)
    bad=phase(new)
    assert bool(bad)!=d['localD03']
    def dom(j,box):
        lo,hi=box[j]
        step=6*2**w[j]
        a=next(x for x in range(lo,lo+step) if x%2 and (x*2**w[j-1]-1)%3==0
               and (3*x+1)%(step//3)==step//6)
        return range(a,hi+1,step)
    grids=[dom(j,new) for j in range(k)]
    empty=[j for j,R in enumerate(grids) if not R]
    opt=None
    if file.stem in ('cost_gaplink','cost_plain','cost_strictlink','14Achain','14Bplus','20Aplus','20Bplus'):
        dst=root/('dual_'+file.name)
        if '--save' in sys.argv:dst.write_text(json.dumps(assignment.solve(w,grids))+'\n')
        opt=assignment.check(w,grids,json.loads(dst.read_text()))
        assert opt[0]<=opt[1] and opt[2]<0<opt[3]
        assert 2**S[k]*(opt[0]+k)**k>(3*(opt[0]+k)+k)**k
    if 'plus' in file.name or 'cost' in file.name or 'chain' in file.name:assert not bad and not empty
    # Two distinct exact edges strictly inside each untested gap.
    free=[]
    for lo,hi in [(h+9,i-3),(i+6,q-10)]:
        for j in range(lo,hi):
            R=grids[j]
            pairs=[]
            for x in R[:500]:
                y=(3*x+1)//2**w[j]
                if y in grids[j+1]:pairs.append((x,y))
                if len(pairs)==2:break
            if len(pairs)==2:
                free.append([j,pairs]);break
    assert len(free)==2
    # independent globally positive unlinked path with the exact two ends
    def chain(lock=None):
        path=[n]
        for j in range(1,k):
            R=grids[j]
            if lock and i<=j<=i+4:R=range(lock[j-i],lock[j-i]+1)
            l=(3*path[-1])//(1<<w[j-1])+1
            y=R.start+max(0,ceil(Q(l-R.start,R.step)))*R.step
            if y>=R.stop:return j
            path.append(y)
        if (n<<w[-1])<=3*path[-1]:return k
        if len(set(path))<k:return -1
        return path
    oldX=[list(dom(j,old)) for j in range(i,i+5)]
    X=[list(g) for g in grids[i:i+5]]
    def direct(X):
        null=[];z=0
        for x in X[0]:
            path=[x]
            for a,R in zip(A,X[1:]):
                z+=1
                y,r=divmod(3*path[-1]+1,1<<a)
                if r or y not in R:break
                path.append(y)
            else:null.append(path)
        return null,z
    null,oldSteps=direct(oldX)
    no,steps=direct(X)
    assert not no
    def err(path,a):return [D*y-3*x-1 for x,y,D in zip(path,path[1:],map(lambda j:2**j,a))]
    halves=[[p for p in product(*X[t:t+3]) if err(p,A[t:t+2])==[0,0]] for t in (0,2)]
    assert all(halves)
    paths=[];witness={};allD=set();positive=0;split=None;linked=None
    for path in product(*X):
        e=err(path,A)
        if min(e)>=0:
            positive+=1
            if split is None:split=path
        third,fourth=[e[A.index(a,2)] for a in A[:2]]
        tests=[e[0]==third,e[1]==fourth,min(e[0],third)>=0,min(e[1],fourth)>=0]
        if sum(tests)==3:witness.setdefault(str(tests.index(False)),(path,e))
        F=sum(path[:-1])-4
        C=4*(path[0]-path[-1])+sum((4-2**a)*y for a,y in zip(A,path[1:]))
        assert C-F==-sum(e)
        if len(set(path))==5:allD.add(C-F)
        if tests[0] and tests[1]:
            assert len(set(path))==5
            paths.append([path,e[:2],F,C])
            if min(e)>=0 and not linked:
                z=chain(path)
                if isinstance(z,list):linked=z
    assert split and paths
    E=sorted(set(tuple(p[1]) for p in paths))
    typ=dual(E)
    F={p[2] for p in paths};C={p[3] for p in paths};D=sorted({p[3]-p[2] for p in paths})
    if file.name.startswith('cost'):
        assert typ[0]=='positive' and 0 not in D and 0 in allD
        assert ('gap' if max(D)>0 else 'strict' if max(C)>=min(F) else 'plain')==d['kind']
        if 'chain' in file.name:assert F&C and isinstance(chain(),list)
        if 'link' in file.name:assert F&C and linked
    else:
        assert len(E)>1 and null and all(max(v)>=0 for v in zip(*E)) and typ[0]==d['kind']
    # Equality on the whole cycle without global sign requirements.
    # Alter one or two outside coordinates, keeping the same window and end blocks.
    adjustment=None
    if linked:
        weights=[3-2**w[j-1] for j in range(k)]
        loss=-k-sum(a*x for a,x in zip(weights,linked))
        assert loss>0
        candidates=[j for j in range(h+1,q) if not i-1<=j<=i+5 and weights[j]==1]
        for u in candidates:
            for v in candidates:
                if u==v:continue
                a,b=grids[u],grids[v]
                start=max(0,loss-(b[-1]-linked[v]))
                for t in range(ceil(Q(start,a.step)),ceil(Q(start,a.step))+32):
                    x,y=linked[u]+a.step*t,linked[v]+loss-a.step*t
                    if x not in a or y not in b:continue
                    witness2=linked[:];witness2[u]=x;witness2[v]=y
                    if len(set(witness2))<k:continue
                    assert sum(witness2)-k==sum((4-2**w[j-1])*witness2[j] for j in range(k))
                    adjustment=[loss,u,x,v,y]
                    break
                if adjustment:break
            if adjustment:break
    result=dict(oldNull=null,oldSizes=list(map(len,oldX)),X=X,halves=halves,split=split,
                count=prod(map(len,X)),triples=prod(map(len,X[:3])),positive=positive,paths=paths,E=E,
                certificate=typ,drop=witness,D=D,common=sorted(F&C),oldSteps=oldSteps,steps=steps,
                forward=len(prefix)-1,backward=len(suffix)-1,empty=empty,badD03=bad,free=free,
                chain=chain(),linked=linked,adjustment=adjustment,global_extrema=opt)
    print(file.stem,n,i,len(E),len(paths),typ,sorted(witness),result['count'],steps,
          len(prefix)-1,len(suffix)-1,'chain',isinstance(result['chain'],list),bool(linked),bad)
    return result

if __name__=='__main__':
    data={f.stem:inspect(f) for f in sorted(root.glob('*.json')) if f.stem.startswith(('14','20','cost_'))}
    assert len(data)==16
    for key in ('14Achain','14Bplus','20Aplus','20Bplus'):
        assert isinstance(data[key]['chain'],list) and len(data[key]['drop'])==4
    for key in ('cost_plain','cost_strictlink','cost_gaplink'):
        assert data[key]['linked'] and data[key]['adjustment']
    f=root/'certificates.json'
    if '--save' in sys.argv:f.write_text(json.dumps(data,indent=1)+'\n')
    assert json.loads(f.read_text())==json.loads(json.dumps(data))
