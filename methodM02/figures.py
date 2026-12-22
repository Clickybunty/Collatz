from pathlib import Path
import math,json
root=Path(__file__).resolve().parent
blue,red,green='#143650','#ba4016','#00776e'
def begin(title):
    return [f'<svg xmlns="http://www.w3.org/2000/svg" width="1040" height="460" viewBox="0 0 1040 460"><title>{title}</title><rect width="1040" height="460" fill="#faf9f5"/><g font-family="Arial, sans-serif" fill="{blue}"><text x="35" y="40" font-weight="bold" font-size="24">{title}</text>']
def label(x,y,t,col=blue,size=16):
    s.append(f'<text x="{x}" y="{y}" text-anchor="middle" fill="{col}" font-size="{size}">{t}</text>')
def end(name):
    (root/name).write_bytes(('\n'.join(s)+'</g></svg>\n').encode())
s=begin('Dieselben 144 Vorgänger von 11 in drei Anordnungen')
m=7
data=[]
for j in range(144):
    data.append(m)
    m=4*m+1
for col,(angle,title) in enumerate([(1/9,'40° pro Schritt'),((3-math.sqrt(5))/2,'Goldener Winkel'),(math.sqrt(2)-1,'Irrationale Drehung')]):
    x=180+340*col
    label(x,82,title)
    for j,n in enumerate(data):
        t=2*math.pi*j*angle
        r=138*math.sqrt((j+1)/144)
        s.append(f'<circle cx="{x+r*math.cos(t):.3f}" cy="{246+r*math.sin(t):.3f}" r="4" fill="{[red,blue,green][n%3]}"/>')
for i,c in enumerate([red,blue,green]):label(180+i*340,430,f'Rest {i} modulo 3',c)
end('angles.svg')
s=begin('Anteil verschiedener Endwerte nach ℓ verkürzten Schritten')
rows=json.loads((root/'results.json').read_text())['images']
for j in range(5):
    y=370-72*j
    s.append(f'<path d="M92 {y}H965" stroke="#c3cdd1"/>')
    label(51,y+5,str(25*j)+' %')
for i in range(16): label(96+57*i,397,str(i+1))
for k,c,title in [(1,red,'Obergrenze Aℓ / 2^ℓ'),(2,green,'Start ab 1'),(3,blue,'Start ab 10²⁰ + 1')]:
    pts=' '.join(f'{96+57*(r[0]-1)},{370-288*r[k]/2**r[0]:.4f}' for r in rows)
    s.append(f'<polyline points="{pts}" stroke="{c}" stroke-width="3" fill="none"/>')
    label(200+320*(k-1),438,title,c)
label(989,397,'ℓ')
end('images.svg')
