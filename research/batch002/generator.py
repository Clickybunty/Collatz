"""Build exactly the 100 propositions of Batch 002. Python supplies witnesses only."""
from pathlib import Path
import hashlib, json
from collections import Counter

here=Path(__file__).resolve().parent
seed=2026123002
H=984572842736
K=269872
A,D,E=10036182,10816890,39900
PROVED,REFUTED,OPEN,WEAK='FORMAL BEWIESEN','FORMAL WIDERLEGT','OFFEN','ZU SCHWACH'

def write(name,data):
    if not isinstance(data,str):
        data=json.dumps(data,ensure_ascii=False,indent=2)+'\n'
    (here/name).write_text(data,encoding='utf8',newline='\n')

def samples(tag):
    for i in range(100000):
        yield int.from_bytes(hashlib.sha256(f'{seed}/{tag}/{i}'.encode()).digest(),'big')
    raise ValueError(tag)

def path(x,n):
    t=[]
    s=c=0
    for _ in range(n):
        c=3*c+2**s
        y=3*x+1
        a=(y&-y).bit_length()-1
        x=y>>a
        t.append((a,x))
        s+=a
    return t,s,c

def grid(i):
    return i*301994//190537

def best(k,h):
    return max((((A*k+E-1)//D-b-1-(h-1)//(2*3**b))//(b+15)+1,b)
               for b in range(2,41))

def generate():
    old=json.loads((here.parent/'hypothesensuche/results.json').read_bytes())['results']
    assert len(old)==100 and sum(q['status']==PROVED for q in old)==78
    seen={q['statement'] for q in old}
    rows,blocks,bridges=[],[],[]
    def add(family,stmt,params,why,proof,kind=PROVED,barrier=None):
        assert stmt not in seen and len(rows)<100
        seen.add(stmt)
        name=f'{family}{len(rows)+1:03}'
        root=name
        target=stmt
        if kind==REFUTED:
            root+='_refuted'
            target='¬ ('+stmt+')'
        if kind==OPEN:
            blocks.append(f'def {name} : Prop := {stmt}\n#check {name}')
            root+='_barrier'
            target=barrier
        rows.append(dict(id=name,family=family,statement=stmt,parameters=params,
                         reason=why,root=root,checked=target,kind=kind))
        blocks.append(f'theorem {root} : {target} := by\n  '+proof+f'\n#print axioms {root}\n')
        return name

    # Recover all 14 open offsets with just a residue hypothesis.
    for q in old:
        if q['status']!=OPEN:
            continue
        p=q['parameters']
        r=p['residue']
        c=p['offset']
        assert path(r,26)[1:]==(41,c)
        j=next(i for i in range(27,101) if path(r,i)[1]>grid(i))
        t,s,_=path(r,j)
        trace='['+','.join(f'({a},{y})' for a,y in t)+']'
        name=add('R',f'∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ {c} [MOD 2^42] → ¬ w.d ∣ B w.a w.k',
            dict(previous=q['id'],residue=r,stop=j,weight=s,ceiling=grid(j)),
            f"Zu {q['id']} erzwingt die Klasse den Start {r}. Schritt {j} ergibt {s} > {grid(j)}.",
            f'intro w k s ceil d off\n  exact recover w k s ceil 26 41 {c} {r} {trace} d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)')
        bridge='old_'+q['id']
        bridges.append(f'''theorem {bridge} : Batch001.{q['id']} := by
  intro w k s ceil d e
  apply {name} w k s ceil d
  rw [e]
#print axioms {bridge}
''')
    assert len(rows)==14
    # Positive depth sequences and offsets for the size-only cut and local controls.
    def offsets(n,tag):
        used=set()
        for v in samples(tag):
            S=[grid(i) for i in range(n+1)]
            for j,i in enumerate([i for i in range(1,n) if S[i]==S[i-1]+2]):
                S[i]-=(v>>j)&1
            assert all(i<j for i,j in zip(S,S[1:]))
            c=sum(3**(n-i-1)*2**S[i] for i in range(n))
            d=S[n]
            r=(2**d-c)*pow(3**n,-1,2**(d+1))%2**(d+1)
            if c not in used:
                used.add(c)
                yield d,c,r
    for n in range(27,39):
        choices=offsets(n,'A'+str(n))
        for _ in range(2):
            d,c,r=next(t for t in choices if t[2]>H)
            add('A',f'∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*({H}+1)) → S w.a {n}={d} → B w.a {n} ≡ {c} [MOD 2^{d+1}] → ¬ w.d ∣ B w.a w.k',
                dict(n=n,d=d,offset=c,residue=r),
                f'Ohne feste Periode und ohne Raster erzwingt die Restklasse mindestens {r}, oberhalb des Budgets.',
                f'''intro w budget dep off
  refine exclude w {n} {d} {c} {r} {H} budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ {r} ≤ {H}) ((lower h (by decide)).trans upper)''')
    # Constant thresholds with growing admissible height. Small N handled by coarse.
    pre='∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → '
    for k in [K,275000,300000,350000,400000,500000]:
        for t in [7500,8100,8500,8750]:
            def intercept(b):
                return 2*3**b*((A*k+E-1)//D-(b+15)*(t-1)-b)
            b=max(range(2,45),key=intercept)
            h=intercept(b)
            slope=2*3**b*A//D
            assert h>4000000
            low=k-6-3999998//486>32*(t-1)
            premise='' if low else '4000000 ≤ c.x 0 → '
            proof='intro w c mn k '+('top' if low else 'big top')
            if low:
                proof+='\n  by_cases big : 4000000 ≤ c.x 0\n  · '
            else:
                proof+='\n  '
            den=2*3**b
            proof+=f'''have h := load c mn big {b}
    have v := Nat.div_mul_le_self (c.x 0-1) {den}
    have pos := c.large 0
    norm_num at h
    omega'''
            if not low:
                proof=proof.replace('\n    ','\n  ')
            if low:
                proof+='\n  · have h := coarse c mn 5; norm_num at h; omega'
            delta=next(i for i in range(1,1000) if A*(k+i)+E<=D*(b+1+(h+i*slope-1)//den+(b+15)*(t-1)))
            x=h+slope*delta
            stmt=pre+f'{k} ≤ w.k → {premise}c.x 0 + {slope}*{k} ≤ {h} + {slope}*w.k → {t} ≤ rises c + misses c'
            relaxed=stmt.replace(f'≤ {h} +',f'≤ {h-den} +')
            split=('by_cases big : 4000000 ≤ c.x 0\n      case neg => have u := coarse c mn 5; norm_num at u; omega'
                   if low else 'skip')
            name=add('B',stmt,dict(k=k,threshold=t,base=h,slope=slope,b=b,no_height_floor=low,
                delta=delta,N=x,restricted=relaxed),
                f'Bei k={k+delta}, N={x}, g={t-1}, m=0 reicht Fenster {b} allein nicht. Mit um {den} reduzierter Höhengrenze bewiesen.',
                f'''fail_if_success
    have attempt : B{len(rows)+1:03} := by
      intro w c mn k {'top' if low else 'big top'}
      {split}
      have h := load c mn big {b}
      have v := Nat.div_mul_le_self (c.x 0-1) {den}
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel''',OPEN,
                f'({A}*{k+delta}+{E} : ℕ) ≤ {D}*({b}+1+({x}-1)/{den}+({b}+15)*{t-1}+17*0) ∧ ({x} : ℕ)+{slope}*{k} ≤ {h}+{slope}*{k+delta} ∧ ¬ ({t} : ℕ) ≤ {t-1}+0')
            blocks.append(f'theorem {name}_restricted : {relaxed} := by\n  {proof}\n#print axioms {name}_restricted\n')
    for b in range(5,11):
        add('F',pre+f'∀ t : ℕ, {2*3**b}*({b+1}+{b+27}*t)+c.x 0 ≤ {2*3**b}*w.k → t < rises c + misses c',
            dict(b=b),'Freie Lastschwelle ohne externe Mindesthöhe oder Periodenschranke.',
            f'intro w c mn t cap\n  have h := coarse c mn {b}\n  norm_num at h\n  have pos := c.large 0\n  omega')

    # Mixed constraints from viable starts, N <= 2^34.
    chosen=set()
    for v in samples('mixed'):
        r=4*(v%(2**32))+3
        if not 2**33<r<2**34 or r%3==0 or r in chosen:
            continue
        n=22+len(chosen)%6
        t,d,c=path(r,n)
        if d<33 or any(y<=r for a,y in t):
            continue
        chosen.add(r)
        bound,b=best(K,r)
        assert bound>8750
        add('M',pre+f'{K} ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ {2**34} → S w.a {n}={d} → B w.a {n} ≡ {c} [MOD 2^{d+1}] → {bound} ≤ rises c + misses c',
            dict(n=n,d=d,offset=c,residue=r,b=b,lower=bound),
            f'Die Kongruenz fixiert N auf {r}. Fenster {b} erhöht 8750 um {bound-8750}.',
            f'''intro w c mn k big top dep off
  have h := coupled c mn big {n} {d} {c} {r} {b} dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega''')
        if len(chosen)==18:
            break
    assert len(rows)==86

    for n in range(20,26):
        d,c,r=next(t for t in offsets(n,'parity') if t[2]>2**t[0])
        x=r-2**d
        y=(3**n*x+c)//2**d
        assert y%2==0 and 2**d*y==3**n*x+c
        add('P',f'∀ x y : ℕ, 2^{d}*y=3^{n}*x+{c} → {r} ≤ x',dict(x=x,y=y),
            f'Ohne ungerades Ende genügt x={x}, y={y}. Die Paritätsbedingung wieder aufnehmen.',
            f'intro h\n  exact (by decide : ¬ {r} ≤ {x}) (h {x} {y} (by decide +kernel))',REFUTED)
    for n in range(21,25):
        d,c,r=next(offsets(n,'weak'))
        y=(3**n*r+c)//2**d
        assert r<=H
        add('W',f'∀ x y : ℕ, Odd y → 2^{d}*y=3^{n}*x+{c} → {r} ≤ x',
            dict(x=r,y=y),f'Scharfe lokale Schranke {r} liegt im Budget. Präfix verlängern.',
            f'''intro x y odd eq
  have h := transport {n} {d} x y {c} {c} {r} odd eq (Nat.ModEq.refl _) (by decide +kernel)
  exact lower h (by decide)''',WEAK)
        blocks.append(f'''theorem witness{n} : Odd ({y} : ℕ) ∧ 2^{d}*({y} : ℕ)=3^{n}*{r}+{c} ∧ ({r} : ℕ) ≤ {H} := by
  exact ⟨⟨{y//2}, by decide⟩,by decide +kernel,by decide⟩
#print axioms witness{n}
''')
    for e in range(34,38):
        h=2**e
        t,b=best(K,h)
        p=b+1+(h-1)//(2*3**b)
        add('O',pre+f'{K} ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ {h} → {t+1} ≤ rises c + misses c',
            dict(b=b,g=t,m=0,height=h,k=K),
            f'Die Lastungleichung für b={b} erlaubt abstrakt g={t}, m=0. Weitere Kopplung nötig. Kein Zykluszeuge.',
            f'''fail_if_success
    have attempt : O{len(rows)+1:03} := by
      intro w c mn k big top
      have h := load c mn big {b}
      norm_num at h
      omega
  decide +kernel''',OPEN,
            f'({A}*{K}+{E} : ℕ) ≤ {D}*({p}+({b}+15)*{t}+17*0) ∧ ¬ ({t+1} : ℕ) ≤ {t}+0')
    assert len(rows)==100 and len(seen)==200
    write('candidates.json',dict(batch='002',seed=seed,candidates=[
        {k:q[k] for k in ['id','family','statement','parameters']} for q in rows]))
    src='''import General002
import Batch001
namespace Collatz.Batch002
open Batch001
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000
'''+'\n'.join(blocks+bridges)+'\nend Collatz.Batch002\n'
    write('Batch002.lean',src)
    return rows

if __name__=='__main__':
    generate()
