import sys
from pathlib import Path
sys.path.insert(0,str(Path('v01').resolve()))
import base
base.base='0a0ef7b8f00192aabbbc65cb27c11bb35ca28fd5'
base.out=Path('s03').resolve()
base.build()
