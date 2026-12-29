"""Index the frozen Git tree, including files absent in a local working copy."""
from collections import Counter
import json
from pathlib import Path
import subprocess as sp
import sys

REF = 'bf42b174543b59e3bc4c0b161e42626de90ab432'
HERE = Path(__file__).resolve().parent
OUT = HERE/'daten.tsv'
DATA = {'.csv','.tsv','.json','.txt','.log'}
SOURCES = {'.md','.py','.tex','.lean','.bib'}


def inventory():
    tree = sp.check_output(['git', 'ls-tree', '-r', '-z', '--full-tree', REF], cwd=HERE)
    rows = ['Pfad\tGit-Objekt\tBytes\tEinheit\tAnzahl']
    counts = Counter()
    with sp.Popen(['git', 'cat-file', '--batch'], cwd=HERE, stdin=sp.PIPE,
                  stdout=sp.PIPE) as cat:
        for record in tree.rstrip(b'\0').split(b'\0'):
            head, path = record.decode('utf8').split('\t', 1)
            key = head.split()[2]
            ext = Path(path).suffix.lower()
            counts[ext] += 1
            if ext not in DATA | SOURCES:
                continue
            cat.stdin.write(key.encode()+b'\n')
            cat.stdin.flush()
            _, kind, size = cat.stdout.readline().split()
            raw = cat.stdout.read(int(size))
            if kind != b'blob' or cat.stdout.read(1) != b'\n':
                raise ValueError(path)
            if ext in SOURCES:
                raw.decode('utf-8-sig')
                continue
            unit, n = 'Zeilen', len(raw.splitlines())
            if ext == '.json':
                obj = json.loads(raw, parse_int=str)
                if isinstance(obj, dict):
                    unit, n = 'Schlüssel', len(obj)
                elif isinstance(obj, list):
                    unit, n = 'Listenelemente', len(obj)
                else:
                    unit, n = 'Skalar', 1
            rows.append(f'{path}\t{key}\t{len(raw)}\t{unit}\t{n}')
        cat.stdin.close()
        if cat.wait():
            raise RuntimeError('git cat-file')
    print(REF, sum(counts.values()), 'paths')
    print('Sources:', {ext: counts[ext] for ext in sorted(SOURCES)})
    print('Data:', len(rows)-1, {ext: counts[ext] for ext in sorted(DATA)})
    return '\n'.join(rows)+'\n'


if __name__ == '__main__':
    data = inventory()
    if sys.argv[1:] == ['--write']:
        OUT.write_text(data, encoding='utf8', newline='\n')
    elif data != OUT.read_text(encoding='utf8'):
        raise SystemExit('Inventory mismatch')
    print('Inventory OK')
