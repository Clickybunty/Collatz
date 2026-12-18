"""Test cyclic predecessor residues. No graph search, prices or error blocks."""
from primes39 import old,out,boxes,json
from collections import Counter

def fails(X,w,t):
    answer=[]
    for i,G in enumerate(X):
        B,S=0,0
        for j in range(i-t,i):
            B=3*B+2**S
            S+=w[j]
        r=B*pow(2**S,-1,3**t)%3**t
        if not any(x%3**t==r for x in G):answer.append([i,r])
    return answer

if __name__=='__main__':
    data=json.loads((old/'pilot.json').read_text())['46']['rest']
    rows=json.loads((old/'checks.json').read_text())
    assert len(rows)==len(data)==33
    report={}
    for i,(r,record) in enumerate(zip(rows,data)):
        w=r[-1]
        X=boxes(record[0],w)
        report[i]=[fails(X,w,t) for t in (1,2,3,4)]
    print([sum(bool(v[t]) for v in report.values()) for t in range(4)])
    (out/'history.json').write_text(json.dumps(report)+'\n')
