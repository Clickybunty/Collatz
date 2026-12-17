"""Join on an exact value plus the still active components."""
from pruefe_runde36 import *
def main():
    for key in ('14','20','Wide14','test','Wide20'):
        if key=='Wide20' and not (root/'relationsWide20.json').exists():continue
        if key=='test':
            d=read(root/'noGreedy20.json')
            R={t:project(w,X,s) for t,w,X,s in [('L',d['W'][:4],d['X'][:5],-1),('R',d['W'][4:],d['X'][4:],0)]}
            assert not R['L']['Z'].keys()&R['R']['Z'].keys()
        else:
            d=read(root/('seam'+key+'.json'))
            R=read(root/('relations'+key+'.json'))
        w=d['W'];A=R['L']['paths'];B=R['R']['paths']
        if type(A)==dict:A=json.loads(gzip.decompress((root/A['file']).read_bytes()))
        tables=[]
        for T,W,s in ((A,w[:4],-1),(B,w[4:],0)):
            table={}
            for p in T:
                E=errs(W,p)
                if min(E)>=0:table.setdefault(p[s],[]).append((p,E))
            tables.append(table)
        L,H=tables
        both=L.keys()&H.keys()
        joins={}
        for y in sorted(both):
            for (p,e),(q,f) in product(L[y],H[y]):
                if len(set(p+q))==9 and all(e[i]==f[j] for i in range(4) for j in range(i) if w[i]==w[j+4]):
                    joins[y]=p+q[1:]
                    break
        print(key,len(both),len(joins),next(iter(joins.values()),None))
        record('joins'+key,dict(values=sorted(both),linked=joins))
if __name__=='__main__':main()
