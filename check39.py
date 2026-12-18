"""Integer verification of the common potential, with Lean input generation."""
from primes39 import old,out,boxes,json,Path
if not __debug__:raise RuntimeError

def run():
    F=json.loads((out/'potential.json').read_text())
    assert len(F)==81 and all(type(x)==int for x in F)
    records=json.loads((old/'pilot.json').read_text())['46']['rest']
    rows=json.loads((old/'checks.json').read_text())
    assert len(records)==len(rows)==33
    report={}
    lean=['import CollatzFormal.Flow39','namespace Collatz.R39','open R37',
          'set_option maxHeartbeats 6000000','set_option maxRecDepth 8192']
    for i,((n,A,path,tail),r) in enumerate(zip(records,rows)):
        w=r[-1]
        assert len(w)==46 and sum(w)==A and w[:41]==path
        X=boxes(n,w)
        assert [g[0] for g in X[-5:]]==tail
        costs=[]
        for j,G in enumerate(X):
            def value(x):
                y,b=divmod(3*x+1,2**w[j])
                assert not b and y%2
                return F[y%81]-F[x%81]
            costs.append(min(map(value,G)))
        score=sum(costs)
        assert score>0
        report[i]=dict(score=score,costs=costs)
        front=[g[0] for g in X[:6]]
        lean.extend([f'def row{i} : Data := ⟨{n},{w},{front},{tail+[n]}⟩',
                     f'theorem drift{i} : score row{i} row{i}.k = {score} := by decide +kernel'])
    lean.append('end Collatz.R39')
    (out/'scores.json').write_text(json.dumps(report)+'\n')
    Path('formal/lean/CollatzFormal/Tables39.lean').write_text('\n'.join(lean)+'\n',encoding='utf8')
    print(len(report),min(r['score'] for r in report.values()),max(r['score'] for r in report.values()))

if __name__=='__main__':run()
