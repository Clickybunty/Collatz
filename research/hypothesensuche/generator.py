"""Batch 001. Usage: python -B -X utf8 generator.py BUILD"""
import json, os, re, sys, subprocess, hashlib
from pathlib import Path
from collections import Counter

here = Path(__file__).resolve().parent
build = Path(sys.argv[1]).resolve()
lean, paths = json.loads((build/'env.json').read_bytes())
import tempfile
temp = tempfile.TemporaryDirectory(prefix='batch001_')
work = Path(temp.name)
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str,[work,build,*paths])))
if not __debug__:
    raise RuntimeError("Enable assertions")
for f in json.loads((here.parent/'ausschluss/build.json').read_bytes())['modules']:
    assert (build/f).read_bytes() == (here.parents[1]/'formal/lean'/f).read_bytes(), f

def check(name, src):
    assert not re.search(r'\b(sorryAx|sorry|axiom|admit|native_decide|unsafe)\b',src)
    (work/(name+'.lean')).write_text(src,encoding='utf8')
    p = subprocess.run([lean,'-o',name+'.olean',name+'.lean'],cwd=work,env=env,
                       stdout=subprocess.PIPE,stderr=subprocess.STDOUT,encoding='utf8')
    (here/(name+'.log')).write_text(p.stdout,encoding='utf8')
    print(name,p.returncode, p.stdout[:1600],flush=True)
    p.check_returncode()
    return p.stdout

check('PrefixA',(here.parent/'ausschluss/PrefixA.lean').read_text('utf8'))
check('Search',(here/'Search.lean').read_text('utf8'))
SEED = 301994190537
LIMIT = 984572842736
M = 2**42
rows, blocks, roots = [], [], []
seen = set()

def write(file, value):
    (here/file).write_text(value,encoding='utf8',newline='\n')

def save(file, value):
    write(file,json.dumps(value,ensure_ascii=False,indent=2)+'\n')

def add(kind, statement, params, proof, description, outcome='FORMAL BEWIESEN'):
    assert statement not in seen and len(rows)<100
    seen.add(statement)
    name = f'{kind}{len(rows)+1:03}'
    rows.append(dict(id=name, family=kind, statement=statement, parameters=params,
                     scope='lokale Gleichung' if kind=='L' else 'universell unter den angegebenen Bedingungen',
                     explanation=description))
    if outcome=='OFFEN':
        blocks.append(f'def {name} : Prop := {statement}\n#check {name}')
        proof = f'''fail_if_success
    have attempt : {name} := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  {proof}'''
        name += '_barrier'
        statement = f'¬ ({local(params["offset"])})'
    elif outcome=='FORMAL WIDERLEGT':
        name += '_refuted'
        statement = f'¬ ({statement})'
    roots.append(name)
    blocks.append(f'theorem {name} : {statement} := by\n  {proof}\n#print axioms {name}\n')

def local(c):
    return f'∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+{c} → {LIMIT} < x'

