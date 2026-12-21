from pathlib import Path
import json,re,shutil
src=Path('formal/lean')
d=Path('research/round45/package/lean')
(d/'CollatzFormal').mkdir(exist_ok=True,parents=True)
shutil.copy(src/'lean-toolchain',d)
(d/'lakefile.toml').write_text((src/'lakefile.toml').read_text().split('[[require]]')[0]+'[[require]]'+(src/'lakefile.toml').read_text().split('[[require]]')[1]+'[[lean_lib]]\nname = "CollatzFormal"\n')
m=json.loads((src/'lake-manifest.json').read_text())
m['packages']=[p for p in m['packages'] if p['name']!='Matveev']
(d/'lake-manifest.json').write_text(json.dumps(m,indent=2)+'\n')
audit='import CollatzFormal\n'
for name in ['Definitions','Copy45','Prefix45','Adaptive45']:
    f='CollatzFormal/'+name+'.lean'
    shutil.copy(src/f,d/f)
    if name!='Definitions':
        for th in re.findall(r'^theorem (\w+)',(src/f).read_text(encoding='utf8'),re.M):
            audit+='#print axioms Collatz.R45.'+th+'\n'
(d/'CollatzFormal.lean').write_text('import CollatzFormal.Adaptive45\n')
(d/'Audit.lean').write_text(audit+'#print Collatz.R45.Witness\n#print Collatz.R45.Window\n#check Collatz.R45.fixedPair\n')
