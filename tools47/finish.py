from base import *
import hashlib
assert __debug__
tmp=Path(sys.argv[1])
j=out/'build.json'
b=json.loads(j.read_text())
for mod in 'Height Layer Split Phase Jump Quota Interval Rank Small ThirtyFive'.split():
    f='CollatzFormal/'+mod+'47.lean'
    assert (tmp/f).with_suffix('.olean').is_file()
    if f not in b['modules']: b['modules'].append(f)
for f in ['CollatzFormal.lean']:
    (tmp/f).write_bytes((src/f).read_bytes())
    run(tmp,['-o',f[:-5]+'.olean',f],f+'.log')
    if f not in b['modules']: b['modules'].append(f)
for f in b['modules']:
    assert (tmp/f).read_bytes()==(src/f).read_bytes()
j.write_text(json.dumps(b,indent=2)+'\n')
sys.path.insert(0,str(Path('audit_44').resolve()))
import inspect44
inspect44.out=out
inspect44.inspect_project(tmp)
