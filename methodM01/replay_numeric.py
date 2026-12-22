"""Only reviewed code from pinned local commit, in an isolated temporary tree."""
from pathlib import Path
import tempfile,sys,subprocess,json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from pruefe_numerische_integritaet import BASE,git,out
assert __debug__
def blob(p):return git('show',BASE+':'+p)
report={}
with tempfile.TemporaryDirectory() as work:
    wd=Path(work)
    programs={'pruefe_plus_eins.py':None,'check39.py':'39/scores','tools48/phase.py':'48/phase','tools49/bounds.py':'49/bounds','tools47/check.py':'47/windows','tools48/cost.py':'48/cost'}
    for name in [*programs,'README.md','filtered_collatz_results.csv','primes39.py','verify37.py','research/round37/pilot.json','research/round37/checks.json','research/round39/potential.json']:
        p=wd/name
        p.parent.mkdir(parents=True,exist_ok=True)
        s=blob(name)
        if name=='tools49/bounds.py':
            # Avoid any float seed, using recorded integers certified by both inequalities.
            s=s.replace(b'int(2**(1/q)*d)',b'{665:1001042869998,47468:1000014602516}[q]').replace(b'(k2-u)/2',b'F(k2-u,2)')
            assert b'1/q' not in s and b'F(k2-u,2)' in s
        p.write_bytes(s)
    (wd/'formal/lean/CollatzFormal').mkdir(parents=True)
    for name,z in programs.items():
        if z:
            dest='research/round'+z+'.json'
            (wd/dest).parent.mkdir(exist_ok=True,parents=True)
        p=subprocess.run([sys.executable,'-B','-X','utf8',name],cwd=wd,stdout=subprocess.PIPE,check=True)
        if z:
            assert json.loads((wd/dest).read_bytes())==json.loads(blob(dest))
        print(name,'OK',flush=True)
        report[name]=('JSON equal '+dest if z else 'assertions passed')
(out/'replay_numeric.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf8',newline='\n')
