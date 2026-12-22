"""Discrete offset fibre and measured T potential. No graphical inference."""
from pathlib import Path
import math,json
root=Path('research/round50')
def svg(name,title,parts):
    doc=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 300" role="img">',
         '<rect width="960" height="300" fill="#f3f7fa"/>',
         '<g font-family="Arial,sans-serif" fill="#122f4a" text-anchor="middle" font-size="17">',
         f'<text x="480" y="40" font-weight="bold" font-size="23">{title}</text>']
    (root/(name+'.svg')).write_bytes(('\n'.join(doc+parts+['</g></svg>'])+'\n').encode())
def label(x,y,t):return f'<text x="{x}" y="{y}">{t}</text>'
def dot(x,y,c):return f'<circle cx="{x}" cy="{y}" r="8" fill="{c}" stroke="#193956" stroke-width="2"/>'
a,b='#00867e','#ee865a'
joint=json.loads((root/'rest.json').read_text()) [0]['joint']
parts=['<path d="M62 145 H898" stroke="#90a6b1" stroke-width="2"/>']
for i in range(12):
    x=62+76*i
    n=421+72*i
    parts.extend([label(x,182,n),dot(x,145,a if str(n) in joint else (b if n in [637,853,1213] else 'white'))])
    if n in [637,853,1213]:parts.append(label(x,116,'Lücke' if n<925 else 'R'))
parts.extend([label(480,235,'Grün markiert die sechs erreichbaren Offsets der gemeinsamen Klasse.'),label(480,263,'Orange markiert zwei Innenlücken und das äußere Ziel. Abstand von 925 bis 1213 = 288.')])
svg('rest','Gemeinsame Restklasse 61 modulo 72',parts)
n=13007
parts=[]
dots=[]
for i in range(13):
    x=96+65*i
    y=round(228-38*math.log2((n+1)/13008),3)
    dots.append((x,y,n))
    n=n//2 if n%2==0 else (3*n+1)//2
for i in range(4):
    y=228-38*i
    parts.extend([label(53,y+6,i),f'<path d="M84 {y} H902" stroke="#bfced4"/>'])
parts.append('<polyline fill="none" stroke="#123b55" stroke-width="3" points="'+' '.join(f'{x},{y}' for x,y,n in dots)+'"/>')
for i,(x,y,n) in enumerate(dots):
    parts.extend([dot(x,y,b if n%27==20 else a),label(x,257,i)])
    if n%27==20:parts.append(label(x,y-17,n))
svg('gate','Potentialgewinn in Bit ab 13007',parts+[label(480,287,'T-Schritte ab Start   /   Orange markiert die Besuche von 20 modulo 27')])
