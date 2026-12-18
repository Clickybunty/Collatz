"""Run from repository root. --live invokes the pinned Lean installation."""
from pathlib import Path
from collections import Counter
import os,json,re,subprocess,sys,hashlib
if not __debug__:raise RuntimeError('Assertions required')
base=Path('formal/lean')
out=Path('research/round39')
read=lambda p:p.read_text(encoding='utf-8-sig')
files=sorted((base/'CollatzFormal').glob('*.lean'))+[base/'CollatzFormal.lean']
local=[p for p in files if p.stem.endswith('38')]
files=[p for p in files if p not in local]
inv=base/'INVENTORY39.tsv'
audit=base/'Audit39.lean'
ax=base/'AXIOMS39.txt'

def lake(code):
    result=subprocess.run(['lake','env','lean','--stdin'],input=code.encode(),cwd=base,stdout=subprocess.PIPE)
    text=result.stdout.decode('utf8').replace('\r','')
    if result.returncode:raise RuntimeError(text[-2400:])
    return text

def inspect(env,src):
    rows=[line.split('\t') for line in env.splitlines() if line.startswith('CollatzFormal')]
    for mod,kind,name,a,uses in rows:
        assert kind!='axiom' and set(re.findall(r'[\w.]+',a))<={'propext','Classical.choice','Quot.sound'},name
    names={}
    for f in src:
        mod='.'.join(f.relative_to(base).with_suffix('').parts)
        assert any(z[0]==mod for z in rows)
        for private,name in re.findall(r'^(private )?(?:theorem|lemma) ([^\s(:{]+)',read(f),re.M):
            cand=[z for z in rows if z[0]==mod and z[1]=='thm' and z[2].endswith('.'+name)
                  and z[2].startswith('_private')==bool(private)]
            assert len(cand)==1,(mod,name,cand)
            z=cand[0]
            assert z[2] not in names
            names[z[2]]=z[3]
    print('modules',len(src),'named',len(names),'private',sum(n.startswith('_') for n in names),Counter(names.values()))
    return names

def commands(names):
    return ''.join('#print axioms '+n+'\n' for n in sorted(names) if not n.startswith('_'))

def compare(names,log):
    for n,a in names.items():
        if n.startswith('_'):continue
        s=f"'{n}' depends on axioms: {a[1:]}" if a!='#[]' else f"'{n}' does not depend on any axioms"
        assert s in log,n

def graph(names):
    # Reachability through local definition bodies and generated helpers.
    deps={}
    for line in read(inv).splitlines():
        mod,kind,name,a,uses=line.split('\t')
        deps[name]=set(uses[2:-1].split(', '))-{''}
    rel={}
    for n in sorted(names):
        marked=set()
        todo=[n]
        while todo:
            x=todo.pop()
            if x in marked:continue
            marked.add(x)
            todo.extend(deps[x]-marked)
        rel[n]=sorted((marked & names.keys())-{n})
    assert all(n not in rel[d] for n in rel for d in rel[n])
    match={}
    def augment(n,seen):
        for d in rel[n]:
            if d in seen:continue
            seen.add(d)
            if d not in match or augment(match[d],seen):
                match[d]=n
                return True
        return False
    for n in rel:augment(n,set())
    # Alternating paths give an antichain of the same size as the chain cover.
    left=set(rel)-set(match.values())
    right=set()
    todo=list(left)
    while todo:
        for d in rel[todo.pop()]:
            if d not in right:
                right.add(d)
                left.add(match[d])
                todo.append(match[d])
    anti=left-right
    assert len(anti)==len(rel)-len(match) and all(anti.isdisjoint(rel[n]) for n in anti)
    print('reachable pairs',sum(map(len,rel.values())),'width',len(anti))
    data=dict(dependencies=rel,antichain=sorted(anti),chainLinks=match)
    (out/'dependencies.json').write_text(json.dumps(data,sort_keys=True)+'\n')

def run():
    live='--live' in sys.argv
    if live:
        raw=lake(read(base/'Inventory35.lean'))
        inv.write_text(''.join(l+'\n' for l in raw.splitlines() if l.startswith('CollatzFormal')),encoding='utf8')
    names=inspect(read(inv),files)
    code='import CollatzFormal\n'+commands(names)
    if live:
        audit.write_text(code,encoding='utf8')
        ax.write_text(lake(code),encoding='utf8')
    assert code==read(audit)
    compare(names,read(ax))
    graph(names)
    if live and local:
        pre=''.join('import CollatzFormal.'+p.stem+'\n' for p in local)
        raw=lake(pre+read(base/'Inventory35.lean'))
        extra=inspect(raw,local)
        logs=lake(pre+commands(extra))
        compare(extra,logs)
        (out/'local38.txt').write_text(''.join(p.name+' '+hashlib.sha256(read(p).encode()).hexdigest()+'\n' for p in local)+logs,encoding='utf8')
    if (out/'catalog.json').exists():
        rows=[r for g in ('legacy','core','survey') for r in json.loads(read(Path('research/round33')/(g+'.json')))]
        for i in [34,35,36,37,39]:rows+=json.loads(read(Path(f'research/round{i}/catalog.json')))
        ids=[r.get('id',r.get('ID')) for r in rows]
        assert None not in ids
        assert Counter(ids)-Counter(set(ids))==Counter(['G02','G03'])
        unique=[('legacy' if 'ID' in r else 'later',key) for key,r in zip(ids,rows)]
        assert len(set(unique))==len(rows)
        links=[n for r in rows if r.get('id','').startswith('R39.') for n in r['lean']]
        assert sorted(links)==sorted(n for n in names if n.startswith('Collatz.R39.'))
        print('catalog',len(rows),Counter(r['primary'] for r in rows))

if __name__=='__main__':run()
