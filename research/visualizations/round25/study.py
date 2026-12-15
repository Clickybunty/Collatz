"""Runde 25. Python 3.13, Matplotlib 3.10.8. No network or random inputs."""
import csv
from decimal import Decimal, localcontext
from fractions import Fraction as F
from itertools import product
from hashlib import sha256
from math import isqrt, log2
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

OUT = Path(__file__).resolve().parent
OLD = OUT.parent/'round24'
INK, GREEN, RED, BLUE, GOLD = '#18324c','#007865','#c44528','#315d9c','#be7915'
plt.rcParams.update({'axes.spines.top': False, 'axes.spines.right': False,
                     'axes.edgecolor': '#a0aebb', 'text.color': INK, 'font.size': 10})


def write(name, header, rows):
    with (OUT/name).open('w', encoding='utf8', newline='') as f:
        w = csv.writer(f, lineterminator='\n')
        w.writerow(header.split())
        w.writerows(rows)


def step(x):
    t = 3*x+1
    a = (t & -t).bit_length()-1
    return t >> a, a


def orbit(n):
    x, w = [n], []
    while x[-1] != 1:
        y,a = step(x[-1])
        x.append(y)
        w.append(a)
        assert len(w) < 10000
    return x,w


def example():
    def options():
        for n in range(3,100000,2):
            x,_ = orbit(n)
            if max(x) < 5*n:
                crossings = sum((a-n)*(b-n)<0 for a,b in zip(x,x[1:]))
                near = sum(10*abs(a-n)<=n for a in x[1:])
                yield crossings, near, -F(max(x),n), n
    return max(options())


def prefix(w):
    s,b,p = 0,0,1
    for a in w:
        b = 3*b+(1<<s)
        s += a
        p *= 3
        mod = 2<<s
        r = ((1<<s)-b)*pow(p,-1,mod)%mod
        yield s,b,p,r


def draw():
    with (OLD/'orbit.csv').open() as f:
        old = list(csv.DictReader(f))
    x,w = orbit(27)
    assert x == [int(row['x']) for row in old]
    mins = [i for i,row in enumerate(old) if int(row['minThrough32'])]
    assert mins == [i for i in range(33) if all(3**(j-i)>2**sum(w[i:j])
                                                for j in range(i+1,33))]
    cross,near,_,n = example()
    print('Example',n,cross,near)
    data = []
    for start in [27,n]:
        x,w = orbit(start)
        for i,(s,b,p,r) in enumerate([(0,0,1,1),*prefix(w)]):
            y = x[i]
            q = F(y,start)
            assert q == F(p,1<<s)+F(b,start<<s)
            assert (b+(p-(1<<s))*start)%(2<<s)==0
            assert (start-r)%(2<<s)==0
            data.append([start,i,y,w[i] if i<len(w) else '',s,b,q,q-1,
                         F(p,1<<s),F(b,start<<s),r,int(start==27 and i in mins)])
    write('orbits.csv','n i x depth A B Q epsilon main addition rep min27through32',data)
    for logs in [False,True]:
        fig,axes = plt.subplots(2,1,figsize=(11,6.6))
        fig.subplots_adjust(left=.085,right=.97,bottom=.15,top=.93,hspace=.48)
        for ax,start in zip(axes,[n,27]):
            x,w = orbit(start)
            values = [log2(a/start) if logs else 100*a/start for a in x]
            line = 0 if logs else 100
            ax.axhline(line,color=INK,lw=1.6,ls='--')
            ax.grid(axis='y',alpha=.16)
            for i,a in enumerate(w):
                ax.plot([i,i+1],values[i:i+2],color=GREEN if a==1 else RED,
                        lw=2,marker='.',markersize=4)
                if a>=4 and logs:
                    ax.annotate('a='+str(a),(i,values[i]),xytext=(4,9),
                                textcoords='offset points',color=RED,fontsize=8,
                                bbox=dict(fc='white',ec='none',pad=.3))
                elif a>=4:
                    ax.scatter(i,values[i],marker='v',c=RED,s=44,zorder=3)
            if start==27:
                ax.scatter(mins,[values[i] for i in mins],s=56,edgecolors=BLUE,
                           facecolors='none',lw=1.4,zorder=4)
                ax.axvline(32,color=BLUE,lw=.8,ls=':')
                title = '27   /   Fenster bis Schritt 32, danach Fortsetzung bis 1'
            else:
                ids = [i for i,u in enumerate(x) if i and 10*abs(u-start)<=start]
                ax.scatter(ids,[values[i] for i in ids],s=38,c=GOLD,marker='D',zorder=4)
                title = f'{n:,}   /   {cross} Seitenwechsel, {near} erneute Treffer im Band 90–110 %'.replace(',',' ',1)
            ax.set(title=title,ylabel='log₂ Q' if logs else 'Q in Prozent',xlim=(-.5,len(w)+.7))
            ax.margins(y=.16)
            ax.text(.99 if logs else .07,line,'100 %',transform=ax.get_yaxis_transform(),ha='right',
                    va='bottom',fontsize=9,bbox=dict(facecolor='white',edgecolor='none',pad=.3))
        if not logs:
            # At 27 the full peak is 11396 %. Keep a separate local view in the log plot.
            axes[1].set_yticks([0,3000,6000,9000,12000])
        axes[1].set_xlabel('U-Schritte ab dem jeweiligen Referenzwert')
        fig.legend([Line2D([],[],c=GREEN),Line2D([],[],c=RED),
                    Line2D([],[],c=RED,marker='v' if not logs else '.',ls=''),
                    Line2D([],[],color=GOLD,marker='D',ls=''),
                    Line2D([],[],color=BLUE,marker='o',mfc='none',ls='')],
                   ['Tiefe 1','Tiefe ab 2','Ab 4 beschriftet' if logs else 'Tiefe ab 4',
                    'Nähe zu 100 %','Endliche Minima von g'],
                   loc='lower center',frameon=False,ncol=5)
        fig.savefig(OUT/('log.png' if logs else 'relative.png'),dpi=150)
        plt.close(fig)


