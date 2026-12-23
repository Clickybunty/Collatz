import sys
from pathlib import Path
sys.path.insert(0,str(Path('v01').resolve()))
import base
base.base='1ebb7069ca066ae63be7b33e80593d058ab8425e'
base.out=Path('s02').resolve()
base.build()
