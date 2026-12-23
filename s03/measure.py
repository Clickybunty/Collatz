from pathlib import Path
import time,os,json,platform,subprocess,sys,psutil
assert __debug__
out=Path('s03')
def run(name):
 t=time.perf_counter();peak=0
 p=subprocess.Popen([sys.executable,'-B','-X','utf8',str(out/(name+'.py'))])
 p0=psutil.Process(p.pid)
 while p.poll() is None:
  try:peak=max(peak,p0.memory_info().rss)
  except psutil.NoSuchProcess:break
  time.sleep(.02)
 assert p.wait()==0
 return dict(seconds=time.perf_counter()-t,sampledRSS=peak)
(out/'performance.json').write_text(json.dumps(dict(python=platform.python_version(),system=platform.system(),runs={x:run(x) for x in sys.argv[1:]}),indent=1))
