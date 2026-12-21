"""Index the immutable round-43 tree and build the complete project proof DAG."""
from clean44 import base,out
from pathlib import Path
import collections as co,io,json,re,subprocess as sp,zipfile,hashlib
def dump(name,obj):
    (out/name).write_text(json.dumps(obj,ensure_ascii=False,sort_keys=True,indent=1)+'\n',encoding='utf8')
def count(xs):return dict(sorted(co.Counter(xs).items()))
def git(*args):return sp.check_output(['git',*args])
z=zipfile.ZipFile(io.BytesIO(git('archive','--format=zip','-0',base)))
def read(n):return z.read(n).decode('utf-8-sig')
def corpus():
    records={}
    for f in z.namelist():
        if f.endswith('/'):continue
        row=dict(bytes=z.getinfo(f).file_size,sha256=hashlib.sha256(z.read(f)).hexdigest())
        if f.lower().endswith(('.md','.tex','.lean','.py')):
            txt=read(f)
            row['lines']=len(txt.splitlines())
            row['headings']=[(i,l[:200]) for i,l in enumerate(txt.splitlines(),1) if re.match(r'^#{1,4} |^\\(?:sub)*section',l)]
            row['externalLinks']=sorted(set(re.findall(r'https?://[^\s)>\]"]+',txt)))
            row['reviewLines']=[i for i,l in enumerate(txt.splitlines(),1) if re.search('widerlegt|bedingt|offen|gegenmodell|hypothese|äquivalen|hinreichend|notwendig|falsif|unproved|korrektur',l,re.I)]
        records[f]=row
    dump('corpus.json',records)
    log=git('log','--reverse','--format=%H%x09%P%x09%aI%x09%an%x09%s',base).decode().splitlines()
    dump('history.json',[dict(zip(['commit','parents','date','author','subject'],l.split('\t',4))) for l in log])
    cat={}
    for g in ['legacy','core','survey']+list(range(34,38))+list(range(39,44)):
        path=f'research/round33/{g}.json' if isinstance(g,str) else f'research/round{g}/catalog.json'
        for r in json.loads(read(path)):
            key=str(g)+':'+r.get('id',r.get('ID'))
            assert key not in cat
            cat[key]=dict(source=path,original=r)
    dump('historical.json',cat)
    print(len(records),len(log),len(cat),count(i['original']['primary'] for i in cat.values()))
    return cat
groups={
'A':'CollatzFormal Definitions','B':'Words Mask Blocks ShiftRuns','C':'Distribution Counting Entropy','D':'Grid Signs Lifts PeriodicLift Cover36 HTable37 Table37 Tables39 Conflict39 Support41 ModelCheck','E':'Elimination43','F':'Budget Length39 Longer MinimumBudget Threshold LengthTest Stronger','G':'Extremes Width Groups Locations Families VisitCover Windows PairBound','H':'FourMark Hit Return','I':'Drop40 Deviation','J':'Relative RelativeGap','K':'Balances BalanceTest Inner InnerMask PhaseBound OffsetMass','L':'Logarithms Near','M':'Cut41 Shell42 Window42 Capacity Pair38 Reserve38','N':'Rational IntegerClosure Neutral Recovery Memory37 Wide37 Semantic38 Flow39','O':'Phase Phase40 Square39 Three','P':'Inverse42','Q':'Barrier42','R':'Bridge39','S':'EscapeTest GrowthMasks LocalJump OrbitDrift','T':'Synthesis42','U':'Potentials Potential41'}
def formal(cat):
    index={m:k for k,v in groups.items() for m in v.split()}
    items=json.loads((out/'declarations.json').read_text())
    named={d['name']:d for d in items}
    th={n for n,d in named.items() if d['kind'] in ('theorem','lemma')}
    uses={};ext={};modules={}; ax={};types={}
    for l in (out/'inventory.tsv').read_text(encoding='utf8').splitlines():
        m,k,n,a,d,t=l.split('\t',5)
        deps=[s.split(':',1) for s in d.split('|') if s]
        uses[n]=sorted({u for p,u in deps if p.startswith('CollatzFormal')})
        ext[n]=sorted({p+':'+u for p,u in deps if not p.startswith('CollatzFormal')})
        ax[n]=a
        types[n]=t
        if m not in modules:
            path='formal/lean/'+m.replace('.','/')+'.lean'
            modules[m]=dict(imports=re.findall(r'^import (\S+)',read(path),re.M),topic=index[m.split('.')[-1]],file=path)
    links=co.defaultdict(list)
    for k,r in cat.items():
        for n in r['original'].get('lean',[]):
            if isinstance(n,str):links[n].append(k)
    for n,r in named.items():
        r.update(primary=modules[r['module']]['topic'],type=types[n],axioms=ax[n],historical=links[n])
    deps={}
    for n in sorted(th):
        todo=list(uses[n]);seen=set()
        while todo:
            u=todo.pop()
            if u not in seen:
                seen.add(u)
                todo.extend(uses[u])
        deps[n]=(seen&th)-{n}
    assert all(n not in deps[t] for n in th for t in deps[n])
    reduced={n:sorted(ds-set().union(*(deps[t] for t in ds))) for n,ds in deps.items()}
    roots=sorted(n for n,v in deps.items() if not v)
    leaves=sorted(th-set().union(*deps.values()))
    prev=json.loads(read('research/round43/dependencies.json'))['dependencies']
    delta=sorted(n for n in th|prev.keys() if set(prev.get(n,[]))!=deps.get(n) or n not in prev)
    same=co.defaultdict(list)
    for n in sorted(th):same[types[n]].append(n)
    dup=[g for g in same.values() if len(g)>1]
    dump('catalog.json',named)
    dump('graph.json',dict(modules=modules,local=uses,externalBoundary=ext,theoremClosure={k:sorted(v) for k,v in deps.items()},reduction=reduced,roots=roots,sinks=leaves))
    stats=dict(modules=len(modules),declarations=len(uses),named=count(d['kind'] for d in items),public=len(th)-sum(d['private'] for d in items),private=sum(d['private'] for d in items),external=len(set().union(*map(set,ext.values()))),closure=sum(map(len,deps.values())),reduction=sum(map(len,reduced.values())),roots=len(roots),sinks=len(leaves),axioms=count(ax[n] for n in th),topics=count(named[n]['primary'] for n in th),sameDisplayedType=dup,difference43=delta,iff=sum('↔' in types[n] for n in th),mapped=sum(bool(links[n]) for n in th))
    dump('stats.json',stats)
    print(str(stats)[:1300])
if __name__=='__main__': formal(corpus())
