from clean44 import run,out
from pathlib import Path
import shutil,sys
tmp=Path(sys.argv[1])
shutil.copyfile('audit_44/Escape44.lean',tmp/'Escape44.lean')
s=run(tmp,['Escape44.lean'],'extra.log')
assert s.count('depends on axioms:')==2 and 'sorryAx' not in s
(out/'extra.txt').write_text(s,encoding='utf8')
print(s)
