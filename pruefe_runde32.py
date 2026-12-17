"""Exact classical trajectories through the first repeated state."""
import csv
from fractions import Fraction as F
from math import gcd
from pathlib import Path
from matrix32 import require

out = Path('research/round32')
out.mkdir(parents=True,exist_ok=True)


def factor(n):
    p = 2
    while p*p<=n:
        if n%p == 0:
            e=0
            while n%p == 0:
                e+=1
                n//=p
            yield p,e
        p+=1
    if n>1:
        yield n,1


def valuation(x,p):
    e=0
    while x%p==0:
        e+=1
        x//=p
    return e


def run(n,writer):
    x=n
    t=k=s=P=0
    op='start'
    seen=set()
    f=list(factor(n))
    word=''
    events={}
    near=(4*n,0)
    prior=None
    while True:
        g=gcd(x,n)
        D=n//g
        L=n*(2**s-3**k)
        require(2**s*x==3**k*n+P and g==gcd(P,n) and D==F(x,n).denominator)
        if t:
            near=min(near,(abs(x-4*n),t))
            if x<n:
                events.setdefault('tau',t)
            if g>1:
                events.setdefault('any',t)
            if g==n:
                events.setdefault('sigma',t)
                m=x//n
                if m>=4 and m&(m-1)==0:
                    events.setdefault('theta',t)
            if x==n:
                events.setdefault('return',t)
            for p,e in f:
                if x%p==0:
                    events.setdefault(p,t)
                if x%p**e==0:
                    events.setdefault((p,e),t)
        if x%2:
            if prior is not None:
                require(gcd(prior,x)==1)
            prior=x
        writer.writerow([n,t,op,x,x%n,g,D,str(F(x,n)),k,s,P,L,str(F(P,2**s)),
                         str(F(L,n*2**s)),str(F(P,3**k*n)),
                         '|'.join(f'{p}:{min(e,valuation(x,p))}' for p,e in f)])
        if x in seen:
            break
        seen.add(x)
        if x%2:
            op='A'
            P=3*P+2**s
            x=3*x+1
            k+=1
        else:
            op='H'
            x//=2
            s+=1
        word+=op
        t+=1
        require(t<10000)
    require(x in (1,2,4))
    return [n,'*'.join(f'{p}^{e}' for p,e in f) or '1',
            *[events.get(i,'inf') for i in ('any','sigma','theta','return','tau')],
            '|'.join(f"{p}:{events.get(p,'inf')}/{events.get((p,e),'inf')}" for p,e in f),
            *near,t,word]


def scan(n):
    x=n
    first=None
    for t in range(1,10001):
        x=3*x+1 if x%2 else x//2
        if x<n and first is None:
            first=t
        if x%n==0:
            return n,t,x//n,first is None
        if x==1:
            return
    raise ArithmeticError(n)


if __name__=='__main__':
    with open('filtered_collatz_results.csv',encoding='utf-8-sig') as file:
        old=[int(row['n']) for row in csv.DictReader(file)]
    cases=[1,3,5,7,9,11,13,19,25,27,31,47,55,83,91,121,125,175,245,293,347,
           671,1087,1247,1919,2687,4223,4991,19151,old[0],old[1]]
    require(all(n%2 for n in cases))
    with (out/'states.csv').open('w',newline='') as detail, (out/'events.csv').open('w',newline='') as summary:
        a,b=csv.writer(detail,lineterminator='\n'),csv.writer(summary,lineterminator='\n')
        a.writerow('N t step x R gcd D ratio odd halves P L Delta deficit_relative Delta_over_A u'.split())
        b.writerow('N factor first_factor sigma theta return tau first_p_and_full_power min_dist4 first_at_min end operations'.split())
        for n in cases:
            row=run(n,a)
            b.writerow(row)
            print(row[:11])
    hits=[h for n in range(3,100000,2) if (h:=scan(n))]
    print('scan',hits)
    print('historical',len(old),'odd',sum(n%2 for n in old))
    print('historical hits',[h for n in old if n>1 and n%2 and (h:=scan(n))])
    require(hits[0]==(31,20,10,True))
