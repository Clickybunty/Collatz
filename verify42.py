"""Independent enumeration on one complete period. No word sorting or CRT."""
from research42 import M,out,json,Counter
def up(x):
    y=3*x+1
    while y%2==0:
        y//=2
    return y
def smaller(n,y,b):
    if y<n: return True
    if not b or y%3==0: return False
    a=1 if y%3==2 else 2
    x=((y<<a)-1)//3
    # In each remaining inverse step x+1 shrinks at worst by factor 2/3.
    while (x+1)*2**(b-1)<=n*3**(b-1):
        if smaller(n,x,b-1): return True
        x=4*x+1
    return False
def classify(n):
    ys=[n]
    for _ in range(6):
        ys.append(up(ys[-1]))
        if ys[-1]<n:return 'direct'
    if smaller(n,n,6):return 'inverse'
    if any(smaller(n,y,6) for y in ys[1:]):return 'side'
    return 'open'
counts=Counter()
rests=Counter()
for n in range(7001,7001+M,2):
    key=classify(n)
    counts[key]+=1
    if key=='open': rests[str(n%9)]+=1
data=json.loads((out/'families.json').read_text())
assert counts==data['counts'] and rests==data['remainingBy9']
print(counts,rests)
