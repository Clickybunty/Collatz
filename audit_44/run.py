"""From repository root: python -B -X utf8 audit_44/run.py [--full] [--local38]."""
from pathlib import Path
import sys, subprocess as sp, csv, re, json, collections, hashlib
from clean44 import base, out, build
from inspect44 import inspect_project
from catalog44 import corpus, formal, dump, count, read
from audit44 import verify, render, load, links
from checks import verify as arithmetic

def invoke(name,*args):
    sp.run([sys.executable,'-X','utf8','-B','audit_44/'+name+'.py',*args],check=True)

def consolidate():
    cat,graph,th=verify()
    render(cat,graph,th)
    hist=load('historical')
    old=list(csv.DictReader(read('research/round32/catalog.tsv').splitlines(),delimiter='\t'))
    assert {r['ID'] for r in old}=={k[7:] for k in hist if k.startswith('legacy:')}
    with open('audit_44/cores.tsv',encoding='utf8') as f:
        claims={row['id']:row for row in csv.DictReader(f,delimiter='\t')}
    for k,row in claims.items():
        row['lean']=['Collatz.'+x for x in links.get(k,'').split()]
        row['group']=row['source'].split()[0] if row['role']=='equiv' else k
    for a,b in [('X12','T36'),('X05','T25')]:
        claims[a]['group']=b
    statements=collections.defaultdict(list)
    for k in sorted(th): statements[cat[k]['type']].append(k)
    legacy=[r['original'] for k,r in hist.items() if k.startswith('legacy:')]
    counts=dict(roles=count(r['role'] for r in claims.values()),groups=len(set(r['group'] for r in claims.values())),
                types=len(statements),formal=len(th),legacy=count(r['audit12'] for r in legacy),
                tags=count(t for r in legacy for t in r['domain_and_tags'].split(' · ')[-1].split('/')),
                old=len(hist),isolated=len(set(graph['roots']) & set(graph['sinks'])))
    # These are typed links, not edges in the kernel dependency DAG.
    relations={'equivalent':{k:r['group'] for k,r in claims.items() if r['role']=='equiv'},
               'contradictedBy':{'X01':'R01','X02':'R40','X03':'R12','X04':'R12','X05':'T25',
                  'X06':'R37','X07':'R37','X08':'R39','X09':'R40','X10':'T37','X11':'R43','X12':'T36'},
               'conjunction':{'O01':['O02','O03']},
               'uses':{'T02':['T01'],'T06':['T02'],'T08':['T02'],'T09':['T08'],'T10':['T07','T04'],
                       'T14':['T13'],'T19':['T18'],'T23':['T06'],'T31':['E03'],
                       'T40':['T03'],'E12':['E03'],'E08':['E07']},
               'historicalCore':{k:r['original']['dependencies'] for k,r in hist.items() if k.startswith('core:')}}
    with open('audit_44/literature.tsv',encoding='utf8') as f:
        literature=list(csv.DictReader(f,delimiter='\t'))
    dump('gesamt.json',dict(base=base,counts=counts,claims=claims,relations=relations,literature=literature,
         formal=cat,historical=hist,proofGraph='graph.json',files='corpus.json',audit='stats.json'))
    print(counts)
    assert len(load('trust'))==5
    assert all(v.startswith('/--') or 'axiomInfo' in v for v in load('trust').values())
    assert (out/'extra.txt').read_text().count('depends on axioms:')==2
    for name in ['declarations','inventory','axioms','build']:
        p=out/(name+dict(inventory='.tsv',axioms='.txt').get(name,'.json'))
        print(p.name,hashlib.sha256(p.read_bytes().replace(b'\r\n',b'\n')).hexdigest())

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Assertions required')
    if '--full' in sys.argv:
        tmp=build()
        inspect_project(tmp)
        invoke('extra',str(tmp))
        invoke('replay44')
    if '--local38' in sys.argv: invoke('local38')
    invoke('survey')
    formal(corpus())
    arithmetic()
    consolidate()
