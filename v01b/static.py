from data import *
import ast
a=[]
for p,r in files.items():
 if r['Typ']!='.py':continue
 data=Path(p).read_bytes()
 if sha(data)!=r['SHA256']:data=sp.check_output(['git','cat-file','blob',r['GitBlob']])
 assert sha(data)==r['SHA256']
 tree=ast.parse(data)
 tags=collections.defaultdict(set)
 for x in ast.walk(tree):
    if isinstance(x,ast.BinOp) and isinstance(x.op,ast.Div):tags['division'].add(x.lineno)
    if isinstance(x,ast.Constant) and isinstance(x.value,float):tags['float'].add(x.lineno)
    if isinstance(x,ast.Call):
        n=ast.unparse(x.func).split('.')[-1]
        if n in 'range float log log2 exp log1p expm1 isclose round int Pool ThreadPoolExecutor ProcessPoolExecutor uint64 int64'.split():tags[n].add(x.lineno)
    if isinstance(x,(ast.Break,ast.Continue,ast.Assert)):tags[type(x).__name__].add(x.lineno)
 a.append(dict(Quelle=p,SHA256=r['SHA256'],Fundstellen=json.dumps({k:sorted(v) for k,v in tags.items()})))
dump('syntax',a)
print(len(a))
for k in ('division','float','log','range','Break'):print(k,sum(k in json.loads(x['Fundstellen']) for x in a))
for f,opts,n in [('pruefe_numerische_integritaet.py',['--examples'],'negative'),('research/round45/package/control.py',[],'control45'),('tools51/verify.py',[],'verify51')]:
 out=sp.check_output([__import__('sys').executable,'-B','-X','utf8',f,*opts])
 (d/(n+'.txt')).write_bytes(out.replace(b'\r\n',b'\n'))
