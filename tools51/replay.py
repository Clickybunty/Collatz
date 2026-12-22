from pathlib import Path
import subprocess as sp,sys,hashlib
assert __debug__
out=Path('research/round51')
names=['branches','dp','small','models','hall','joint','budget']
def digests():
    return {n:hashlib.sha256((out/(n+'.json')).read_bytes().replace(b'\r\n',b'\n')).hexdigest() for n in names}
initial=digests()
logs=[]
for key in ['branch','dp','small','check','joint','budget','audit']:
    cmd=[sys.executable,'-B','-X','utf8','tools51/'+key+'.py']
    log=sp.check_output(cmd).decode().replace('\r\n','\n')
    logs.append(key+' OK\n'+log)
    print(key,'OK',flush=True)
assert initial==digests()
(out/'replay.txt').write_text('\n'.join(logs)+'\n'+'\n'.join(v+'  '+n+'.json' for n,v in initial.items())+'\n',encoding='utf8')
