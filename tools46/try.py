from base import *
import shutil
tmp=Path(sys.argv[1])
for f in ['Band46','Visits46']:
    path='CollatzFormal/'+f+'.lean'
    if (src/path).exists():
        shutil.copy(src/path,tmp/path)
        print(run(tmp,['-o',path[:-5]+'.olean',path],f+'.log')[-1000:])
