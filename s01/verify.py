from pathlib import Path
from math import gcd,prod,comb
from fractions import Fraction as Q
import json,itertools,collections,sys,hashlib
assert __debug__
sys.set_int_max_str_digits(0)
out=Path('s01')
def write(f,x):
 (out/f).write_bytes((json.dumps(x,ensure_ascii=False,separators=(',',':'))+'\n').encode())
def val(w):
 b=s=0
 for a in w:
    assert a>=1
    b=3*b+(1<<s);s+=a
 return b,(1<<s)-3**len(w)
def formula(w):return sum(3**(len(w)-1-i)<<sum(w[:i]) for i in range(len(w)))
def data(w):
 k=len(w);assert k
 A=sum(w);B,D=val(w);g=gcd(B,D);q=abs(D)//g
 assert D and gcd(D,6)==1
 nums=[formula(w[i:]+w[:i]) for i in range(k)]
 assert nums[0]==B
 X=[Q(b,D) for b in nums]
 for i,a in enumerate(w):
    b=nums[i];c=nums[(i+1)%k]
    assert b>0 and b%2 and b%3 and gcd(b,D)==g and X[i].denominator==q
    assert (3*X[i]+1)/(1<<a)==X[(i+1)%k]
    assert (3*b+D)==c<<a and (3*b//g+D//g)&-((3*b//g+D//g))==1<<a
    if D>0 and q==1:assert b==D and a==2 # finite control only
 period=next(j for j in range(1,k+1) if w==w[j:]+w[:j])
 assert period==len(set(X))
 ans=dict(k=k,A=A,w=w,root=w[:period],B=B,D=D,g=g,q=q if D>0 else None,tops=nums,
          min=str(min(X)),max=str(max(X)),positive=D>0,above=B>D,divisible=B%D==0,primitive=k==period)
 if D>0:
    r=B%D
    ans.update(sigma=r,residues=[x%D for x in nums],relative=str(Q(r,D)),nearest=str(Q(min(r,D-r),D)),floorOK=min(X)>=4000000,wide=max(X)>2*min(X))
 return ans
def main():
 marks=[(2,),(2,2,2),(1,3),(1,1,3),(1,),(1,1),(3,),(1,1,3)*4,(1,1,2,4),(1,)+(2,)*40]
 rows=[];stats=[]
 for k in range(1,10):
    total=count=prim=pos=cand=partial=0
    for A in range(k,2*k+1):
        for cuts in itertools.combinations(range(1,A),k-1):
            w=tuple(y-x for x,y in zip((0,)+cuts,cuts+(A,)))
            if any(w[i:]+w[:i]<w for i in range(1,k)):continue
            p=next(j for j in range(1,k+1) if w[j:]+w[:j]==w)
            total+=p;count+=1
            if p<k:
                x,d=val(w[:p]);m=k//p
                s=1<<sum(w[:p]);r=3**p
                F=sum(s**(m-1-j)*r**j for j in range(m))
                assert val(w)==(x*F,d*F)
                continue
            row=data(w);rows.append(row);prim+=1
            if row['positive']:
                pos+=1
                if max(row['tops'])>row['D']:
                    cand+=1
                    partial+=row['g']>1
    assert total==comb(2*k,k)
    stats.append([k,total,count,prim,pos,cand,partial])
 write('words.json',rows)
 write('controls.json',[data(w) for w in marks])
 print(stats)
 for key in ['g','q']:
    t=max((r for r in rows if r['D']>0 and r['B']>r['D']),key=lambda r:r[key])
    print(t)
 write('counts.json',stats)
 models={}
 for name,X in [('X17',[47,55,71,73,83,107,125,169,343,499,535,665,667,889,1133,1241,1265]),('X10',[7,11,37,49,95,107,143,215,289,713]),('X5a',[7,65,1801,2123,2401]),('X5b',[7,73,737,1027,1265])]:
    Y=[(3*x+1)//((3*x+1)&-(3*x+1)) for x in X]
    assert prod(X)==prod(Y) and sorted(Y)!=X
    models[name]=[X,Y,sum(Y)-sum(X)]
 write('sets.json',models)
 n=0
 for i in range(1,5):
    for j in range(1,4):
        for uv in itertools.product(range(1,4),repeat=i+j):
            U,V=uv[:i],uv[i:]
            C,H=val(U);E,J=val(V);K=H*E-J*C
            for m in range(1,6):
                B,D=val(U*m+V);g=gcd(B,D)
                assert H*B-C*D==(K<<(m*sum(U)))
                assert gcd(D,K)==g*gcd(D//g,H)
                n+=1
 print('determinant',n)
def long():
 k,A=47468,75235
 D=2**A-3**k;res=[]
 for m in range(3):
    def s(i):
        t,r=divmod(i*A,k)
        return t-int((m==1 and i==35) or (m==2 and 13*k<=100*r<=54*k))
    w=bytes(s(i+1)-s(i) for i in range(k))
    b,d=val(w);assert d==D
    g=gcd(b,D);z=b;lo=hi=z; floors=[]; digest=hashlib.sha256()
    for a in w:
        floors.append(z//D)
        digest.update(z.to_bytes((A+64)//8,'big'))
        z,r=divmod(3*z+D,1<<a)
        assert not r and z%2
        lo=min(lo,z);hi=max(hi,z)
    assert z==b==lo and g<D
    floors.sort()
    gap=min(b-a for a,b in zip(floors,floors[1:]))
    print('floor gap',gap)
    res.append(dict(min_floor_gap=gap,index=m,k=k,A=A,B=b,D=D,g=g,q=D//g,sigma=b%D,minimum=lo//D,maximum=hi//D,sha=digest.hexdigest()))
    print(m,g.bit_length(),lo//D,hi//D,flush=True)
 write('large.json',res)
if __name__=='__main__':main();long()
