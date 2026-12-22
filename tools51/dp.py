from branch import *
def bounds(c,n,weight):
    N,t,s,R,M,x=(c['N'],c['t'],c['s'],c['R'],c['M'],c['X'][-1])
    q=t-n
    D={(0,0,0):(0,0,1)}
    states=[]
    for i in range(1,q+1):
        H={}
        top=min(((3*N+1)**i*x//N**(i+1)).bit_length()-1,s-(3**(t-i)).bit_length())
        for (u,r,h),(lo,hi,num) in D.items():
            for d in range(u+1,top+1):
                if i==1 and d!=step(x)[0]:continue
                l=3*lo+2**u;b=3*hi+2**u
                key=(d,l%M,h+weight(i,d,u))
                a,z,count=H.get(key,(l,b,0))
                H[key]=min(a,l),max(z,b),count+num
        D=H;states.append(len(D))
    cert=[]
    for (d,r,h),(l,b,num) in D.items():
        for mid in combinations(range(d+1,s),n-1):
            y=N;used=set(c['X'])
            w=tuple(v-u for u,v in zip((d,)+mid,mid+(s,)))
            for a in reversed(w):
                z=((y<<a)-1)//3
                if z<=N or z in used or z%3==0 or step(z)!=(a,y):break
                used.add(z);y=z
            else:
                if any((N<<v)*N**i>(3*N+1)**i*x or 3**(t-i)>=2**(s-v) for i,v in enumerate(mid,q+1)):continue
                L,B=l,b
                for v in (d,)+mid:L,B=3*L+2**v,3*B+2**v
                if (L-R)%M==0:cert.append([w,h,L,B,num])
    return cert,states
if __name__=='__main__':
    out={}
    for c in json.load(open('research/round51/branches.json'))[1:]:
        if not c.get('holes3'):continue
        for n in [2,3,4,5]:
            if not c['holes'+str(n)]:continue
            base,_=bounds(c,n,lambda i,d,u:0)
            assert any(a<=c['R']<=b for _,_,a,b,_ in base)
            for label,f in [('area',lambda i,d,u:d),('energy',lambda i,d,u:(d-u)**2),('square',lambda i,d,u:d*d),('time',lambda i,d,u:i*d)]:
                cert,states=bounds(c,n,f)
                assert sum(r[-1] for r in cert)==sum(r[-1] for r in base)
                if not any(a<=c['R']<=b for _,_,a,b,_ in cert):
                    key=str((c['N'],c['j'],n,label))
                    print(key,len(cert),sum(r[-1] for r in cert),max(r[-1] for r in cert))
                    out[key]=dict(base=base,cert=cert,states=states)
                    break
            else:continue
            break
    assert out
    Path('research/round51/dp.json').write_text(json.dumps(out,indent=1))
