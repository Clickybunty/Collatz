"""Index every tracked Lean source and report in the pre-batch revision."""
import re, subprocess, pathlib, collections
root = pathlib.Path(__file__).resolve().parents[2]
def git(*args):
    return subprocess.check_output(['git', *args], cwd=root)
base = '8e8a22c'
files = git('ls-tree','-r','--name-only','-z',base).decode().split('\0')
files = [p for p in files if p.lower().endswith(('.md','.lean','.tex','.txt'))]
data = subprocess.check_output(
    ['git','cat-file','--batch'],input=''.join(base+':'+p+'\n' for p in files).encode(),cwd=root)
rows = ['file\tgit_blob\tdeclarations\ttopics']
for path in files:
    end=data.index(b'\n')
    sha,_,size=data[:end].decode().split()
    src=data[end+1:end+1+int(size)].decode('utf8','replace')
    data=data[end+2+int(size):]
    topics=' '.join(t for t in 'cycle zyklus syracuse primitiv odd teilbar dvd phase virtual kapaz capacity rank rang prefix präfix abc radikal radical hall minimum höhe lemma'.split() if t in src.lower())
    decls=re.findall(r'(?m)^(?:theorem|lemma|def|structure|abbrev|axiom) (\S+)',src) if path.endswith('.lean') else []
    rows.append('\t'.join([path,sha,' '.join(decls) or '-',topics or '-']))
pathlib.Path(__file__).with_name('inventory.tsv').write_text('\n'.join(rows)+'\n',encoding='utf8')
print(collections.Counter(pathlib.Path(f).suffix.lower() for f in files))