def prefix(mask):
    # Moving one unit from an edge of depth two to its successor.
    sums=[i*301994//190537 for i in range(27)]
    for j,i in enumerate([i for i in range(1,26) if sums[i]-sums[i-1]==2]):
        sums[i]-=(mask>>j)&1
    assert all(x<y for x,y in zip(sums,sums[1:])) and sums[-1]==41
    c=0
    for s in sums[:-1]:
        c=3*c+2**s
    r=((M//2-c)*pow(3**26,-1,M))%M
    return dict(mask=mask,depths=[y-x for x,y in zip(sums,sums[1:])],offset=c,residue=r)

def witness(p):
    x=p['residue']
    y,rem=divmod(3**26*x+p['offset'],M//2)
    assert not rem and y%2 and 2**33<x<=LIMIT
    p['witness']=[x,y]
    return f'intro h\n  exact (by decide : ¬ {LIMIT} < {x}) (h {x} {y} ⟨{y//2}, by decide⟩ (by decide))'

def generate():
    fixed=[0]+[1<<i for i in range(14)]
    order=sorted(set(range(1,2**14))-set(fixed),
                 key=lambda i: hashlib.sha256(f'{SEED}/{i}'.encode()).digest())
    for mask in fixed+order[:41]:
        p=prefix(mask)
        c=p['offset']
        statement=('∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → '
                   '(∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → '
                   f'B w.a 26 = {c} → ¬ w.d ∣ B w.a w.k')
        if p['residue']>LIMIT:
            add('A',statement,p,'intro w k s ceil d e\n  apply sieve w k s ceil d\n  rw [e]\n  decide +kernel',
                'Die erzwungene Startklasse liegt über der Präfixdecke.')
        else:
            add('A',statement,p,witness(p),
                'Die lokale Untergrenze scheitert. Längeres Präfix oder weitere Teiler testen.','OFFEN')
    for mask in order[41:]:
        p=prefix(mask)
        if 2**33<p['residue']<=LIMIT:
            add('L',local(p['offset']),p,witness(p),
                'Die lokale Gleichung erlaubt einen kleineren Start. Rückkehr zusätzlich fordern.','FORMAL WIDERLEGT')
        if len(rows)==64:
            break
    for exponent in range(34,46):
        for a,d in [(1,1),(4,3),(3,2)]:
            # Optimize the lower bound within the window family, not over cycles.
            def score(b):
                cap=b+1+(2**exponent-1)//(2*3**b)
                gap=10036182*269872+39900-10816890*cap
                return min(-((-gap*u)//(10816890*v)) for u,v in [(a,b+15),(d,17)])
            b=max(range(1,41),key=score)
            bound=score(b)
            assert bound>0
            statement=('∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → '
                       f'269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ {2**exponent} → '
                       f'{bound} ≤ {a}*rises c + {d}*misses c')
            add('B',statement,dict(b=b,height=2**exponent,weights=[a,d],lower=bound),
                f'intro w c mn k big top\n  have h := load c mn big {b}\n  norm_num at h\n  omega',
                f'Fensterlänge {b} erzwingt die gewichtete Mindestbelegung {bound}.')
    assert len(rows)==100 and len(set(p['parameters']['offset'] for p in rows[:64]))==64

generate()
save('candidates.json',dict(batch='001',seed=SEED,candidates=rows))
source='''import Search
namespace Collatz.Batch001
open Supplement
set_option maxHeartbeats 2000000
#print axioms sieve
#print axioms load
'''+'\n'.join(blocks)+'\nend Collatz.Batch001\n'
write('Batch001.lean',source)
log=check('Batch001',source)

allowed=['propext','Classical.choice','Quot.sound']
audit=dict(re.findall(r"'Collatz.Batch001\.(\w+)' depends on axioms: \[([^\]]*)\]",log))
assert set(audit)==set(roots+['sieve','load'])
assert all(set(v.split(', '))<=set(allowed) for v in audit.values())
assert 'warning:' not in log and 'sorry' not in log
full=['Collatz.Batch001.'+n for n in audit]
export=work/'proofs.ndjson'
with export.open('wb') as out:
    subprocess.run([Path(lean).with_name('leanexport'),'Batch001','--',*full],
                   cwd=work,env=env,stdout=out,check=True)
cfg=dict(export_file_path=export.name,num_threads=2,permitted_axioms=allowed,
         unpermitted_axiom_hard_error=True,nat_extension=True,string_extension=True)
(work/'config.json').write_text(json.dumps(cfg))
exe=Path(lean).with_name('nanoda_bin.exe' if os.name=='nt' else 'nanoda_bin')
p=subprocess.run([exe,'config.json'],cwd=work,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
print('Nanoda',len(full),p.returncode,p.stdout[:400])
p.check_returncode()
save('kernel.json',dict(roots=full,config=cfg,sha256=hashlib.sha256(export.read_bytes()).hexdigest(),
     nanoda=hashlib.sha256(exe.read_bytes()).hexdigest(),exit=p.returncode,output=p.stdout.decode()))
temp.cleanup()

statuses=Counter(dict.fromkeys(['FORMAL BEWIESEN','FORMAL WIDERLEGT','NUR NUMERISCH GETESTET',
                                'ZU SCHWACH','NICHT FORMALISIERBAR','OFFEN'],0))
formal, rejected=[],[]
for row,n in zip(rows,roots,strict=True):
    status=('OFFEN' if n.endswith('_barrier') else
            'FORMAL WIDERLEGT' if n.endswith('_refuted') else 'FORMAL BEWIESEN')
    if status=='OFFEN':
        assert 'Collatz.Batch001.'+row['id']+' : Prop' in log
    statuses[status]+=1
    row.update(status=status,lean_root='Collatz.Batch001.'+n,axioms=audit[n].split(', '),
               well_typed=True,formal_premises=True,numeric_only=False)
    lines=formal if status=='FORMAL BEWIESEN' else rejected
    lines.extend([f"## {row['id']} · {status}",'','`'+row['statement']+'`','',
                  row['explanation']+' Lean prüft `'+n+'`.',''])
    if row['family']=='A':
        lines.extend([f"Rest modulo 2⁴² bei {row['parameters']['residue']}.",''])
    if lines is rejected:
        x,y=row['parameters']['witness']
        lines.extend([f'Lokaler Zeuge `(x,y) = ({x},{y})`. Er belegt keine Rückkehr.',''])
print(statuses)
save('results.json',dict(batch='001',seed=SEED,counts=statuses,results=rows))
write('FORMAL_RESULTS.md','# Batch 001 · Formal bestätigte Aussagen\n\n'
      'Die Voraussetzungen stehen in jeder Formel. Gemeinsame Beweise und Grenzen siehe [README](README.md).\n\n'
      +'\n'.join(formal))
write('REJECTED_RESULTS.md','# Batch 001 · Offene und widerlegte Aussagen\n\n'
      'Bei A scheitert der Versuch mit `sieve` an `984572842736 < residue`. '
      'Die Widerlegung betrifft dort nur den lokalen Zwischenschritt. Bei L ist dieser selbst die Hypothese.\n\n'
      +'\n'.join(rejected))
