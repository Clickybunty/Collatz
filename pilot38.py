"""One thread. Reuse exactly the transition accounting and DP of round 37."""
import pilot37 as dp
from reserve38 import out,json,Counter
import time,gc
if not __debug__:raise RuntimeError

def run():
    data={}
    out.mkdir(exist_ok=True,parents=True)
    for k in range(51,61):
        gc.collect()
        dp.start=time.monotonic()
        pairs=list(dp.anchors(k))
        stats=Counter()
        for i,(n,A) in enumerate(pairs):
            try:dp.compute(k,n,A,stats)
            except TimeoutError:
                stats['pending']=pairs[i:]
                break
        stats['inputs']=len(pairs)
        stats['ms']=round(1000*(time.monotonic()-dp.start))
        data[k]=dict(stats)
        print(k,len(pairs),stats['edges'],len(stats.get('rest',[])),len(stats.get('pending',[])),flush=True)
        (out/'pilot.json').write_text(json.dumps(data,separators=(',',':'))+'\n')

if __name__=='__main__':run()
