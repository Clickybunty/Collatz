from base import *
assert __debug__
tmp=Path(tempfile.mkdtemp(prefix='v01pkg_'))
(tmp/'CollatzFormal').mkdir()
(tmp/'env.json').write_bytes((Path(sys.argv[1])/'env.json').read_bytes())
files=['CollatzFormal/'+s+'.lean' for s in ['Definitions','Prefix45','Copy45','Adaptive45']]+['CollatzFormal.lean','Audit.lean']
for s in files:
    p='research/round45/package/lean/'+s
    (tmp/s).write_bytes(sp.check_output(['git','show',base+':'+p]))
    log=run(tmp,['-o',s[:-5]+'.olean',s],s+'.log')
    assert not re.search('sorry|axiom[^s]',log)
(out/'package.txt').write_bytes(('\n'.join(files)+'\n'+log).encode())
