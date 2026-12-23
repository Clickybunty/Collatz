import sys
from pathlib import Path
sys.path.insert(0,str(Path('v01').resolve()))
import base
base.base='0a0ef7b8f00192aabbbc65cb27c11bb35ca28fd5'
base.out=Path('s03').resolve()
if '--archive' in sys.argv:
 import json
 files=json.loads((base.out/'build.json').read_bytes())['modules']
 original=base.get
 def from_manifest(*args,**kwargs):
  if args[:2]==('git','ls-tree'):return '\n'.join(files)
  return original(*args,**kwargs)
 base.get=from_manifest
base.build()
