"""Round 43. Run from root with Python 3, assertions enabled."""
from research42 import affine, words, safe, step
from pathlib import Path
from collections import Counter
import json

out = Path('research/round43')
out.mkdir(exist_ok=True)
H, D, T = 7000, 4096, 2187

def rules(n):
    return ''.join(k for k, ok in zip('ABCDE', (
        n%2==0, n%4==1, n%2 and n%3==2, n%2 and n%9==4, n%16==3)) if ok)

def table(m):
    groups = {}
    for n in range(m):
        key = rules(n) if m==144 else rules(n).replace('E','')
        groups.setdefault(key or '-', []).append(n)
    return groups

def test_barrier():
    checks = []
    for u in range(2,7):
        for I in range(u,11):
            for R in range(1,7):
                w = (1,)*(u-1)+(2,)+(1,)*(I-u)
                a,c = affine(w)
                d = 2**(a+1)
                r = ((2**a-c)*pow(3**I,-1,d))%d
                n = r+d*((1-r)*pow(d,-1,3**R)%3**R)
                assert n%3**R==1 and (n+1)&-(n+1)==2**u
                y = n
                for i in range(I+1):
                    assert not smaller(n,y,i+R)
                    if i<I:
                        y,h = step(y)
                        assert h==w[i]
                checks.append([u,I,R,n])
    return checks

def smaller(n,y,b):
    if y<n: return True
    if not b or y%3==0: return False
    x = ((2 if y%3==2 else 4)*y-1)//3
    while (x+1)*2**(b-1)<=n*3**(b-1):
        if smaller(n,x,b-1): return True
        x = 4*x+1
    return False

def coverage():
    pairs = Counter()
    witnesses = []
    residues = Counter()
    for j in range(1,8):
        top = 2**(3**j).bit_length()
        assert (3*H+1)**j < top*H**j
        assert top*((H+1)*2**j-3**j) >= 3**j*H*2**j
    for u in words(7,11):
        if not safe(u): continue
        a,c = affine(u)
        d = 2**(a+1)
        r = (2**a-c)*pow(3**7,-1,d)%d
        cells = [None]*T
        for i in range(8):
            A,C = affine(u[:i])
            for b in range(1,8):
                for w in words(b,(3**b).bit_length()-1):
                    S,B = affine(w)
                    P,Q,E = 2**S*3**i,2**A*3**b,2**S*C-2**A*B
                    g = 3**min(i,b)
                    if E%g: continue
                    if P>Q:
                        assert (P-Q)*H+E>=0
                        continue
                    if P==Q and E>=0: continue
                    assert (Q-P)*H>E and P*H+E>0
                    m = 3**b//g
                    t = (-E//g*pow(P//g,-1,m))%m
                    for j in range(t,T,m):
                        if cells[j] is None: cells[j]=(i,b,w)
        for j,cert in enumerate(cells):
            key = 'open' if not cert else '%d,%d'%cert[:2]
            pairs[key]+=D//d
            if not cert: residues[j%9]+=D//d
            if cert and 7 in cert[:2] and j%3==0 and len(witnesses)<10:
                n = r+d*((j-r)*pow(d,-1,T)%T)
                if n<H: n+=d*T
                y=n
                for _ in range(6):
                    assert not smaller(n,y,6)
                    y=step(y)[0]
                if smaller(n,y,6): continue
                witnesses.append([n,u,cert])
    pairs['direct']=D*T//2-sum(pairs.values())
    return dict(pairs=pairs,openBy9=residues,newExamples=witnesses)

if __name__=='__main__':
    data = dict(m36=table(36),m144=table(144),tests=test_barrier(),seven=coverage())
    print(data['seven'],data['m144'])
    (out/'results.json').write_text(json.dumps(data,indent=2)+'\n')
