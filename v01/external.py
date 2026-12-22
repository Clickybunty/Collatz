"""Read-only public HTTPS. No downloaded program is executed."""
from pathlib import Path
import re,hashlib,subprocess,json,concurrent.futures,urllib.parse
import pymupdf
out=Path('v01')
refs={}
for f in ['COLLATZ_EXTERNE_LEAN_FORSCHUNG.md','COLLATZ_RUNDE32_P9_EXTERNE_LEAN_ANALYSE.md','COLLATZ_RUNDE39_EXTERNER_ABGLEICH.md']:
    for repo,sha,p in re.findall(r'https://github.com/([\w.-]+/[\w.-]+)/blob/([0-9a-f]{40})/([^#\s)]+)',Path(f).read_text('utf8')):
        if p.endswith(('.lean','.md','.txt')):refs[repo,p]=sha
refs['azadveersingh/hercher-lean','formal/Collatz/Cycles.lean']='HEAD'
refs['jcobosmeta/lean-matveev-theorem','Matveev/Statement.lean']='4ecdc9f1dc6bac40a7f61ca41f620b176704e550'
def get(url):
    return subprocess.check_output(['curl.exe','-fsSL','--proto','=https','--max-time','35',url],stderr=subprocess.DEVNULL)
def sample(t):
    (repo,p),sha=t
    res=dict(repo=repo,path=p,pin=sha)
    for version in dict.fromkeys([sha,'HEAD']):
        u=f'https://raw.githubusercontent.com/{repo}/{version}/{p}'
        try:
            b=get(u)
            lines=b.decode('utf-8-sig').splitlines()
            res[version]=dict(sha256=hashlib.sha256(b).hexdigest(),lines=len(lines),markers=[i for i,l in enumerate(lines,1) if re.search(r'\b(sorry|axiom|admit|native_decide)\b',l)])
            if sha==version:
                for i,l in enumerate(lines,1):
                    if re.search(r'^(?:theorem|lemma|def|inductive) (?:no_nontrivial_cycles|collatz_step|collatz\b|collatz_conjecture_of_le_two_pow_71|Tstar_open|no_101_cycle_2_71|no_m_cycle_le_82|sharp_cycle_bound_665|tao_collatz |not_isMCycle_of_le_100|generation_lt_value|InFullTree3D|CollatzGeneration)',l):
                        print(repo,p,i,' '.join(lines[i-1:i+4])[:350],flush=True)
        except Exception as e:res[version]=type(e).__name__
    return res
with concurrent.futures.ThreadPoolExecutor(5) as pool:
    records=list(pool.map(sample,sorted(refs.items())))
(out/'external.json').write_text(json.dumps(records,indent=2))
try:
    rec=json.loads(get('https://zenodo.org/api/records/18601487'))
    z=dict(date=rec['metadata']['publication_date'],version=rec['metadata'].get('version'),title=rec['metadata']['title'],authors=[c['name'] for c in rec['metadata']['creators']],latest=rec['links'].get('latest'),files={})
    for f in rec['files']:
        b=get('https://zenodo.org/records/18601487/files/'+urllib.parse.quote(f['key'])+'?download=1')
        assert 'md5:'+hashlib.md5(b).hexdigest()==f['checksum']
        z['files'][f['key']]=hashlib.sha256(b).hexdigest()
        if f['key'].endswith('.pdf'):
            with pymupdf.open(stream=b,filetype='pdf') as d:
                for page in d:
                    lines=page.get_text().splitlines()
                    print(page.number+1,' '.join(l for l in lines if re.search('terminat|induct|empty|balance|converg',l,re.I))[:500])
        if f['key'].endswith('.lean'):print([l for l in b.decode().splitlines() if l.startswith(('theorem','def '))][:25])
    (out/'zenodo.json').write_text(json.dumps(z,indent=2))
except Exception as e:print(type(e).__name__,str(e)[:150])
