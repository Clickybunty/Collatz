from study import *
from math import log

def growth():
    x,w,_ = trajectory(27)
    k = np.arange(len(x))
    A = np.cumsum([0]+w)
    g = k*log2(3)-A
    R = np.cumsum([0]+[log2(1+1/(3*n)) for n in x[:-1]])
    r = np.log2(x)
    assert np.allclose(g+R,r-r[0])
    H = 32
    mins = [i for i in range(H+1) if all(3**(j-i)>2**int(A[j]-A[i])
                                        for j in range(i+1,H+1))]
    print('Minima',mins)
    table('orbit','i x outgoingDepth A g R logRadius minThrough32',
          [[i,n,w[i] if i<len(w) else '',A[i],g[i],R[i],r[i],int(i in mins)]
           for i,n in enumerate(x)])
    fig = plt.figure(figsize=(11,6),layout='constrained')
    grid = fig.add_gridspec(3,2,width_ratios=[1.15,1])
    ax = fig.add_subplot(grid[:,0],projection='polar')
    t = k*pi/8
    for i,a in enumerate(w):
        ax.plot(t[i:i+2],r[i:i+2],color=green if a==1 else red,lw=1+a*.35)
        if a>=4:
            ax.annotate('a='+str(a), (t[i],r[i]),xytext=(-26,6),textcoords='offset points',color=red)
    ax.scatter(t[mins],r[mins],facecolors='none',edgecolors=ink,s=55,zorder=5)
    ax.set(ylim=(0,12),yticks=[3,6,9,12],xticks=np.arange(8)*pi/4,
           xticklabels=[str(i) for i in range(0,16,2)])
    ax.grid(alpha=.25)
    ax.set_title('Start 27  ·  Radius log₂ x  ·  Schritte modulo 16',pad=19)
    for j in range(3):
        q = fig.add_subplot(grid[j,1])
        q.grid(axis='y',alpha=.2)
        q.axvline(H,color=ink,ls=':',lw=1)
        if j==0:
            q.plot(k,g+R,color=blue,label='log₂(x / 27)',lw=2.5)
            q.plot(k,g,color=ink,ls='--',label='g')
            q.scatter(mins,g[mins],s=24,c=yellow,zorder=4,label='Minima bis 32')
        elif j==1:
            q.step(k,A,where='post',color=red,label='Tiefe A')
            q.plot(k,k*log2(3),color=blue,label='k log₂ 3')
        else:
            q.plot(k,R,color=green,label='Korrektur R')
            q.set_xlabel('U-Schritte')
        q.legend(frameon=False,fontsize=9,loc='upper left',ncol=2)
    save(fig,'growth')

def curves():
    fig,axes = plt.subplots(1,3,figsize=(11,3.8),layout='constrained')
    t = np.linspace(0,5*pi,600)
    for ax,rad,label in zip(axes,[1+.5*t,np.exp(t*2*log(phi)/pi)],
                            ['Archimedisch','Logarithmisch · φ je Vierteldrehung']):
        ax.plot(rad*np.cos(t),rad*np.sin(t),color=green,lw=2)
        ax.set_title(label,fontsize=11)
    ax = axes[2]
    ax.set_title('Fibonacci · Quadrate und Kreisbögen',fontsize=11)
    start,d = 0j,1+0j
    for s in [1,1,2,3,5,8,13,21]:
        center = start-d*s
        z = center+d*s*np.array([0,1,1+1j,1j,0])
        ax.plot(z.real,z.imag,color='#9badba',lw=.8)
        arc = center+s*d*np.exp(1j*np.linspace(0,pi/2,80))
        ax.plot(arc.real,arc.imag,color=red,lw=2)
        if s>=3:
            p = center+s*d*(.4+.4j)
            ax.text(p.real,p.imag,str(s),ha='center',va='center')
        start,d = center+1j*s*d,1j*d
    for ax in axes:
        ax.set_aspect('equal')
        ax.axis('off')
    save(fig,'curves')
    fig,ax = plt.subplots(figsize=(7,3.3),layout='constrained')
    xs,w,_ = trajectory(27)
    j = np.arange(13)
    for factor,col in [(phi,blue),(1.5,red)]:
        ax.plot(j,j*log2(factor),ls='--',color=col,label=f'{factor:.4f} je Schritt')
    ax.plot(j,np.log2(np.array(xs[:13])/27),'o-',color=green,label='U ab 27')
    ax.set(xlabel='Schritt bei gleichem Winkelzuwachs',ylabel='log₂ des Radiusverhältnisses')
    ax.legend(frameon=False)
    save(fig,'scale')

def tree():
    fig,ax = plt.subplots(figsize=(10,4),layout='constrained')
    def branch(y,j):
        kids = [(a,((1<<a)*y-1)//3) for a in range(1,12)
                if ((1<<a)*y-1)%3==0 and 1<((1<<a)*y-1)//3<=1000 and j<4]
        points = [(a,branch(x,j+1)) for a,x in kids]
        if points:
            pos = np.mean([p for a,p in points])
        else:
            pos = len(leaves)
            leaves.append(y)
        for a,p in points:
            ax.plot([pos,p],[-j,-j-1],color=green if a==1 else '#94aabd',lw=1)
        ax.text(pos,-j,str(y),ha='center',va='center',fontsize=8,
                bbox=dict(fc='white',ec='none',pad=.6),color=red if y%3==0 else ink)
        return pos
    leaves = []
    branch(1,0)
    ax.axis('off')
    ax.set_title('U-Vorgänger bis 1 000  ·  vier Ebenen  ·  Vielfache von 3 in Rot')
    save(fig,'tree')

def angles():
    fig,axes = plt.subplots(1,2,figsize=(9,4),layout='constrained',sharey=True)
    dist = lambda x: abs((x*gold+.5)%1-.5)
    for ax,(u,m,b,d,title) in zip(axes,[(3,4,1,2,'1'),(11,16,5,8,'1 · 2')]):
        x = np.arange(u,100001,m)
        c = 3 if d==2 else 9
        y = (c*x+b)//d
        assert np.min(c*dist(x)+d*dist(y)) >= dist(b)-1e-9
        ax.scatter(dist(x),dist(y),color=blue,s=.4)
        ax.fill([0,dist(b)/c,0],[0,0,dist(b)/d],color=red,alpha=.35)
        ax.set(xlim=(0,.5),ylim=(0,.5),title='Maske '+title,xlabel='Start · Achsenabstand in Umläufen')
    axes[0].set_ylabel('Ende · Achsenabstand in Umläufen')
    save(fig,'angles')

angles()
growth()
curves()
tree()
