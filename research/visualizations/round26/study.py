"""Python 3.13, matplotlib. Execute with python study.py or python study.py --check."""
from pathlib import Path
from fractions import Fraction as F
from math import log2
import csv
import hashlib
import io
import sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parent
STARTS = (7, 9, 11, 19, 23, 25, 27, 37)
CHECK = '--check' in sys.argv


def save(name, value):
    data = value if isinstance(value, bytes) else value.encode()
    path = ROOT / name
    if CHECK:
        assert data == path.read_bytes(), name
    else:
        path.write_bytes(data)
    print(name, hashlib.sha256(data).hexdigest())


def step(x):
    y = 3*x+1
    a = (y & -y).bit_length()-1
    return y, a, y >> a


def predict(n, k, target):
    # Minimal s >= k with low(s) <= target, for k >= 1 and target > 1.
    p = 3**k
    c = 3*(p*(n+1)-2**k)
    s = max(k, ((c-1)//(target-1)).bit_length())
    below = max(0, target-(1+F(3*p*n+p, 2**s)+3*(F(3, 2)**(k-1)-1)))
    bound = min(below, 1+F(c, 2**(s-1))-target) if s > k else below
    h = -(-bound.numerator//bound.denominator)
    grid = min(h+(sign*(target-y)-h)%18 for sign in (-1, 1) for y in (4, 16))
    return s, h, grid


def study():
    output = io.StringIO()
    writer = csv.writer(output, lineterminator='\n')
    writer.writerow('k starts positive_raw positive_grid positive_fixed_sum actual_min max_grid'.split())
    for k in range(1, 13):
        raw = grid = fixed = maximum = 0
        minimum = 10**9
        for n in range(3, 10000, 2):
            target = 4*n
            cut, h, g = predict(n, k, target)
            x, s, b, weighted = n, 0, 0, 0
            for i in range(k):
                weighted = 4*weighted+2**s*(x-1)
                b = 3*b+2**s
                _, a, x = step(x)
                s += a
            y = 3*x+1
            assert 2**s*y == 4**(k+1)*n-4*weighted-2**s*(x-1)
            assert 2**s*x == 3**k*n+b and y%18 in (4, 16)
            l = 3**k-2**k
            u = 3**(k-1)+2**(s-k+1)*(3**(k-1)-2**(k-1))
            assert l <= b <= u
            z = (target-1)*2**s-3**(k+1)*n
            f = max(0, z-3*u, 3*l-z)
            assert f <= abs(target-y)*2**s and 0 <= h <= g <= abs(target-y)
            assert (s >= cut) == (3*l <= z)
            raw += h > 0
            grid += g > 0
            fixed += f > 0
            minimum = min(minimum, abs(target-y))
            maximum = max(maximum, g)
        writer.writerow([k, 4999, raw, grid, fixed, minimum, maximum])
    save('scan.csv', output.getvalue())


def minima():
    output = io.StringIO()
    writer = csv.writer(output, lineterminator='\n')
    writer.writerow(['k', 'cross', 'cutoff', 'checked', 'min_abs', 'witness', 'signed'])
    for k in range(1, 21):
        p = 3**k
        s = (3*p).bit_length()-2
        assert 2**(s+1) < 3*p < 2**(s+2) and s > k
        left = F(3*p, 2**(s-1))-4
        right = 4-F(3*p, 2**s)
        c = F(p, 2**s)+3*F(3, 2)**(k-1)-2
        cut = int(max(8/left, (8+c)/right, 3))
        assert left*(cut+1)>8 and right*(cut+1)-c>8
        best = (9, None, None)
        for n in range(3, cut+1, 2):
            x = n
            for _ in range(k):
                x = step(x)[2]
            d = 4*n-(3*x+1)
            best = min(best, (abs(d), n, d)) if abs(d) <= 8 else best
        assert best[0] <= 8
        writer.writerow([k, s, cut, (cut-1)//2, *best])
    save('minima.csv', output.getvalue())


def examples():
    output = io.StringIO()
    writer = csv.writer(output, lineterminator='\n')
    writer.writerow('N k x A B a Y j z T D abs_D d z_over_T log2_exact log2_approx Q'.split())
    md = ['# Alle Übergänge bis zum ersten Erreichen der 1', '',
          'T = 4N. Die Spalten D, d und L gelten für Y. L ist log₂ des angegebenen Bruchs. '
          'H ist die erste Hälfte, U der ungerade Folgewert. Alle Teilschritte stehen in [steps.csv](steps.csv).', '']
    fig, axes = plt.subplots(4, 2, figsize=(13, 12), layout='constrained')
    for ax, n in zip(axes.flat, STARTS):
        t = 4*n
        md.extend([f'## N = {n}, T = {t}', '',
                   '| k | x | A | a | Y | H | U | D | d | L |',
                   '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'])
        k = s = b = 0
        x = n
        ds = []
        while x != 1:
            y, a, u = step(x)
            assert 2**s*x == 3**k*n+b
            for j in range(a+1):
                z = y >> j
                r = F(z, t)
                writer.writerow([n,k,x,s,b,a,y,j,z,t,t-z,abs(t-z),1-r,r,
                                 f'log2({r})',f'{log2(r):.9f}',F(x,n)])
            ds.append(t-y)
            md.append(f'| {k} | {x} | {s} | {a} | {y} | {y//2} | {u} | {t-y} | {F(t-y,t)} | log₂({F(y,t)}) |')
            if x == 17 and n in (7, 9):
                assert (y, y//2, u, t-y//2) == (52, 26, 13, 2 if n == 7 else 10)
            k, s, b, x = k+1, s+a, 3*b+2**s, u
        md.append('')
        ax.axhline(0, color='#16304b', lw=1.6)
        ax.plot(ds, color='#596e80', lw=1)
        ax.scatter(range(k), ds, c=['#b43d25' if d < 0 else '#007665' for d in ds], s=23)
        ax.set_title(f'N = {n}    ·    4N = {t}', loc='left', weight='bold')
        ax.set_ylabel('D = 4N − Y')
        ax.set_xlabel('k')
        ax.set_xticks(range(0, k, max(1, (k+8)//9)))
        ax.grid(axis='y', alpha=.17)
        sec = ax.secondary_yaxis('right', functions=(lambda d,t=t: 100*(1-d/t),
                                                     lambda p,t=t: t*(1-p/100)))
        sec.set_ylabel('Y / (4N) in %')
        sec.set_yticks([100, 2000, 4000, 6000, 8000] if n == 27 else range(0, 201, 25))
    fig.suptitle('Direkt nach 3x + 1    |    Unter der Nulllinie liegt Y über 100 %', fontsize=16)
    buf = io.BytesIO()
    fig.savefig(buf, format='png', dpi=140)
    save('distance.png', buf.getvalue())
    save('steps.csv', output.getvalue())
    save('tables.md', '\n'.join(md).rstrip()+'\n')


def zoom():
    fig, axes = plt.subplots(1, 2, figsize=(11, 4), layout='constrained')
    for ax, n in zip(axes, (7, 9)):
        y, a, _ = step(17)
        values = [y >> j for j in range(a+1)]
        ax.axhline(100, color='#16304b', lw=1.5)
        ax.set_title(f'N = {n}    ·    100 % = {4*n}', loc='left', weight='bold')
        ax.plot([100*z/(4*n) for z in values], 'o-', color='#007665')
        for j, z in enumerate(values):
            ax.annotate(f'{z}   (D = {4*n-z:+d})', (j,100*z/(4*n)), xytext=(0,10),
                        textcoords='offset points', ha='center')
        ax.set(ylim=(0,215), xlim=(-.35,2.35), ylabel='Anteil an 4N in %')
        ax.set_xticks([0,1,2], ['3 × 17 + 1', 'Erste Hälfte', 'U(17)'])
    buf = io.BytesIO()
    fig.savefig(buf, format='png', dpi=140)
    save('halves.png', buf.getvalue())


if __name__ == '__main__':
    print(sys.version, matplotlib.__version__)
    examples()
    zoom()
    study()
    minima()
