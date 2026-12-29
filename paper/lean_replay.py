"""Rebuild the S03 manifest and recheck exports without changing historical files."""
import contextlib
import json
import os
from pathlib import Path
import shutil
import subprocess as sp
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
os.chdir(ROOT)
sys.path.insert(0, str(ROOT / 'v01'))
import base


def main():
    if not __debug__:
        raise RuntimeError('Assertions required')
    spec = json.loads(Path('s03/build.json').read_bytes())
    with tempfile.TemporaryDirectory(prefix='paper_lean_') as folder:
        work = Path(folder)
        for directory in ['s01', 's02', 's03', 'v01', 'tools51']:
            (work / directory).mkdir()
            for pattern in ['*.py', '*.lean']:
                for src in Path(directory).glob(pattern):
                    shutil.copy(src, work / directory)
        # base.build creates its own v01lean_* work tree in the temp directory.
        tempfile.tempdir = str(work)
        base.base = spec['base']
        base.out = work
        if len(sys.argv) == 2:
            build = Path(sys.argv[1]).resolve()
            result = json.loads(Path('research/ausschluss/build.json').read_bytes())
            assert result['external'] == spec['external'] and result['lean'] == spec['lean']
            assert set(result['modules']) == set(spec['modules']) | {'CollatzFormal/Escape44.lean'}
        else:
            with (work / 'build.log').open('w', encoding='utf8') as log:
                with contextlib.redirect_stdout(log):
                    build = base.build()
            result = json.loads((work/'build.json').read_bytes())
            assert result == spec
        print(result['lean'], len(result['modules']), 'modules OK', flush=True)
        for module in result['modules']:
            assert (build/module).read_bytes() == (ROOT/'formal/lean'/module).read_bytes()
            assert (build/module).with_suffix('.olean').is_file()

        def run(script, *args):
            print(script, ' '.join(args), flush=True)
            sp.run([sys.executable, '-B', '-X', 'utf8', script, *args],
                   cwd=work, check=True)

        # The R51 kernel driver resolves module names in formal/lean.
        (work/'formal/lean/CollatzFormal').mkdir(parents=True)
        (work/'research/round51').mkdir(parents=True)
        shutil.copy(build/'CollatzFormal/Balance51.lean', work/'formal/lean/CollatzFormal')
        run('tools51/kernel.py', str(build))
        report = json.loads((work/'research/round51/kernel.json').read_bytes())
        assert report['roots'] == json.loads(Path('research/round51/kernel.json').read_bytes())['roots']
        print('R51', len(report['roots']), 'roots OK', flush=True)
        modules = 'Grain Diff More Intervals+ Transport+ Cases+ Extensions+ Packing+ Lattice+ Bridge+ Hull+ RunBound+ Certificate+'
        run('s03/check.py', str(build), *modules.split())
        run('s03/kernel.py', 'export', str(build))
        report = json.loads((work/'s03/kernel.json').read_bytes())
        assert set(report['roots']) == set(json.loads(Path('s03/kernel.json').read_bytes())['roots'])
        print('S03', len(report['roots']), 'roots OK', flush=True)
        print('fresh export SHA-256', report['sha256'])
        print('stored export SHA-256', json.loads(Path('s03/kernel.json').read_bytes())['sha256'])


if __name__ == '__main__':
    main()
