"""Replay the interrupted anchors first, then all remaining 51..60 inputs."""
from pathlib import Path
from collections import Counter
import json
import pilot37 as dp

out = Path("research/round39")

def tick(s):
    if s["edges"] >= 20000000 or len(s.get("rest", [])) >= 20000:
        raise TimeoutError
    s["edges"] += 1

def run():
    dp.tick = tick
    first = [(51,47,81),(58,47,92)]
    batch = [(k,n,a) for k in range(51,61) for n,a in dp.anchors(k)]
    assert len(batch)==196 and set(first)<=set(batch)
    rows=[]
    for k,n,a in first+[r for r in batch if r not in first]:
        s=Counter()
        try:
            dp.compute(k,n,a,s)
        except TimeoutError:
            s['pending']=1
        rows.append([k,n,a,dict(s)])
        if s['edges']:
            print(k,n,a,s['edges'],len(s.get('rest',[])),s['pending'],flush=True)
        if len(rows)<3 or len(rows)%10==0 or len(rows)==len(batch):
            (out/'anchors.json').write_text(json.dumps(rows,separators=(',',':'))+'\n')

if __name__=='__main__':run()
