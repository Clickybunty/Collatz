"""Run with Python 3.13, NumPy 2.3.2 and Matplotlib 3.10.8."""
from pathlib import Path
from math import isqrt, log2, pi
from collections import Counter
import csv
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection

OUT = Path(__file__).resolve().parent
LIMITS = [1000, 10000, 100000]
phi = (1+5**.5)/2
gold = 1-1/phi
ink, blue, red, green, yellow = '#173044','#276ba0','#bf4938','#007867','#ecaa21'
plt.rcParams.update({'text.color':ink,'axes.edgecolor':'#cbd6da',
                     'font.size':10,'axes.spines.top':False,'axes.spines.right':False})

def save(fig, name):
    fig.savefig(OUT/(name+'.png'), dpi=150, bbox_inches='tight', pad_inches=.08)
    plt.close(fig)

def table(name, header, rows):
    with (OUT/(name+'.csv')).open('w',newline='',encoding='utf8') as f:
        w = csv.writer(f,lineterminator='\n')
        w.writerow(header.split())
        w.writerows(rows)

def step(x):
    y = 3*x+1
    a = (y & -y).bit_length()-1
    return y >> a, a

def trajectory(n):
    x = n
    peak = x
    c = 0
    while x%2 == 0:
        c += 1
        x //= 2
    xs, word = [x], []
    while x != 1:
        peak = max(peak,3*x+1)
        x,a = step(x)
        xs.append(x)
        word.append(a)
        c += 1+a
        assert c < 10000
    return xs,word,(peak,c,max(xs),len(word))

def mask(word):
    s = b = 0
    for a in word:
        b = 3*b + (1<<s)
        s += a
    m,d = 2<<s,3**len(word)
    x = ((1<<s)-b)*pow(d,-1,m)%m
    y = x
    for a in word:
        y,r = step(y)
        assert r == a
    assert (y<<s) == d*x+b
    return x,m,y,y%d,d

def blocks():
    rows = []
    for l in range(1,13):
        s = (3**l).bit_length()-1
        def extend(w,t):
            j = len(w)+1
            if j == l:
                yield w+[s-t]
                return
            for u in range(t+1,s-(l-j)+1):
                if 1<<(s-u) > 3**(l-j):
                    yield from extend(w+[u-t],u)
        for word in extend([],0):
            assert sum(word)==s and all(3**i < 2**sum(word[-i:]) for i in range(1,l))
            rows.append([l,s,'-'.join(map(str,word)),*mask(word)])
        assert any(row[0]==l for row in rows) == (2*3**l <= 3<<s)
    table('blocks','l S word x modulus y residue3 power3',rows)
    print(Counter(r[0] for r in rows))

def ulam(N):
    z = [0j,0j]
    d = 1
    for k in range(1,N):
        for _ in range(2):
            for _ in range(k):
                z.append(z[-1]+d)
                if len(z)>N:
                    return np.array(z)
            d *= 1j

def panel():
    fig,ax = plt.subplots(figsize=(4,4))
    ax.set_aspect('equal')
    ax.axis('off')
    return fig,ax

