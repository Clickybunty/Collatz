from base import *
tmp=Path(sys.argv[1])
modules='Height Layer Split Phase Jump Quota Interval Rank Small ThirtyFive'.split()
for mod in modules:
    path=src/'CollatzFormal'/(mod+'47.lean')
    f='CollatzFormal/'+path.name
    if not (tmp/f).exists() or (tmp/f).read_bytes()!=path.read_bytes() or not (tmp/f).with_suffix('.olean').exists():
        (tmp/f).write_bytes(path.read_bytes())
        try:
            print(f,run(tmp,['-o',f[:-5]+'.olean',f],f+'.log')[-200:])
        except RuntimeError as err:
            print((tmp/(f+'.log')).read_text(encoding="utf8")[:3000])
            (tmp/f).write_bytes(b'')
            sys.exit(1)
