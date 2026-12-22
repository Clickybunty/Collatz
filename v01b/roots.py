from pastbase import *
import concurrent.futures
records=json.loads((d/'past.json').read_text())
def build(r):
    with tempfile.TemporaryDirectory(prefix='v01br_') as t:
        p=Path(t)
        b=git('show',r['oid'])
        s=b.decode()
        assert hashlib.sha256(b).hexdigest()==next(x['SHA256'] for x in rows('leanversionen') if x['GitBlob']==r['oid'])
        env=dict(os.environ,LEAN_PATH=os.pathsep.join([str(p),str(ref),*paths]),LEAN_NUM_THREADS='2')
        names=re.findall(r'^theorem (\w+)',s,re.M)
        assert len(names)==4
        names=[names[0]]+['Cycle.'+n for n in names[1:]]
        changes=[]
        delta=git('diff','--name-only',r['commit'],base,'--','formal/lean/CollatzFormal').decode().splitlines()
        for m in r['imports']:
            f=m.replace('.','/')+'.lean'
            if not f.startswith('CollatzFormal/'):continue
            u='formal/lean/'+f
            if u in delta:changes.append(f)
        (p/'CollatzFormal.lean').write_bytes(b+b'\n'+''.join('#print axioms Collatz.'+n+'\n' for n in names).encode())
        x=sp.run([lp,'CollatzFormal.lean'],cwd=t,env=env,stdout=sp.PIPE,stderr=sp.STDOUT)
        o=x.stdout.decode('utf8','replace')
        return dict(commit=r['commit'],oid=r['oid'],changedImports=changes,body=hashlib.sha256(s[s.index('namespace'):].encode()).hexdigest(),exit=x.returncode,axioms=o[-850:])
with concurrent.futures.ThreadPoolExecutor(2) as pool:
    out=[]
    for r in pool.map(build,[r for r in records if 'extra'in r]):
        out.append(r)
        (d/'roots_verified.json').write_text(json.dumps(out,indent=1))
        print(len(out),r['exit'],flush=True)
