"""An SVG with exact hit flags. Only plotted coordinates use floats."""
from pathlib import Path
from math import log2,log1p
k,A=47468,75235
G=2**A-3**k
def S(i):
    q,r=divmod(i*A,k)
    return q-int(13*k<=100*r<=54*k)
v=0
for i in range(k):v=3*v+(1<<S(i))
N=v
s=['<svg xmlns="http://www.w3.org/2000/svg" width="1160" height="800" viewBox="0 0 1160 800">',
'<rect width="1160" height="800" fill="#f7fafb"/><g font-family="Segoe UI, sans-serif" fill="#102d43">']
def text(x,y,label,size=17,bold=400):
    s.append(f'<text x="{x}" y="{y}" font-size="{size}" font-weight="{bold}">{label}</text>')
def line(x,y,u,v,col="#c0cfd6"):
    s.append(f'<line x1="{x}" y1="{y}" x2="{u}" y2="{v}" stroke="{col}"/>')
def dot(x,y,c,r):
    s.append(f'<circle cx="{x:.3f}" cy="{y:.3f}" r="{r}" fill="{c}"/>')
text(60,49,"Runde 48    /    Phase, Korrektur und ganzzahlige Belegung",28,650)
text(60,86,"I     Modell III   ·   665 Quellen   ·   Phase in Umläufen",19,600)
teal="#00766b";red="#bc4c21";blue="#355f98"
for j in range(5):
    y=325-j*50
    line(90,y,1090,y);text(35,y+5,str(j/4),14)
s.append(f'<rect x="90" y="{325-200*log2(1.05)}" width="1000" height="{200*log2(1.05)}" fill="#b4e9dc"/>')
acc=0;cnt=0;high=0
for i in range(665):
    x=90+1000*i/664
    ideal=i*log2(3)%1
    hit=20*v<=21*N
    h=v>=2*N
    assert (10*v<=21*N if h else hit)==hit
    cnt+=hit;high+=h
    dot(x,325-200*ideal,"#95a8b2",2.5)
    dot(x,325-200*(log2(v/N)%1),red if h else teal if hit else blue,2)
    dot(x,527-acc*4e8,teal,1.35)
    acc+=log1p(G/(3*v))/log1p(1)
    v,r=divmod(3*v+G,1<<(S(i+1)-S(i)));assert not r
assert 46<=cnt<=47 and acc<2.8e-7
text(90,350,"0",14);text(1070,350,"664",14)
text(180,350,f"{cnt} Bandtreffer (grün)    /    {high} hohe Quellen (orange)    /    übrige Quellen (blau)",15)
text(60,391,"II    Abweichung vom grauen Grundraster i log₂ 3   ·   in 10⁻⁹ Umläufen",18,600)
for j in [0,100,200]:
    line(90,527-j*0.4,1090,527-j*0.4);text(40,533-j*0.4,str(j),14)
text(90,554,"0",14);text(1070,554,"664",14)
text(60,601,"III   Getrennter ganzzahliger Prüfpfad   ·   N = 2²³ − 1   ·   Schritt 12",18,600)
n=2**23-1;v=3**12*2**11-1
assert 128*n<=v and 20*v<=21*128*n
x=90+20000*(v/(128*n)-1)
for j,t in enumerate(["Stufe 0     kein echter Treffer bei festem Start und zwölf Einsen","Stufe 7     exakter Wert "+str(v)+"   ·   reduzierte Höhe "+format(v/(128*n),".7f")+" N"]):
    y=644+67*j
    text(90,y,t,16);line(90,y+18,1090,y+18)
    if j:dot(x,y+18,teal,6)
    else:
        line(x-6,y+12,x+6,y+24,red);line(x-6,y+24,x+6,y+12,red)
text(90,760,"N",15);text(1030,760,"1,05 N",15)
s.append('</g></svg>')
Path('research/round48/phase.svg').write_text('\n'.join(s)+'\n',encoding='utf8')
print(cnt,high,acc)
