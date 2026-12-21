"""Check source declarations against the fresh environment and audit private names in scope."""
from clean44 import run,out,src
import re,json,shutil
def inspect_project(tmp):
    shutil.copy('audit_44/Inventory44.lean',tmp)
    rows=sorted(l for l in run(tmp,['Inventory44.lean'],'inventory.log').splitlines() if l.startswith('CollatzFormal'))
    assert rows
    (out/'inventory.tsv').write_text('\n'.join(rows)+'\n',encoding='utf8')
    data={}
    for l in rows:
        mod,k,n,a,d,t=l.split('\t',5)
        assert k!='axiom' and set(re.findall(r'[\w.]+',a))<={'propext','Quot.sound','Classical.choice'},n
        data[n]=(mod,k,a)
    public=[]
    private={}
    items=[]
    for f in sorted([tmp/'CollatzFormal.lean',*(tmp/'CollatzFormal').glob('*.lean')]):
        mod='.'.join(f.relative_to(tmp).with_suffix('').parts)
        for i,line in enumerate(f.read_text(encoding='utf8').splitlines(),1):
            m=re.match(r'^\s*(private )?(?:noncomputable )?(theorem|lemma|def|structure|inductive|abbrev|axiom)\s+([^\s(:{]+)',line)
            if not m: continue
            priv,kind,key=m.groups()
            ns=[n for n,(s,k,a) in data.items() if s==mod and n.endswith('.'+key) and n.startswith('_private')==bool(priv) and k==dict(theorem='thm',lemma='thm',structure='inductive').get(kind,kind)]
            assert len(ns)==1,(mod,key,ns)
            n=ns[0]
            items.append(dict(name=n,kind=kind,line=i,module=mod,private=bool(priv)))
            if kind in ['theorem','lemma']:
                if priv: private.setdefault(f,[]).append(n)
                else: public.append(n)
    assert len(set(i['name'] for i in items))==len(items)
    (out/'declarations.json').write_text(json.dumps(items,indent=1)+'\n')
    commands=lambda names: ''.join('#print axioms '+n+'\n' for n in names)
    def normalized(log):
        hits=re.findall(r"'[^'\n]+' (?:depends on axioms: \[[^\]]*\]|does not depend on any axioms)",log)
        return [' '.join(l.split()) for l in hits]
    (tmp/'Public44.lean').write_text('import CollatzFormal\n'+commands(public),encoding='utf8')
    logs=normalized(run(tmp,['Public44.lean'],'public.log'))
    for f,names in private.items():
        local=[n.split('.0.',1)[1] for n in names]
        # Keep the original module name and prefix, do not overwrite its olean.
        old=f.read_bytes()
        try:
            f.write_bytes(old+('\n'+commands(local)).encode())
            logs.extend(normalized(run(tmp,[f.relative_to(tmp).as_posix()],f.stem+'.private.log')))
        finally: f.write_bytes(old)
    (out/'axioms.txt').write_text('\n'.join(logs)+'\n',encoding='utf8')
    for n in public+sum(private.values(),[]):
        ax=data[n][2]
        suffix=' depends on axioms: '+ax[1:] if ax!='#[]' else ' does not depend on any axioms'
        assert any("'"+key+"'"+suffix in logs for key in (n,n.split('.0.')[-1])),n
    print(len(rows),len(items),len(public),sum(map(len,private.values())),flush=True)
