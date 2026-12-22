from pathlib import Path
import subprocess as sp,io,csv,json,zipfile,hashlib,collections,re,ast,sys
import pymupdf as pdf
out=Path('v01')
base='5305b9055f345f2b9fb880378f03127bccf4a887'
def git(*a):return sp.check_output(['git',*a])
def table(f,head,rows):
    with (out/f).open('w',encoding='utf8',newline='') as h:
        w=csv.writer(h,lineterminator='\n')
        w.writerow(head.split())
        w.writerows(rows)
if __name__=='__main__':
    objs={}
    for l in git('ls-tree','-r',base).decode().splitlines():
        p,n=l.split('\t',1)
        objs[n,p.split()[2]]='Basis'
    revs=git('rev-list',base).decode().splitlines()
    history=git('log','--format=@%H','--root','--full-history','-m','--raw','--no-abbrev','--no-renames',base).decode().splitlines()
    versions=[]
    for l in history:
        if l.startswith('@'):rev=l[1:]
        if l.startswith(':'):
            r,n=l.split('\t',1)
            _,_,old,new,op=r.split()
            versions.append([rev,n,op,old,new])
            for oid in (old,new):
                if oid.strip('0'):objs.setdefault((n,oid),'Historie')
    table('versions.csv','Commit Pfad Operation Alt Neu',versions)
    inv=[];hits=[];refs=[];docs=[];risks=[];fails=[];cache={}
    rules={'3':r'dreier|durch (?:drei|3)|teilbar|divisible|3\s*[∣|∤]|3N\b','4N':r'4\s*[·*]?\s*N\b|[Rr]ückkehrtief','quant':r'∀.*∃|∃.*∀|gleichmäßig|alle hinreichend|universell|notwendig und hinreichend','claim':r'^\s*(?:\*\*)?(?:Satz|Lemma|Theorem|Proposition|Corollar|Korollar|Hypothese|Conjecture)\b','kritik':r'(?:Fehler|Lücke|falsch|inkorrekt|kritik|gap|error).{0,120}(?:extern|lean|mazur|tao|hercher|monks)|(?:extern|lean|mazur|tao|hercher|monks).{0,120}(?:Fehler|Lücke|falsch|inkorrekt|kritik|gap|error)'}
    rx={k:re.compile(v,re.I) for k,v in rules.items()}
    risk=re.compile(r'(?<!/)/(?!/)|\b(?:float|exp|log\w*|pow|isclose|round|range|uint\d+|int\d+|Pool|Thread\w*|parallel|tolerance|sorry\w*|admit|axiom|native_decide|unsafe|partial|implemented_by)\b|1[eE]-\d+|\d+\.\d+')
    def item(n,b,origin,oid,depth=0):
        h=hashlib.sha256(b).hexdigest()
        ext=Path(n).suffix.lower()
        key=(h,ext)
        rec=[origin,n,oid,h,len(b),ext,3,'SHA256']
        inv.append(rec)
        if key in cache and ext!='.zip':
            rec[6:]=cache[key][6:]
            return
        cache[key]=rec
        try:
            if ext=='.zip':
                with zipfile.ZipFile(io.BytesIO(b)) as z:
                    assert depth<12
                    for i in z.infolist():
                        if not i.is_dir():item(n+'!'+i.filename,z.read(i),'Archiv',oid,depth+1)
                    rec[7]='CRC+Inhalt'
                return
            if ext=='.pdf':
                with pdf.open(stream=b,filetype='pdf') as d:
                    parts=[]
                    for page in d:
                        s=page.get_text()
                        pix=page.get_pixmap(matrix=pdf.Matrix(.35,.35))
                        docs.append([n,h,page.number+1,len(s),hashlib.sha256(pix.samples).hexdigest()])
                        parts.append(s)
                    text='\n'.join(parts)
                    rec[7]='PDF-Text+Rendering'
            elif ext in '.md .tex .bib .lean .py .js .cjs .html .txt .json .csv .tsv .toml .yaml .yml .c .cpp .rs .ps1 .sh'.split():
                text=b.decode('utf-8-sig')
                rec[7]='Text'
                if ext=='.json':json.loads(text);rec[7]='JSON'
                if ext in ('.csv','.tsv'):rec[7]='Zeilen '+str(sum(1 for _ in csv.reader(io.StringIO(text),delimiter=',' if ext=='.csv' else '\t')))
                if ext=='.py':ast.parse(text);rec[7]='AST'
            else:return
            if ext in ('.json','.csv','.tsv'):return
            for j,line in enumerate(text.splitlines(),1):
                line=line[:2500]
                if ext in ('.md','.tex','.txt','.pdf','.bib'):
                    for link in re.findall(r'https?://[^\s<>)\]}]+',line):refs.append([h,n,j,link])
                    for k,r in rx.items():
                        if r.search(line):hits.append([h,n,j,k,line[:420]])
                else:
                    flags=sorted(set(risk.findall(line)))
                    if flags:risks.append([h,n,j,' '.join(flags)[:130]])
        except Exception as e:
            rec[6:]=[2,type(e).__name__]
            fails.append([n,oid,str(e)[:200]])
    proc=sp.Popen(['git','cat-file','--batch'],stdin=sp.PIPE,stdout=sp.PIPE)
    for (n,oid),origin in objs.items():
        proc.stdin.write((oid+'\n').encode());proc.stdin.flush()
        head=proc.stdout.readline().split()
        assert head[1]==b'blob'
        b=proc.stdout.read(int(head[2]));assert proc.stdout.read(1)==b'\n'
        item(n,b,origin,oid)
    proc.stdin.close();assert proc.wait()==0
    for n in git('ls-files','--others','--exclude-standard','-z').decode().split('\0'):
        if n and not n.startswith(('v01/','COLLATZ_V01_','UEBERGABE_AN_CHATGPT_V01')):
            item(n,Path(n).read_bytes(),'Lokal','-')
    table('inventory.csv','Bereich Pfad GitBlob SHA256 Bytes Typ Status Test',inv)
    local={r[3] for r in inv if r[2]=='-'}
    table('passages.csv','Hash Pfad Zeile Thema',(r[:4] for r in hits))
    table('links.csv','Hash Pfad Zeile URL',(r for r in refs if r[0] not in local))
    table('risks.csv','Hash Pfad Zeile Treffer',risks)
    table('pages.csv','Pfad Hash Seite Zeichen Bildhash',docs)
    table('errors.csv','Pfad Blob Problem',fails)
    summary=dict(base=base,commits=len(revs),entries=len(inv),unique=len(set(r[3] for r in inv)),areas=collections.Counter(r[0] for r in inv),types=collections.Counter(r[5] for r in inv),pages=len(docs),hits=len(hits),links=len(refs),risk=len(risks),errors=len(fails))
    (out/'stats.json').write_text(json.dumps(summary,indent=2))
    print(summary)
