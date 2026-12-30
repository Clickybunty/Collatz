"""Admit results only after both proof checkers accept all requested roots."""
from collections import Counter
import json, hashlib, subprocess as sp, re, os
from generator import here, write, seed, PROVED, REFUTED, OPEN, WEAK

def audit(rows,log,work,env,lean):
    roots=re.findall(r"'Collatz.Batch002\.(\w+)' depends on axioms: \[([^\]]*)\]",log)
    roots.extend((n,'') for n in re.findall(r"'Collatz.Batch002\.(\w+)' does not depend on any axioms",log))
    expected={row['root'] for row in rows}
    expected.update('old_'+r['parameters']['previous'] for r in rows if r['family']=='R')
    expected.update('witness'+str(n) for n in range(21,25))
    expected.update(r['id']+'_restricted' for r in rows if r['family']=='B')
    assert len(roots)==len(expected)==142 and set(dict(roots))==expected
    allowed=['propext','Classical.choice','Quot.sound']
    assert all(not v or set(v.split(', '))<=set(allowed) for _,v in roots)
    assert 'sorry' not in log and 'warning:' not in log
    names=['Collatz.Batch002.'+n for n,_ in roots]
    file=work/'proofs.ndjson'
    with file.open('wb') as out:
        sp.run([lean.with_name('leanexport'),'Batch002','--',*names],env=env,cwd=work,
               stdout=out,check=True)
    exe=lean.with_name('nanoda_bin.exe' if os.name=='nt' else 'nanoda_bin')
    report=dict(roots=names,sha256=hashlib.sha256(file.read_bytes()).hexdigest(),
                nanoda=hashlib.sha256(exe.read_bytes()).hexdigest(),runs=[])
    for omit in [None,*allowed]:
        cfg=dict(export_file_path=file.name,num_threads=2,nat_extension=True,string_extension=True,
                 unpermitted_axiom_hard_error=True,permitted_axioms=[x for x in allowed if x!=omit])
        (work/'cfg.json').write_text(json.dumps(cfg))
        p=sp.run([exe,'cfg.json'],cwd=work,stdout=sp.PIPE,stderr=sp.STDOUT)
        print('Nanoda',len(names),omit,p.returncode,p.stdout[:150],flush=True)
        assert (p.returncode and omit.encode() in p.stdout) if omit else p.returncode==0
        report['runs'].append(dict(config=cfg,exit=p.returncode,output=p.stdout.decode()))
    write('kernel.json',report)
    formal=['# Batch 002 · Bewiesene Kriterien','',
            '62 Kandidaten sind bewiesen. Die 24 Sätze mit dem Zusatz `_restricted` sind Hilfssätze zu offenen Kandidaten und zählen separat. R enthält zusätzlich den direkten Beweis des früher offenen Satzes.','']
    rejected=['# Batch 002 · Gegenproben und Grenzen','',
              'Die lokalen Zeugen betreffen einzelne Präfixgleichungen. Die O-Zeugen betreffen eine relaxierte Ungleichung. Keiner ist ein Zyklus.','']
    for r in rows:
        kind=r.pop('kind')
        if kind==OPEN:
            assert 'Collatz.Batch002.'+r['id']+' : Prop' in log
        r.update(status=kind,axioms=list(filter(None,dict(roots)[r['root']].split(', '))),
                 scope='lokale Gleichung' if r['family'] in ('W','P') else 'allgemein unter den angegebenen Voraussetzungen')
        if r['family']=='R':
            r['additional']='old_'+r['parameters']['previous']
        if r['family']=='B':
            r['additional']=r['id']+'_restricted'
            formal.extend([f"## {r['additional']} · Hilfssatz",'',chr(96)+r['parameters']['restricted']+chr(96),'',r['reason'],''])
        if r['family']=='W':
            r['additional']='witness'+str(int(r['id'][1:])-72)
        dest=formal if kind==PROVED else rejected
        dest.extend([f"## {r['id']} · {kind}",'', '`'+r['statement']+'`','',r['reason'],'',
                     'Lean prüft `'+r['root']+'`'+(' und `'+r['additional']+'`' if 'additional' in r else '')+'.',''])
        if kind==OPEN:
            dest.extend(['Geprüfte Grenze des Beweisversuchs','', '`'+r['checked']+'`',''])
    counts=Counter(r['status'] for r in rows)
    print(counts,flush=True)
    write('results.json',dict(batch='002',seed=seed,counts=counts,results=rows))
    write('FORMAL_RESULTS.md','\n'.join(formal))
    write('REJECTED_RESULTS.md','\n'.join(rejected))
