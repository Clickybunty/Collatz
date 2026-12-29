"""Replay paper calculations in isolated directories. Log actual stdout."""
from pathlib import Path
import argparse
import json
import shutil
import subprocess as sp
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent


def run(folder, script, *args):
    cmd = ['-B', '-X', 'utf8', script, *args]
    print('$ python', *cmd, flush=True)
    proc = sp.run([sys.executable, *cmd], cwd=folder, stdout=sp.PIPE,
                  stderr=sp.STDOUT, encoding='utf8')
    print(proc.stdout.rstrip(), flush=True)
    proc.check_returncode()


def core():
    for bits in ('22', '33'):
        run(ROOT, 'research/ausschluss/abstieg.py', bits)
    run(ROOT, 'research/ausschluss/pruefen.py')
    run(ROOT, 'paper/crosscheck.py')


def early(folder):
    for src in ('tools45', 'tools46'):
        shutil.copytree(ROOT/src, folder/src, ignore=shutil.ignore_patterns('__pycache__'))
    out = folder/'research/round46'
    out.mkdir(parents=True)
    for script in ('control','multiple'):
        run(folder, 'tools45/'+script+'.py')
    for script in ('cells','independent','children','cert','graph'):
        run(folder, 'tools46/'+script+'.py')
    for path in sorted(out.iterdir()):
        ref = ROOT/path.relative_to(folder)
        if path.suffix == '.json':
            assert json.loads(path.read_bytes()) == json.loads(ref.read_bytes()), ref
        else:
            assert path.read_text(encoding='utf8') == ref.read_text(encoding='utf8'), ref
        print(path.name, 'OK')


def rounds(folder):
    scripts = {47: 'check replay coverage returns models',
               48: 'depth cost phase models small',
               49: 'bounds prefix sieve recheck',
               50: 'residue check chains'}
    for i, batch in scripts.items():
        src = 'tools'+str(i)
        shutil.copytree(ROOT/src, folder/src, ignore=shutil.ignore_patterns('__pycache__'))
        out = folder/('research/round'+str(i))
        out.mkdir(parents=True)
        for name in batch.split():
            run(folder, src+'/'+name+'.py')
        files = sorted(out.glob('*.json'))
        assert len(files) == len(batch.split())
        for path in files:
            ref = ROOT/path.relative_to(folder)
            assert json.loads(path.read_bytes()) == json.loads(ref.read_bytes()), ref
        print('R'+str(i),'JSON OK:', *(p.name for p in files), flush=True)


def historical(folder):
    run(ROOT, 's01/replay.py')
    for name in ('s02','s03','beratung03','tools51'):
        shutil.copytree(ROOT/name, folder/name, ignore=shutil.ignore_patterns(
            '*.zip', '*.pdf', '*.png', '__pycache__'))
    out = folder/'research/round51'
    out.mkdir(parents=True)
    shutil.copyfile(ROOT/'research/round51/search1.json', out/'search1.json')
    run(folder, 's02/verify.py')
    for name in 'hunt models independent small structure mutate bounded cuts audit'.split():
        run(folder, 's03/'+name+'.py')
    for name in 'branch dp small check joint budget'.split():
        run(folder, 'tools51/'+name+'.py')
    for sub, filenames in [
        ('research/round51','branches dp small models hall joint budget'),
        ('s03','candidate candidateHits combined306Hits valley306Hits independent '
               'small structure mutations bounded tiny theorems')]:
        for stem in filenames.split():
            path = Path(sub)/(stem+'.json')
            assert json.loads((folder/path).read_bytes()) == json.loads((ROOT/path).read_bytes()), path
        print(sub, 'JSON OK:', filenames, flush=True)
    for name in ['matrix', 'cuts']:
        path = Path('s03')/(name+'.csv')
        assert (folder/path).read_text(encoding='utf8') == (ROOT/path).read_text(encoding='utf8'), path
        print(path.as_posix(), 'OK')
    run(ROOT, 'tools51/audit.py')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    parser = argparse.ArgumentParser()
    parser.add_argument('suite', choices=['core', 'historical', 'rounds', 'early'])
    suite = parser.parse_args().suite
    print('Python', sys.version.split()[0], suite, flush=True)
    if suite == 'core':
        core()
    else:
        with tempfile.TemporaryDirectory() as work:
            {'rounds': rounds, 'historical': historical, 'early': early}[suite](Path(work))
    print(suite, 'OK')
