"""Run the publication suites and archive checks from the repository root."""
import sys, subprocess, pathlib, concurrent.futures
here=pathlib.Path(__file__).resolve().parent
build=sys.argv[1]
nano=str(pathlib.Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/nanoda_bin.exe')
jobs={s:['paper/tests.py',s] for s in ('core','historical','rounds','early')}
jobs.update(index=['paper/inventar.py'],pdf=['paper/pdf_check.py'],
    factors=['research/ausschluss/teiler_a.py','--scan'],
    supplement=['research/ausschluss/replay.py',nano],s03=['s03/kernel.py',nano],
    replay=['paper/lean_replay.py',build],v01=['v01/test.py'],zip45=['tools45/testzip.py'])
def run(job):
    name,args=job
    log=here/(name+'.log')
    with log.open('wb') as out:
        p=subprocess.run([sys.executable,'-B','-X','utf8',*args],cwd=here.parents[1],
                         stdout=out,stderr=subprocess.STDOUT)
    print(name,p.returncode,flush=True)
    return p.returncode
with concurrent.futures.ThreadPoolExecutor(4) as pool:
    sys.exit(int(any(list(pool.map(run,jobs.items())))))