def survival():
    # Count compositions with 2^S < 3^j at every prefix j.
    counts = {0:1}
    rows = []
    all_u = [F(1)]
    last_p = last_u = F(1)
    for k in range(1,513):
        new = {}
        running = 0
        m = (3**k).bit_length()-1
        for s in range(k,m+1):
            running += counts.get(s-1,0)
            new[s] = running
        counts = new
        p = sum(F(c,2**s) for s,c in counts.items())
        q = sum(F(c*3**k,4**s) for s,c in counts.items())
        # Conditional mean of L on first exit at k, with the geometric overshoot.
        assert last_u-q == (last_p-p)*F(2*3**k,3*2**(m+1))
        all_u.append(q)
        last_p,last_u = p,q
        if k & (k-1):
            continue
        assert 0 < p <= q <= 1
        rows.append([k,sum(counts.values()),p,q,q-F(2,3)*p])
        with localcontext() as ctx:
            ctx.prec = 22
            print(k,*[Decimal(t.numerator)/t.denominator for t in (p,q,q-F(2,3)*p)])
    write('survival.csv','k words P Ptilt lowerLimit',rows)
    assert F('0.5067342621900415') < rows[-1][-1] < q < F('0.5067342621900419')
    fig,ax = plt.subplots(figsize=(8,3.8),layout='constrained')
    ks = [r[0] for r in rows]
    for j,c,label in [(2,GREEN,'Anteil der Starts'),(3,BLUE,'Anteil an der Summe von Q')]:
        ax.plot(ks,[100*float(r[j]) for r in rows],marker='o',color=c,label=label)
    ax.set_xscale('log',base=2)
    ax.set_xticks(ks,labels=ks)
    ax.set(ylim=(-3,80),xlabel='Präfixlänge k',ylabel='Prozent',
           title='Alle Hauptgewinne bis k positiv · Grenzwerte über Starts')
    ax.legend(frameon=False,loc='center right')
    ax.grid(axis='y',alpha=.18)
    fig.savefig(OUT/'weights.png',dpi=150)
    plt.close(fig)
    with (OLD/'blocks.csv').open() as f:
        blocks = list(csv.DictReader(f))
    assert len(blocks)==3331
    mass = [F(0)]*13
    for row in blocks:
        w = list(map(int,row['word'].split('-')))
        s,b,p,r = list(prefix(w))[-1]
        assert s==int(row['S']) and r==int(row['x']) and p>1<<s
        assert F(p*r+b,r<<s)==F(int(row['y']),r)>1
        mass[len(w)] += F(p,4**s)
    for k in range(1,13):
        assert all_u[k] == sum(mass[i]*all_u[k-i] for i in range(1,k+1))


