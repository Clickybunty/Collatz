"""Scientific plate. Horizontal coordinates enumerate tested steps, ordinate is log10 survivors."""
from pathlib import Path
import math,json
p=Path('research/round49')
d=json.loads((p/'sieve.json').read_text())['counts']
def xy(j):
    return 80+(j-24)*19,400-47*math.log10(max(1,d[str(j)]))
s=['<svg xmlns="http://www.w3.org/2000/svg" width="950" height="510" viewBox="0 0 950 510"><rect width="100%" height="100%" fill="white"/><g font-family="Arial,sans-serif" fill="#16324c">',
'<text x="40" y="38" font-size="24" font-weight="bold">Minima ohne erhöhten Treffer · 4 000 000 ≤ N &lt; 2³⁹</text>']
for n in range(8):
    y=400-47*n
    s.append(f'<path d="M75 {y}H885" stroke="#d8e3ec"/><text x="16" y="{y+4}">10^{n}</text>')
points=' '.join('%g,%g'%xy(j) for j in range(24,65))
s.append(f'<polyline points="{points}" fill="none" stroke="#006a71" stroke-width="3"/>')
for j in [24,36,53,64]:
    x,y=xy(j)
    s.append(f'<circle cx="{x}" cy="{y}" r="5" fill="#006a71"/><text x="{x+9}" y="{y-10}">{d[str(j)]:,}</text><text x="{x-9}" y="426">{j}</text>'.replace(',',' '))
s.append('<text x="80" y="467" font-size="16">U-Schritte ab dem Minimum · Logarithmische Skala bis Schritt 64</text><text x="650" y="467" fill="#a93816" font-weight="bold">Schritt 65 · kein Kandidat</text></g></svg>')
(p/'sieve.svg').write_bytes(('\n'.join(s)+'\n').encode())
