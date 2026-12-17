"""Arithmetic controls, assignment dual and constants of the growing-h proof."""
from fractions import Fraction as Q
import json,sys
from itertools import product,accumulate
from pathlib import Path
from math import gcd

root=Path("research/round35")
if not __debug__:raise RuntimeError('Assertions required')

def cycle_lists(w,X):
    k=len(w)
    result=[]
    for p in product(*X):
        e=[(y<<a)-3*x-1 for x,y,a in zip(p,p[1:]+p[:1],w)]
        assert all(t%(6<<a)==0 for t,a in zip(e,w))
        assert all(x%2 and x%3 and x>=p[0] for x in p)
        F=sum(p)-k
        C=sum((4-2**a)*y for y,a in zip(p[1:]+p[:1],w))
        assert C-F==-sum(e)
        if len(set(p))==k:result.append((p,e,F,C,C-F))
    return result

def dual(w,X,u,v):
    assert all(t>=0 for t in v.values())
    for i,R in enumerate(X):
        assert all(u[i]+v.get(s,0)>=(3-2**w[i-1])*s for s in R)
    return len(w)+sum(u)+sum(v.values())

def models():
    examples={}
    for name,Y,Z in [('negative',[71,83],[125]),('overlap',[71,83,95],[125]),
                     ('gap',[71,83],[125,173]),('positive',[107],[173])]:
        P=cycle_lists([1,1,3],[[47],Y,Z])
        D={t[-1] for t in P}
        assert 0 not in D
        if name!='positive':assert any(min(t[1])>=0 for t in P)
        examples[name]=P
    X=[[79],[119,323],[179,323],[293,389]]
    w=[1,1,1,4]
    P=cycle_lists(w,X)
    bound=dual(w,X,[-13*79,119,179,389],{323:204})
    assert bound==max(t[-1] for t in P)==-132
    assert min(t[2] for t in P)<=max(t[3] for t in P)
    assert any(min(t[1])>=0 for t in P)
    examples['dual79']=P
    assert sum(4*x-3*x-1 for x in [47,59,173])==276
    assert cycle_lists([1,1,3],[[47],[59],[173]])[0][1]==[-24,168,-144]
    assert 3*7+1==22 and 3*11+1==34 and 22+34==56
    assert 3*5+7==2*11 and 3*11+7==8*5
    for c,Z in [(5,[19,31,49]),(1,[Q(19,5),Q(31,5),Q(49,5)])]:
        assert all(3*x+c==d*y for x,y,d in zip(Z,Z[1:]+Z[:1],[2,2,8]))
    return examples

def transfer():
    h=4381
    while True:
        t=3**h
        j=t.bit_length()-1
        if 2000*t<2001*2**j:break
        h+=1
    assert j-((3**(h-1)).bit_length()-1)==2
    print('near-unit h',h,'sum',j)
    for K in 'AB':
        d=json.loads(Path('research/round34',K+'.json').read_text())
        i,n,w=d['i'],d['n'],d['w']
        S=list(accumulate(w,initial=0))
        assert w[i+4]==2 and max(w[:i+5])<=5
        assert min(Q(3**r,2**S[r]) for r in range(1,i+6))>1
        for r in range(i,i+5):
            T=Q(3**r,2**S[r])
            low=T*(n+Q(r,3))
            assert int(low)==int(T*n*(1+Q(1,3*n))**r)
            assert int(low)==int(T*(n+Q(1001,1000)*Q(r,3)))
        free=next(j for j in range(14,i-3) if
                  3**j*j>6*2**S[j]*(6<< (w[j]+w[j+1])))
        print(K,'free edge',free,w[free:free+2])
        # Example CRT representative for the entire exact prefix and continuation.
        pref=[(3**(a+1)).bit_length()-(3**a).bit_length() for a in range(h)]
        assert set(pref)=={1,2} and pref[-1]==2 and [1,1] not in [pref[a:a+2] for a in range(h-1)]
        m=2**(S[i+5]+1)
        x=n
        for b in reversed(pref):
            m<<=b
            x=((x<<b)-1)*pow(3,-1,m)%m
        d3=3**(h+9)
        N=x+m*((1-x)*pow(m,-1,d3)%d3)+m*d3
        assert N>d3 and N%d3==1
        x=N
        for b in pref:
            x,r=divmod(3*x+1,1<<b)
            assert not r and x>N and x%2
        assert (x-n)%2**(S[i+5]+1)==0 and Q(x,N)<Q(1001,1000)
        print(K,'CRT bits',N.bit_length())
    return h

def main():
    data=dict(models=models(),h=transfer())
    file=root/'models.json'
    if '--save' in sys.argv:file.write_text(json.dumps(data,indent=1)+'\n')
    assert json.loads(file.read_text())==json.loads(json.dumps(data))

if __name__=='__main__':main()
