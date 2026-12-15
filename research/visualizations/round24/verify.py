"""Generate all results twice and independently check the finite catalog."""
import hashlib
import subprocess
import sys
import csv
from pathlib import Path
from itertools import combinations
from collections import Counter

root = Path(__file__).resolve().parent

def run():
    for script in ('study.py','figures.py'):
        subprocess.run([sys.executable,'-B',script],cwd=root,check=True)
    with (root/'fib.csv').open('w',newline='') as f:
        out = csv.writer(f,lineterminator='\n')
        out.writerow(['base','k','period','residue','count'])
        for p in (2,3):
            for k in range(1,9):
                m = p**k
                x,y = 0,1
                counts = Counter()
                length = (3*2**(k-1) if p==2 else 8*3**(k-1))
                for i in range(length):
                    assert i==0 or (x,y)!=(0,1)
                    counts[x] += 1
                    x,y = y,(x+y)%m
                assert (x,y)==(0,1)
                out.writerows([p,k,length,j,counts[j]] for j in range(m))
    files = [p for p in root.iterdir() if p.suffix in ('.png','.csv')]
    assert len(files)==51
    return {p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in files}

def check():
    with (root/'blocks.csv').open() as f:
        actual = list(csv.DictReader(f))
    expected = set()
    for l in range(1,13):
        s = (3**l).bit_length()-1
        for seq in combinations(range(1,s),l-1):
            if all(3**j*2**s > 3**l*2**a for j,a in enumerate(seq,1)):
                expected.add('-'.join(str(b-a) for a,b in zip((0,)+seq,seq+(s,))))
    assert len(expected)==len(actual) and expected=={r['word'] for r in actual}
    with (root/'metrics.csv').open() as f:
        metrics = list(csv.DictReader(f))
    for N in (1000,10000,100000):
        vals = []
        for n in range(1,N+1,2):
            h,t = n,0
            while n!=1:
                n = n//2 if n%2==0 else 3*n+1
                h = max(n,h)
                t += 1
                assert t<10000
            vals.append((h,t))
        row = next(r for r in metrics if r['group']=='odd' and int(r['N'])==N)
        assert [max(c) for c in zip(*vals)]==[int(row[k]) for k in ('maxPeakC','maxStepsC')]
    print(len(expected),'words checked')

first = run()
check()
assert first==run()
print(len(first),'identical files')
