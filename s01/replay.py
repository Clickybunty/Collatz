from pathlib import Path
import subprocess as sp,sys,hashlib,shutil,tempfile
assert __debug__
with tempfile.TemporaryDirectory() as tmp:
    root=Path(tmp)
    for folder in ('s01','v01b'):
        (root/folder).mkdir()
    for name in ('bedingungen','nachtrag'):
        shutil.copyfile('v01b/'+name+'.json',root/'v01b'/(name+'.json'))
    for prog in ('verify','blocks','mosaic','extra','transfer'):
        shutil.copyfile('s01/'+prog+'.py',root/'s01'/(prog+'.py'))
        sp.run([sys.executable,'-B','-X','utf8','s01/'+prog+'.py'],cwd=root,check=True)
    for n in ('words','sets','large','counts','controls','blocktest','mosaic','extra','transfer'):
        file=Path('s01')/(n+('.csv' if n=='transfer' else '.json'))
        b=(root/file).read_bytes()
        assert b.replace(b'\r\n',b'\n')==file.read_bytes().replace(b'\r\n',b'\n'),file
        print(file,hashlib.sha256(b).hexdigest())