def trials():
    # Exact means with common denominator for all odd n <= 8191.
    from math import lcm
    size = 4096
    den = lcm(*range(1,2*size,2))
    sums = [0]*8
    split = [0]*8
    count = [0]*8
    for n in range(1,2*size,2):
        x = n
        first = step(x)[1]
        for j in range(8):
            x,a = step(x)
            val = x*(den//n)
            sums[j] += val
            if first==1:
                split[j] += val
            count[j] += x>n
    write('means.csv','k X Qmean firstDepthOneShare above',
          [[i+1,size,str(F(v,den*size)),str(F(split[i],v)),count[i]] for i,v in enumerate(sums)])
    print('Means',[(round(v/(den*size),6),round(split[i]/v,6)) for i,v in enumerate(sums)])


def model():
    # Differences of floor(i*(sqrt(2)-1)), evaluated by integer square roots.
    z = [isqrt(2*i*i)-i for i in range(258)]
    w = [1+y-x for x,y in zip(z,z[1:])]
    assert all(1<=a<=2 for a in w) and (2,2) not in zip(w,w[1:])
    rows = []
    prev = None
    for k,(s,b,p,r) in enumerate(prefix(w),1):
        assert (1<<s)<p
        d = F(b,p*r)
        if k>=3:
            assert (r==last and d>prev) or (r>last and 5*d<4*prev)
        if k<=64 or k%32==0:
            rows.append([k,w[k-1],s,r,d])
        last,prev = r,d
    write('model.csv','k lastDepth S rep relativePremium',rows)
    for l in range(1,129):
        assert len({tuple(w[i:i+l]) for i in range(l+2)})<=l+1
    print('Model',rows[:6])


def check_contexts():
    # All words of eight blocks, including the following first depth 1.
    # For equal past/future compare the valuations at the two central starts.
    checks = [0,0]
    for blocks in product([(1,), (1,2)],repeat=8):
        w = sum(blocks,())+(1,)
        x = list(prefix(w))[-1][-1]
        nodes = [x]
        for block in blocks:
            m = (x+1)//4
            assert x%4==3
            for expected in block:
                x,a = step(x)
                assert a==expected
            assert x%4==3
            t = (x+1)//4
            if len(block)==1:
                assert 2*t==3*m
            else:
                assert 8*(t+1)==9*(m+1)
            nodes.append(x)
        for j in range(1,9):
            for i in range(j):
                gap = nodes[j]-nodes[i]
                assert gap>0
                s = 0
                for d in range(8-j):
                    if blocks[i+d]!=blocks[j+d]:
                        assert gap%(2**(s+3))==2**(s+2)
                        checks[0] += 1
                        break
                    s += sum(blocks[i+d])
                h = 0
                for d in range(1,i+1):
                    if blocks[i-d]!=blocks[j-d]:
                        assert gap%3**h==0 and gap%3**(h+1)!=0
                        checks[1] += 1
                        break
                    h += len(blocks[i-d])
    print('Context comparisons',checks)


def run():
    draw()
    survival()
    trials()
    model()
    check_contexts()
    return {f.name:sha256(f.read_bytes()).hexdigest() for f in OUT.iterdir()
            if f.suffix in ('.csv','.png')}


if __name__ == '__main__':
    first = run()
    second = run()
    assert first==second and len(first)==7
    print('SHA256',first)
