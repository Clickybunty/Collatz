"""Read pinned public sources as text only. No external code is executed."""
import hashlib
import subprocess
import sys


def check(text, tag, audit=''):
    """Optional independent type and dependency check in our Lean environment."""
    if '--lean' not in sys.argv:
        return
    if re.search(r'\b(run_cmd|initialize|unsafe|macro|elab|syntax|native_decide|extern|IO|meta|partial)\b|#eval',text):
        print('Manual review required',tag)
        return
    from pathlib import Path
    result = subprocess.run(['lake','env','lean','--stdin'],cwd=Path('formal/lean'),
                            input=text+'\n'+audit+'\n',encoding='utf-8',capture_output=True)
    print('LEAN32',tag,result.returncode,result.stdout[-2500:],result.stderr[-400:],flush=True)
import io
import json
import re
import zipfile
from urllib.request import urlopen
from urllib.parse import quote

repos = [
    ('iamkhayyam/the-collatz-conjecture','2ef8e6d495043274e052cb05bb2608dc5d5ef003'),
    ('Shinsuke-Hamaji/collatz-proof-lean4','829b32478a78b8169500eb44d571294011859ef7'),
    ('gotrevor/tao-collatz','907302e6dcf796ad64261d668b18b12fecdd7096'),
    ('AEjonanonymous/Collatz','8587456ef22d1b06aa529e3ff75246a730ad7965')]


def read(url):
    if url.startswith('https://zenodo.org/'):
        return subprocess.check_output(['curl','-fsSL','--max-time','60',url])
    with urlopen(url, timeout=50) as stream:
        return stream.read()


for repo, sha in repos:
    print(repo,sha,flush=True)
    try:
        with zipfile.ZipFile(io.BytesIO(read(f'https://codeload.github.com/{repo}/zip/{sha}'))) as z:
            lean = [p for p in z.namelist() if p.endswith('.lean')]
            print('Lean files',len(lean))
            for p in z.namelist():
                if p.endswith(('PROOF_STATUS.md','lean-toolchain','/README.md')) and p.count('/')==1:
                    print(p,z.read(p).decode()[:3800])
            for p in lean:
                lines = z.read(p).decode('utf-8-sig').splitlines()
                if p.endswith(('CollatzComplete_EN.lean','LeanProofs/Basic.lean','/Statement.lean','Collatz_#1.lean')):
                    print('DETAIL',p,'\n'.join(lines[-72:]))
                findings = [(j,s.strip()) for j,s in enumerate(lines,1)
                            if re.search(r'\b(axiom|sorry|admit|native_decide|unsafe)\b|#print axioms',s)
                            and not s.strip().startswith('--')]
                if p.endswith('CollatzComplete_EN.lean'):
                    check('\n'.join(lines),p)
                    fixed=re.sub(r'(?m)^(\s*\| )h ',r'\1ind ', '\n'.join(lines))
                    if fixed != '\n'.join(lines):
                        check(fixed,p+'-adapted')
                if p.endswith('JSP-000941.lean'):
                    check('\n'.join(lines),p)
                if p.endswith('LeanProofs/Basic.lean'):
                    print('NAMESPACE',[s for s in lines if s.startswith('namespace ')])
                    ns = next((s.split()[1]+'.' for s in lines if s.startswith('namespace ')), '')
                    check('\n'.join(lines),p,'\n'.join('#print axioms '+ns+name for name in
                          ['E_empty','three_pow_ne_two_pow','no_nontrivial_cycles',
                           'no_divergent_orbits','collatz_convergence']))
                    print('STEP',lines[206:211])
                if p.endswith('CollatzComplete_EN.lean'):
                    print('TREE',lines[:45])
                if p.endswith('TaoCollatz/Statement.lean'):
                    for i,line in enumerate(lines):
                        if line.startswith('theorem tao_collatz '):
                            print(lines[i:i+7])
                if findings:
                    print(p,len(findings),findings[:5])
                if len(lean)<15 and 'JPN' not in p:
                    print(p, '\n'.join(f'{i} {s}' for i,s in enumerate(lines,1)
                        if re.search('^(def|theorem|inductive|abbrev|structure|opaque|example|lemma) ',s))[-2600:])
                    print('\n'.join(lines[-18:]))
    except Exception as e:
        print(type(e).__name__,e)
record=json.loads(read('https://zenodo.org/api/records/18601487'))
print(record['metadata']['creators'],record['metadata'].get('version'),record['metadata']['publication_date'])
for item in record['files']:
    buf=read('https://zenodo.org/records/18601487/files/'+quote(item['key'])+'?download=1')
    if 'md5:'+hashlib.md5(buf).hexdigest()!=item['checksum']:
        raise ValueError('checksum')
    print(item['key'],item['checksum'])
    if item['key'].endswith('.pdf'):
        try:
            from pdfminer.high_level import extract_text
            print('PDF_TEXT',extract_text(io.BytesIO(buf))[:30000])
        except ImportError:
            print('Install pdfminer.six for text extraction.')
    if item['key'].endswith('.lean'):
        print(buf.decode('utf-8-sig'))
        if hashlib.md5(buf).hexdigest()=='b9661bc51ff12c89ee8dc0ef72c34263':
            check(buf.decode('utf-8-sig'),'Zenodo','\n'.join('#print axioms '+name for name in
                 ['universal_balance','uniqueness_of_residue','terminal_state','odd_power_of_two_is_one']))
