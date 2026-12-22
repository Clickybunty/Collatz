from pathlib import Path
import json
assert __debug__
out=[]
for j in range(64):
 maximum=0
 for i in range(j*16384,(j+1)*16384):
    n=x=4*i+3
    for b in range(330):
        if x<n:break
        x=(3*x+1)//2 if x%2 else x//2
    else:raise AssertionError(n)
    maximum=max(maximum,b)
 out.append([j,maximum])
assert [81*h for h in range(-53,10) if (h>0 and 81*h%16==10) or (h<=0 and 81*h%64 in (42,0))]==[0]
print(max(x[1] for x in out))
Path('v01b/chunks.json').write_text(json.dumps(out))
