"""Package the immutable base plus this audit only. Excludes unrelated worktree files."""
from pathlib import Path
import hashlib, re, zipfile, json, subprocess, sys
from catalog44 import z, base

names="""GESAMTAUDIT BESTANDSAUFNAHME KLASSIFIZIERUNG UNABHAENGIGKEIT
LITERATURVERGLEICH NEUHEITSPRUEFUNG LEAN_GESAMTAUDIT WIDERLEGUNGSPRUEFUNG
REPRODUZIERBARKEIT HAUPTSAETZE AUTORENBEITRAEGE PUBLIKATIONSSTRATEGIE
FORSCHUNGSLUECKEN WISSENSCHAFTLICHE_BEWERTUNG SATZINDEX""".split()
docs=['COLLATZ_RUNDE44_'+n+'.md' for n in names]+['UEBERGABE_AN_CHATGPT_RUNDE_44.md']
archive='COLLATZ_RUNDE44_DOKUMENTATION.zip'
sources='audit44.py catalog44.py checks.py clean44.py cores.tsv Escape44.lean extra.py inspect44.py Inventory44.lean literature.tsv local38.py package.py replay44.py run.py sources.py survey.py'.split()
data='axioms.txt build.json catalog.json checks.json corpus.json declarations.json extra.txt gesamt.json graph.json historical.json history.json inventory.tsv local38.json replay.json review.json stats.json trust.json versions.json zenodo.json'.split()
changes=sorted(docs+['README.md','FORSCHUNGSSTATUS.md','COLLATZ_RUNDE44_LITERATUR.bib']
               +['audit_44/'+p for p in sources]+['audit_44/data/'+p for p in data])
def digest(b):
    return hashlib.sha256(b).hexdigest()

def package():
    if not __debug__: raise RuntimeError
    content={f:z.read(f) for f in z.namelist() if not f.endswith('/')}
    assert len(content)==826
    for f in changes:
        content[f]=Path(f).read_bytes().replace(b'\r\n',b'\n')
    refs=0
    for f in docs:
        for link in re.findall(r'\]\(([^)]+)\)',content[f].decode()):
            if link.startswith('https://'):continue
            p,_,a=link.partition('#')
            assert p in content or p==archive,(f,p)
            if a.startswith('L'):
                assert 'theorem ' in content[p].decode().splitlines()[int(a[1:])-1],(p,a)
            refs+=1
    bib=content['COLLATZ_RUNDE44_LITERATUR.bib'].decode()
    assert bib.count('{')==bib.count('}')
    keys=re.findall(r'@misc\{(\w+),',bib)
    assert keys==[r.split('\t')[0] for r in content['audit_44/literature.tsv'].decode().splitlines()[1:]]
    print('Local links',refs,'bibliography',len(keys),'changed files including ZIP',len(changes)+1)
    content['SHA256SUMS.txt']=''.join(digest(content[f])+'  '+f+'\n' for f in sorted(content)).encode()
    with zipfile.ZipFile(archive,'w') as dest:
        for f,b in sorted(content.items()):
            entry=zipfile.ZipInfo(f,(2026,12,21,0,0,0))
            entry.create_system=3
            entry.external_attr=0o100644<<16
            dest.writestr(entry,b,compress_type=zipfile.ZIP_DEFLATED,compresslevel=7)
    with zipfile.ZipFile(archive) as dest:
        assert dest.testzip() is None and set(dest.namelist())==content.keys()
        for f,b in content.items(): assert dest.read(f)==b,f
    print(len(content),'entries',digest(Path(archive).read_bytes()))

if __name__=='__main__':
    package()
    if '--staged' in sys.argv:
        staged=subprocess.check_output(['git','diff','--cached','--name-only','-z']).decode().split('\0')[:-1]
        assert sorted(staged)==sorted(changes+[archive]),staged
        for f in [*changes,archive]:
            expected=Path(f).read_bytes()
            if f!=archive: expected=expected.replace(b'\r\n',b'\n')
            assert subprocess.check_output(['git','show',':'+f])==expected,f
        print('Index verified')
