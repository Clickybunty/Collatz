from pathlib import Path
import json,subprocess as sp,hashlib,re
def get(u):return sp.check_output(['curl.exe','--proto','=https','--max-time','35','-fsSL',u])
repo='iamkhayyam/the-collatz-conjecture'
pin='2ef8e6d495043274e052cb05bb2608dc5d5ef003'
res={}
try:
 j=json.loads(get('https://api.github.com/repos/'+repo+'/commits/HEAD'))
 head=j['sha']
 res['date']=j['commit']['committer']['date']
except sp.CalledProcessError:head='HEAD'
for rev in [pin,head]:
 b=get('https://raw.githubusercontent.com/'+repo+'/'+rev+'/LeanProofs/Basic.lean')
 t=b.decode('utf-8-sig').splitlines()
 res[rev]=dict(sha256=hashlib.sha256(b).hexdigest(),lines=len(t),uses=[i for i,l in enumerate(t,1) if 'no_nontrivial_cycles' in l])
 print(rev,res[rev])
 if rev==pin:print('\n'.join(str(i)+' '+t[i-1] for i in [*range(207,211),*range(254,264)]))
try:
 b=get('https://clickybunty.github.io/Collatz/')
 s=re.sub(r'\s+',' ',re.sub(r'<[^>]+>',' ',b.decode()))
 res['pages']=dict(sha256=hashlib.sha256(b).hexdigest(),hits={k:s.lower().count(k) for k in ['zurückgenommen','withdrawn','open','offen','runde 49','0.00418']})
 print(s[:200],res['pages'])
except sp.CalledProcessError:res['pages']='error'
Path('v01b/remote.json').write_text(json.dumps(res,indent=1))
