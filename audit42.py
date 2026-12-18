"""Audit all imports of the round 42 root. Run after lake build."""
import json, sys, re, hashlib
from collections import Counter
from pathlib import Path
import audit39 as a

a.out = Path("research/round42")
a.inv = a.base/"INVENTORY42.tsv"
a.audit = a.base/"Audit42.lean"
a.ax = a.base/"AXIOMS42.txt"
a.files = sorted(a.files+a.local)
for p in a.local:
    digest = hashlib.sha256(a.read(p).encode()).hexdigest()
    assert p.name+' '+digest in a.read(Path("research/round39/local38.txt"))
a.local = []
# Reuse the same Lean inventory, reachability and public axiom verification.
live = "--live" in sys.argv
if live:
    raw = a.lake(a.read(a.base/"Inventory35.lean"))
    a.inv.write_text("".join(l+"\n" for l in raw.splitlines() if l.startswith("CollatzFormal")),encoding="utf8")
names = a.inspect(a.read(a.inv),a.files)
code = "import CollatzFormal\n"+a.commands(names)
if live:
    a.audit.write_text(code,encoding="utf8")
    a.ax.write_text(a.lake(code),encoding="utf8")
assert code == a.read(a.audit)
a.compare(names,a.read(a.ax))
a.graph(names)
rows=[r for g in ('legacy','core','survey') for r in json.loads(a.read(Path('research/round33')/(g+'.json')))]
for i in [34,35,36,37,39,40,41,42]:
    rows+=json.loads(a.read(Path(f'research/round{i}/catalog.json')))
ids=[r.get('id',r.get('ID')) for r in rows]
assert None not in ids and Counter(ids)-Counter(set(ids))==Counter(['G02','G03'])
links=[n for r in rows if r.get('id','').startswith('R42.') for n in r['lean']]
assert sorted(links)==sorted(n for n in names if re.match(r'Collatz\.R42\.',n))
print("catalog",len(rows),len(set(ids)),Counter(r['primary'] for r in rows))
