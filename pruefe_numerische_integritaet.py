"""Numerical audit for M01. Standard Python 3.11+, static scan and exact regressions."""
import ast, csv, io, json, math, re, subprocess, sys, zipfile, hashlib
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
assert __debug__ and sys.float_info.mant_dig==53
BASE='ada959a693737eba15e525a1d6b5d74255a92c0e'
out=Path(__file__).resolve().parent/'methodM01'
def git(*args):
    return subprocess.check_output(['git',*args],cwd=out.parent)
def logbox(n):
    v=Q(n-1,n+1)
    lo=sum(2*v**j/j for j in range(1,241,2))
    return lo,lo+2*v**241/(241*(1-v*v))
def tests():
    results=[]
    for b in (50,51,52,53,54,63,64,65,71,72,73,128,256,512,1021,1022,1023,1024,1025,1072,1073,1074,1075,1076):
        n=2**b-1
        q=Q(1,3*n)
        x=float(q)
        assert 0<q/(1+q)<q and (3*n+1)-3*n==1
        assert 0<q<q/(1-q) and q/(1+q)>0
        assert Q(n-1,4*n)==1-Q(3*n+1,4*n)<Q(1,4)
        V=(Q(1,n)-Q(1,n+2))**2/2
        assert V==Q(2,n*n*(n+2)**2)>0
        assert (n+2)-n==2
        if b>=64:assert (3*n+1)%2**64 != 3*n+1
        rec=dict(bits=b,x=x,log=math.log(1+x),stable=math.log1p(x),
                 exp=math.exp(x)-1,stableExp=math.expm1(x),loss=1-math.exp(-x),
                 stableLoss=-math.expm1(-x),variance=(1/n-1/(n+2))**2/2,
                 defect=1-(3*n+1)/(4*n),under=x==0)
        try:
            rec.update(floatMargin=float(3*n+1)-float(3*n),transport=float(n+2)-float(n),
                       powerGap=float(2**b+1)-float(2**b))
        except OverflowError:rec['overflow']=True
        if b==73:
            assert rec['log']==rec['exp']==rec['loss']==rec['transport']==0<rec['stable']
            rec['viewerD3']=float(n-1)/(3*float(n))
            rec['viewerMissing']=str(Q(1,3)-Q(n-1,3*n))
            assert rec['viewerD3']==1/3 and Q(rec['viewerMissing'])==q
            assert rec['variance']==rec['floatMargin']==rec['powerGap']==0
            assert rec['defect']==0.25
            assert float(n)==float(n+2) and (n+2-n)*2**73==2**74
        if b==1024:assert rec['overflow'] and 0<x<sys.float_info.min
        if b>=1074:assert x==0
        results.append(rec)
    l,h=logbox(2)
    a,c=logbox(3)
    gaps=[]
    for A,k in [(84,53),(75235,47468),(123139092617126647266,77692117359936589403)]:
        low,high=A*l-k*c,A*h-k*a
        assert low*high>0
        if k<50000:assert (2**A>3**k)==(low>0)
        gaps.append(dict(A=A,k=k,sign=1 if low>0 else -1,scaledFloor=[int(v*10**40//1) for v in (low,high)],binary64=A*math.log(2)-k*math.log(3)))
    return results,gaps
def fixed():
    def read(name):return json.loads(git('show',BASE+':research/'+name+'.json'))
    data=read('round47/coverage')
    assert data['bits']==20 and data['exclusive']==1008755705
    assert 3**20*(2+data['exclusive']//2**20)<2**62 and data['peakVector']<2**62
    assert 3*2**62+1<2**64
    bound=0
    for i in range(21):
        R=21*12000001**i//(20*4000000**i)
        bound=3*bound+2**(R.bit_length()-1)
        assert 2*bound<2**63
    P=2**19
    assert 2*P*P*21<2**63 and (3**12+2*P)*P<2**63
    tab=read('round49/bounds')
    for q,r in zip((665,47468),tab['roots'],strict=True):
        assert r**q<2*(10**12)**q<(r+1)**q
    return dict(bound48=bound,roots=tab['roots'],limit47=data['exclusive'])
patterns={
 'approx':r'\b(?:Float(?:32)?|Double|FloatArray|float\d*|Number|NaN|Infinity|isclose|allclose|isfinite|isnan|round|log\d*|log1p|expm1|exp|powf|sqrt|Decimal|epsilon|tol|atol|rtol|precision)\b|\d[eE]-\d+',
 'fixed':r'\b(?:[Uu]?[Ii]nt(?:8|16|32|64|128)|USize|ArrayBuffer|dtype|np|numpy|BitVec|ctypes)\b',
 'search':r'\b(?:linprog|milp|scipy|optimize|solver)\b',
 'convert':r'\b(?:int|floor|ceil|astype|trunc|toFloat|toUInt\d+)\s*\(',
 'powers':r'\*\*\s*-\d+'}
patterns={k:re.compile(v) for k,v in patterns.items()}
extensions={'.py','.lean','.cjs','.js','.html','.cpp','.c','.rs','.ipynb','.ps1','.jl','.sage'}
def scan():
    counts=Counter()
    rows=[]
    def visit(name,src,group):
        ext=Path(name).suffix.lower()
        counts[group+ext]+=1
        text=src.decode('utf-8-sig',errors='replace')
        if ext=='.md':
            text='\n'.join(re.findall(r'(?ms)^\s*~~~python\s*\n(.*?)^~~~|(?!)',text)+re.findall(r'(?ms)^\x60{3}(?:py|python)\s*\n(.*?)^\x60{3}',text))
            if not text:return
            counts['fencedPython']+=1
        found={}
        def flag(kind,num):found.setdefault(kind,set()).add(num)
        if ext=='.py':
            try:tree=ast.parse(text)
            except SyntaxError:flag('parseError',0)
            else:
                for n in ast.walk(tree):
                    if isinstance(n,ast.Constant) and isinstance(n.value,(float,complex)):flag('floatLiteral',n.lineno)
                    if isinstance(n,(ast.BinOp,ast.AugAssign)) and isinstance(n.op,ast.Div):flag('division',n.lineno)
        for i,line in enumerate(text.splitlines(),1):
            for key,rx in patterns.items():
                if rx.search(line):flag(key,i)
        rows.append((group,name,hashlib.sha256(src).hexdigest(),';'.join(k+'='+','.join(map(str,sorted(v))) for k,v in sorted(found.items()))))
    live={p.partition('\t')[2]:p.partition('\t')[0].split()[-1] for p in git('ls-tree','-r',BASE).decode().splitlines()}
    todo=[(v,(k,'tree')) for k,v in live.items()]
    for line in git('rev-list','--objects',BASE).decode().splitlines():
        obj,_,name=line.partition(' ')
        if obj not in live.values():todo.append((obj,(name,'past')))
    def archive(name,raw):
        counts['archives']+=1
        with zipfile.ZipFile(io.BytesIO(raw)) as z:
            for p in z.infolist():
                if Path(p.filename).suffix.lower() in extensions:
                    visit(name+'!'+p.filename,z.read(p),'zip')
                if p.filename.endswith('.zip'):archive(name+'!'+p.filename,z.read(p))
    proc=subprocess.Popen(['git','cat-file','--batch'],cwd=out.parent,stdin=-1,stdout=-1)
    for obj,(name,group) in sorted(todo):
        ext=Path(name).suffix.lower()
        if ext not in extensions|{'.md','.zip'}:continue
        proc.stdin.write((obj+'\n').encode());proc.stdin.flush()
        head=proc.stdout.readline().split()
        raw=proc.stdout.read(int(head[-1]))
        assert proc.stdout.read(1)==b'\n'
        if ext=='.zip':
            archive(name,raw)
        else:visit(name,raw,group)
    proc.stdin.close()
    assert proc.wait()==0
    for p in sorted(out.iterdir()):
        if p.name in ['check.py','verify.py','search.py','TransportM.lean']:visit(p.name,p.read_bytes(),'M01')
    with (out/'numeric_scan.csv').open('w',encoding='utf8',newline='') as f:
        writer=csv.writer(f,lineterminator='\n')
        writer.writerow(['scope','path','sha256','flags_lines'])
        writer.writerows(rows)
    assert not any('parseError' in r[-1] for r in rows)
    return counts
if __name__=='__main__':
    rows,gaps=tests()
    report=dict(base=BASE,regression=rows,gaps=gaps)
    if '--examples' not in sys.argv:
        report.update(width=fixed(),inventory=scan())
        (out/'numeric.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf8',newline='\n')
    print({k:v for k,v in report.items() if k!='regression'})
    print(next(r for r in rows if r['bits']==73))