def atlas(N, groups):
    n = np.arange(N+1)
    coords = {'Gold': np.sqrt(n)*np.exp(2j*pi*n*gold),
              'Sacks': np.sqrt(n)*np.exp(2j*pi*np.sqrt(n)),
              'Ulam': square[:N+1]}
    odd,P,F,Q = [groups[k] for k in ('odd','P','F','FP')]
    y = np.array([step(int(x))[0] for x in odd])
    deg = np.bincount(y[y<=N],minlength=N+1)
    for k,g in groups.items():
        z = coords['Gold'][g]
        h = np.histogram(np.angle(z)%(2*pi),bins=12,range=(0,2*pi))[0]
        r = np.histogram(np.sqrt(g/N),bins=5,range=(0,1.000000001))[0]
        cells = np.histogram2d(z.real,z.imag,bins=16,range=[[-N**.5,N**.5]]*2)[0]
        geom.append([N,k,len(g),round(abs(np.mean(z/abs(z))),6),int(cells.max()),
                     round(deg[g].mean(),5),*h,*r,*np.bincount(g%8,minlength=8)])
        vals = np.array([stats[i] for i in g])
        a = Counter(step(int(i))[1] for i in g if i%2)
        data.append([N,k,len(g),sum(a.values()),a[1],a[2],a[3],sum(v for j,v in a.items() if j>3),
                     *vals.mean(0).round(3),*vals.max(0)])
    for name in ['G01','G02','G03','G04C','G04U','V01','V02','V03','V04','V05','V06','Sacks','Ulam']:
        system = {'V04':'Sacks','V05':'Ulam','Sacks':'Sacks','Ulam':'Ulam'}.get(name,'Gold')
        z = coords[system]
        fig,ax = panel()
        lim = max(abs(z.real).max(),abs(z.imag).max())*1.03
        ax.set(xlim=(-lim,lim),ylim=(-lim,lim))
        size = 140/N**.6
        ax.scatter(z[1:].real,z[1:].imag,s=size,c='#d8e0e4',linewidths=0)
        if name.startswith(('V','G04')):
            i,j = (n[1:],np.where(n[1:]%2,3*n[1:]+1,n[1:]//2)) if name=='G04C' else (odd,y)
            ok = j<=N
            lines = np.stack([z[i[ok]],z[j[ok]]],axis=1)
            ax.add_collection(LineCollection(np.stack([lines.real,lines.imag],axis=2),
                              colors=ink,lw=.35,alpha=.065*(1000/N)**.58))
            # Highlight every in-window edge of the orbit from 27.
            x = 27
            while x!=1:
                b = (3*x+1 if x%2 else x//2) if name=='G04C' else step(x)[0]
                if max(x,b)<=N:
                    t = z[[x,b]]
                    ax.plot(t.real,t.imag,color=green,lw=.65)
                x = b
        def points(g,col,s,marker):
            ax.scatter(z[g].real,z[g].imag,s=s,c=col,marker=marker,linewidths=0,
                       zorder={'o':1.5,'D':3,'*':4}[marker])
        if name in ['G02','V02','V04','V05','V06','Sacks','Ulam']:
            points(P,blue,6*size,'o')
        if name in ['G01','V01','V06']:
            points(F,red,33,'D')
        if name in ['G03','V03','V06']:
            points(Q,yellow,90,'*')
        save(fig,name+'-'+str(N))

def transitions(N):
    counts = Counter()
    runs = Counter()
    for x in range(3,N+1,2):
        y,a = step(x)
        b = step(y)[1]
        typ = lambda u: '1' if u==1 else ('P' if prime[u] else 'C')
        counts[typ(x),typ(y),a,'12' if (a,b)==(1,2) else 'other'] += 1
        if prime[x]:
            j = 0
            while x>1 and isprime(x):
                x = step(x)[0]
                j += 1
            runs[j] += 1
    for key,v in sorted(counts.items()):
        trans.append([N,*key,v])
    print(N,runs)
    for j,v in sorted(runs.items()):
        chains.append([N,j,v])

def isprime(x):
    return prime[x] if x<len(prime) else all(x%i for i in range(2,isqrt(x)+1))

def control(g,pool,seed):
    rng = np.random.default_rng(seed)
    result = []
    for j in range(17):
        count = np.count_nonzero((g>>j)==1)
        options = pool[(pool>>j)==1]
        result.extend(rng.choice(options,count,replace=False))
    return np.array(result)

if __name__ == '__main__':
    blocks()
    M = max(LIMITS)
    prime = np.ones(2*M+1,dtype=bool)
    prime[:2] = False
    for i in range(2,isqrt(2*M)+1):
        if prime[i]:
            prime[i*i::i] = False
    fib = [1,2]
    while fib[-1]+fib[-2]<=M:
        fib.append(fib[-1]+fib[-2])
    square = ulam(M)
    stats = {i:trajectory(i)[2] for i in range(1,M+1)}
    geom,data,trans,chains = [],[],[],[]
    for N in LIMITS:
        alln = np.arange(1,N+1)
        P = alln[prime[alln]]
        F = np.array([x for x in fib if x<=N])
        FP = F[prime[F]]
        odd = alln[::2]
        C = odd[(odd>1)&~prime[odd]]
        # From 32 onwards each sampled bin has enough odd composites.
        groups = dict(odd=odd,P=P,Po=P[1:],C=C,F=F,FP=FP,
                      P32=P[P>=32],Cmatch=control(P[P>=32],C,N),
                      Fmatch=control(F,alln,N+1),FPmatch=control(FP,P,N+2))
        atlas(N,groups)
        transitions(N)
    table('geometry','N group count resultant maxCell meanIn '+' '.join(
        prefix+str(i) for prefix,m in [('angle',12),('radius',5),('mod',8)] for i in range(m)),geom)
    table('metrics','N group count odd a1 a2 a3 a4plus meanPeakC meanStepsC meanPeakU meanStepsU maxPeakC maxStepsC maxPeakU maxStepsU',data)
    table('transitions','N from to depth prefix count',trans)
    table('chains','N initialPrimeRun count',chains)
