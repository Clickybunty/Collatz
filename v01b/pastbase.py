from pathlib import Path
import subprocess as sp,sys,os,json,tempfile,csv,re,hashlib
assert __debug__
d=Path('v01b')
ref=Path(sys.argv[1])
lp,paths=json.loads((ref/'env.json').read_text())
assert ref.name.startswith('v01lean_')
base='5305b9055f345f2b9fb880378f03127bccf4a887'
def git(*a):return sp.check_output(['git',*a])
def rows(p):return list(csv.DictReader(open('v01/'+p+'.csv',encoding='utf8')))
