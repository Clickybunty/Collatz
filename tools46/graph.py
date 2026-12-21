from collections import Counter,deque
from cells import json,out
import sys
assert __debug__
sys.setrecursionlimit(10000)
B=40000
V=range(B,B*21//20)
def graph(cap):
    adj={x:{} for x in V}
    rev={x:set() for x in V}
    for l in range(1,cap+1):
        for q in range(l+1):
            d,s=12*l+5*q,19*l+8*q
            a,b,c,e=3**d,2**s,60001**d,20000**d*2**s
            for x in V:
                for y in range(max(B,(x*a-1)//b),min(V.stop,1+(x+1)*c//e)):
                    assert y not in adj[x]
                    adj[x][y]=(d,s)
                    rev[y].add(x)
    seen=set();order=[]
    def visit(x,links,lst):
        if x in seen:return
        seen.add(x)
        for y in sorted(links[x]):visit(y,links,lst)
        lst.append(x)
    for x in V:visit(x,adj,order)
    seen.clear();cc=[]
    for x in reversed(order):
        if x not in seen:
            part=[]
            visit(x,rev,part);cc.append(part)
    live=set(V);rounds=[]
    while live:
        bad={x for x in live if not rev[x]&live or not adj[x].keys()&live}
        if not bad:break
        rounds.append(len(bad));live-=bad
    cycle=[]
    if live:
        path=[];x=min(live)
        while x not in path:
            path.append(x);x=min(adj[x].keys()&live)
        cycle=path[path.index(x):]+[x]
    z=dict(edges=sum(map(len,adj.values())),scc=Counter(map(len,cc)),trim=rounds,left=len(live),
        noIn=sum(not rev[x] for x in V),noOut=sum(not adj[x] for x in V),
        forcedLabel=sum(len(set(adj[x].values()))==1 for x in V),cycle=cycle)
    if cycle:
        k,s=map(sum,zip(*(adj[x][y] for x,y in zip(cycle,cycle[1:]))))
        z['sum']=[k,s]
        z['productImpossible']=not 3**k<2**s or (3*4000000+1)**k<2**s*4000000**k
    print({k:v for k,v in z.items() if k!='cycle'})
    return dict(summary=z,graph=adj)
(out/'graph.json').write_text(json.dumps({c:graph(c) for c in (1,2)},separators=(',',':')))
