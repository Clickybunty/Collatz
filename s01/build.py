import sys
from pathlib import Path
sys.path.insert(0,str(Path('v01').resolve()))
import base
base.base='2b73e2397d1fe81f960679a53f9861ed38c1d268'
base.out=Path('s01').resolve()
base.build()
