from verify import *
def F(s,r,n):return (s**n-r**n)//(s-r)
def root(w):return all(w!=w[i:]+w[:i] for i in range(1,len(w)) if len(w)%i==0)
pairs=cases=0
for k in range(2,6):
 for A in range((3**k).bit_length(),2*k+1):
    s,r=2**A,3**k
    words={}
    for t in itertools.combinations(range(1,A),k-1):
        w=tuple(y-x for x,y in zip((0,)+t,t+(A,)))
        C=val(w)[0]
        assert C not in words
        words[C]=w
    for C,E in itertools.combinations(words,2):
        pairs+=1
        for m,n in itertools.product(range(1,5),repeat=2):
            B,D=val(words[C]*m+words[E]*n)
            h=gcd(m,n)
            G=F(s,r,h);T=F(s,r,m+n);R=T//G
            assert B==C*T+s**m*F(s,r,n)*(E-C)
            assert gcd(B,T)==G*gcd(R,E-C)
            q=D//gcd(B,D)
            assert q%(R//gcd(R,E-C))==0
            if m+n>2:
                assert q*r>2**(k+1)*s**(m+n-h-1)
            cases+=1
u=(1,1,1,3,2,1,3);v=(3,3,1,1,1,1,2)
assert root(u+v)
C,H=val(u);E,J=val(v)
assert H==J and E-C==2*(2**12+3**7)
z=data(u+v)
assert z['q']>1
print(pairs,cases,C,E,z['D'],z['q'])
write('blocktest.json',dict(pairs=pairs,cases=cases,boundary=z))
def diff(w):
 b,D=val(w)
 if D<=0 or len(set(w))==1:return
 g=gcd(b,D)
 z=[val(w[i:]+w[:i])[0]//g for i in range(len(w))]
 L=gcd(*(p-z[0] for p in z))
 t=gcd(*(a-w[0] for a in w))
 assert L%(1<<min(w))==0 and (2**t-1)%(L>>min(w))==0 and (L>>min(w))%2
for row in json.loads((out/'words.json').read_bytes()):diff(row['w'])
