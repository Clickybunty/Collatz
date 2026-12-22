from branch import *
from math import prod
from fractions import Fraction as F
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
assert __debug__
out=Path('research/round51')
X17=[47,55,71,73,83,107,125,169,343,499,535,665,667,889,1133,1241,1265]
X10=[7,11,37,49,95,107,143,215,289,713]
models={}
def audit(X,label):
    Y=[];A=0
    for x in X:
        y=3*x+1
        while y%2==0:y//=2;A+=1
        assert y==step(x)[1]
        Y.append(y)
    assert prod(X)==prod(Y) and len(set(Y))==len(X)
    T=sorted(set(X+Y));P=[sum(x<=t for x in X) for t in T];Q=[sum(y<=t for y in Y) for t in T]
    D=[a-b for a,b in zip(P,Q)]
    assert D==[sum((x<=t<y)-(y<=t<x) for x,y in zip(X,Y)) for t in T]
    W,E=[sum((b-a)*abs(z)**i for a,b,z in zip(T,T[1:],D)) for i in [1,2]]
    assert W==sum(abs(x-y) for x,y in zip(X,sorted(Y)))>=2 and W%2==0
    delta=[sum(x**i-y**i for x,y in zip(X,Y)) for i in range(1,5)]
    assert delta[1]
    models[label]=dict(X=X,Y=Y,A=A,product=prod(X),delta=delta,W=W,E=E,T=T,D=D,
        residues=[m for m in range(2,31) if sorted(x%m for x in X)==sorted(y%m for y in Y)])
    print(label,Y,A,W,E,delta[:2])
    fig,ax=plt.subplots(2,1,figsize=(9,4.7),sharex=True,layout='constrained')
    for v,l,col in [(P,'Quellen','#145876'),(Q,'Bilder','#bf531f')]:
        ax[0].step(T,v,where='post',label=l,color=col)
    ax[0].legend(loc='lower right');ax[0].set_ylabel('Anzahl')
    ax[0].set_title(f'{label}   |   W = {W}     ∫ D² = {E}',loc='left')
    for s,col in [(1,'#167763'),(-1,'#b64437')]:
        ax[1].fill_between(T,0,[s*max(s*d,0) for d in D],step='post',color=col,alpha=.8)
    ax[1].step(T,list(map(abs,D)),where='post',color='#19253b',label='|D|')
    ax[1].legend();ax[1].set(xlabel='Schwelle t',ylabel='Differenz D')
    for z in ax:z.grid(alpha=.18)
    fig.savefig(out/(label+'.png'),dpi=155)
    if label=='X5b':
        ax[0].set_ylabel('Count')
        ax[0].legend(['Sources','Images'],loc='lower right')
        ax[1].set(xlabel='Threshold t',ylabel='Difference D')
        fig.savefig(out/'X5b_EN.png',dpi=155)
    plt.close(fig)
for label,X in zip(['X17','X10','X5a','X5b'],[X17,X10,*json.loads((out/'small.json').read_text())['(5, 8)']['found']]):audit(X,label)
assert (models['X17']['A'],models['X17']['W'],models['X17']['E'],models['X17']['delta'][0])==(27,1092,2204,652)
assert models['X10']['delta'][:2]==[0,150912] and models['X10']['W']==420 and models['X10']['A']==16 and sum(X10)==1666 and prod(X10)==8989960472935166725
(out/'models.json').write_text(json.dumps(models,indent=1))
def path(x):
    X=[x]
    for _ in range(25):X.append(step(X[-1])[1])
    return X
a,b=path(4173263),path(4015387)
assert min(a+b)>=4000003 and a[20]==b[3]==6775967 and all(x!=y for x,y in zip(a,b))
(out/'hall.json').write_text(json.dumps([a,b]))
assert step(1)==(2,1) and step(2**300+1)[1]*2**step(2**300+1)[0]==3*(2**300+1)+1
assert check(47,17,27,7)['R']==78337
assert [2**(17-a-3)*z-3**8*103 for a,z in [(1,83),(5,1333)]]==[4153,6713]
c=json.loads((out/'branches.json').read_text())[-1]
r=c['R'];rows=json.loads((out/'dp.json').read_text())["(167, 16, 2, 'area')"]['cert']
assert len(rows)==239 and sum(v[-1] for v in rows)==1269 and all(not a<=r<=b for _,_,a,b,_ in rows)
assert (max(v[3] for v in rows if v[3]<r),min(v[2] for v in rows if v[2]>r))==(9931949,10201517)
fig,ax=plt.subplots(2,1,figsize=(9,5),layout='constrained',sharex=True)
for i,(w,(n,l,h,_)) in enumerate(c['pair'].items()):
    ax[0].plot([l,h],[i,i],'-o',color='#145876')
ax[0].set_yticks(range(3),list(c['pair']))
ax[0].set_title('N = 167   |   Intervalle nach Endpaar',loc='left')
for w,h,l,u,n in rows:ax[1].plot([l,u],[h,h],'.-',lw=1,ms=3,color='#167763' if u<r else '#bf531f')
for z in ax:z.axvline(r,color='#ad2742',ls='--',label='Bedarf');z.grid(alpha=.18)
ax[1].set(ylabel='Summe der Teiltiefen',xlabel='Offset');ax[0].legend()
fig.savefig(out/'split.png',dpi=155)
ax[0].set_title('N = 167   |   Intervals by terminal pair',loc='left')
ax[0].legend([ax[0].lines[-1]],['Target'])
ax[1].set_ylabel('Sum of partial depths')
fig.savefig(out/'split_EN.png',dpi=155)
