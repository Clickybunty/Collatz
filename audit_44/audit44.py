"""Verify round 44 evidence and render the index of mathematical claims."""
import csv
import json
import subprocess
from collections import Counter
from graphlib import TopologicalSorter
from pathlib import Path

from clean44 import base, out


def load(name):
    return json.loads((out / (name + '.json')).read_text(encoding='utf8'))


def verify():
    if not __debug__:
        raise RuntimeError('Assertions required')
    build, graph, catalog = map(load, ('build', 'graph', 'catalog'))
    assert build['base'] == base
    files = set(subprocess.check_output(
        ['git', 'ls-tree', '-r', '--name-only', base]).decode().splitlines())
    assert files == set(load('corpus'))
    modules = {'formal/lean/' + f for f in build['modules']}
    assert modules == {m['file'] for m in graph['modules'].values()}
    assert modules <= files
    th = {n for n, r in catalog.items() if r['kind'] in ('theorem', 'lemma')}
    logs = []
    for n in th:
        ax = catalog[n]['axioms']
        assert set(ax[2:-1].split(', ')) <= {'', 'propext', 'Classical.choice', 'Quot.sound'}
        logs.append(f"'{n}'" + (' does not depend on any axioms' if ax == '#[]'
                                else ' depends on axioms: ' + ax[1:]))
    assert Counter(logs) == Counter((out / 'axioms.txt').read_text(encoding='utf8').splitlines())
    reduced = graph['reduction']
    assert th == set(reduced) == set(graph['theoremClosure'])
    closure = {}
    for n in TopologicalSorter(reduced).static_order():
        closure[n] = set(reduced[n]).union(*(closure[t] for t in reduced[n]))
        assert sorted(closure[n]) == graph['theoremClosure'][n]
        assert all(not closure[t].intersection(reduced[n]) for t in reduced[n])
    prev = json.loads(subprocess.check_output(
        ['git', 'show', base + ':research/round43/dependencies.json']))['dependencies']
    assert closure == {n: set(ds) for n, ds in prev.items()}
    runs = load('replay')['results']
    assert set(runs) == {f for f in files if f.endswith('.py')}
    for name, run in runs.items():
        if name == 'quellen_runde32.py':
            assert run['status'] == 'static: external downloads'
            continue
        assert run['status'] == 'exit 0' and not run['new'], name
        if name == 'pilot37.py':
            assert run['equalExceptTimeMemory']
            assert run['different'] == ['research/round37/pilot.json']
        else:
            assert not run['different'], name
    print(len(modules), 'modules,', len(th), 'theorems,', len(runs), 'scripts')
    return catalog, graph, th


links = {
    'T01': 'exactStep oddU uniqueStep', 'T02': 'openPath', 'T03': 'maskIff',
    'T11': 'R43.cycleFree', 'T18': 'R42.lengthFree', 'T19': 'R42.finitePath',
    'T20': 'R42.uniquePower', 'T21': 'R39.logBarrier', 'T22': 'R41.firstLength',
    'T23': 'R41.dichotomy', 'T24': 'R42.windows',
    'T25': 'R34.projectB R34.witnessesB R34.twoBranches R34.noWeightB',
    'T27': 'R38.lower', 'T30': 'R38.jointExcludes', 'T31': 'R43.escape',
    'T32': 'R43.fromJoin', 'T33': 'R42.level', 'T34': 'R43.classC',
    'T35': 'R42.freeCap', 'T36': 'R42.unbounded', 'T38': 'R41.noMono',
    'T42': 'R43.countClasses', 'F01': 'R43.ruleA', 'F02': 'R43.ruleB',
    'F03': 'R42.smaller1', 'F04': 'R42.smaller2', 'F05': 'R43.ruleE',
    'X05': 'R34.noWeightB R34.witnessesB R34.twoBranches', 'X09': 'R40.record',
    'X12': 'R42.unbounded', 'E01': 'R42.cover', 'E02': 'R42.joinIff',
    'E03': 'R43.intersection', 'E04': 'R42.inverseSplit R42.cover',
    'E05': 'R39.classicalIff', 'E06': 'R39.target', 'E07': 'R41.targets',
    'E08': 'R41.targets', 'E09': 'R41.supportTarget', 'E10': 'R42.jumps',
}


def render(catalog, graph, th):
    with (Path('audit_44/cores.tsv')).open(encoding='utf8') as stream:
        rows = list(csv.DictReader(stream, delimiter='\t'))
    assert len(rows) == len({r['id'] for r in rows})
    assert set(links) == {r['id'] for r in rows if r['basis'] == 'Lean'}
    lines = ['# Runde 44 · Aussagen und Fundstellen', '',
             'Stand Ende Runde 43. E12 wurde [in Runde 44 zusätzlich formalisiert](audit_44/Escape44.lean). '
             'Die Rollen necessary und sufficient beziehen sich auf das jeweilige Teilziel. '
             'F01–08 schließen einen Start als kleinstes Gegenbeispiel aus.', '',
             'Bei Widerlegungen nennt die Tabelle die widerlegte Behauptung. '
             'Bei Äquivalenzen steht das zugehörige offene Ziel in der Quellenspalte. '
             'Für Voraussetzungen und Quantoren gilt der verlinkte Lean-Satz.', '',
             '| ID | Rolle | Aussage | Grundlage | Quelle |',
             '|---|---|---|---|---|']
    for r in rows:
        refs = []
        for key in links.get(r['id'], '').split():
            name = 'Collatz.' + key
            assert name in th
            item = catalog[name]
            path = graph['modules'][item['module']]['file']
            refs.append(f"[{key}]({path}#L{item['line']})")
        paper = {
            'T04':'COLLATZ_RUNDE42_ASYMMETRIE.md','T05':'COLLATZ_RUNDE41_STAUBKORN.md',
            'T06':'COLLATZ_RUNDE42_ASYMMETRIE.md','T07':'COLLATZ_RUNDE42_KOMPENSATION.md',
            'T08':'PRUEFBERICHT_PLUS_EINS.md','T09':'PRUEFBERICHT_PLUS_EINS.md',
            'T10':'PRUEFBERICHT_PLUS_EINS.md','T12':'COLLATZ_RUNDE41_FEHLENDES_LEMMA.md',
            'T13':'formal/lean/CollatzFormal/FourMark.lean','T14':'formal/lean/CollatzFormal/FourMark.lean',
            'T15':'COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md','T16':'COLLATZ_RUNDE41_KOMPENSATION.md',
            'T17':'COLLATZ_RUNDE42_KOMPENSATION.md','T26':'COLLATZ_RUNDE35_V5_TEILBILANZEN.md',
            'T28':'research/round39/local38.txt','T29':'COLLATZ_RUNDE39_NUMERISCHE_PRUEFUNG.md',
            'T37':'COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md','T39':'COLLATZ_RUNDE42_EINMUENDUNGSLEMMA.md',
            'T40':'COLLATZ_RUNDE43_RESTKLASSEN.md','T41':'COLLATZ_RUNDE42_KOMPENSATION.md',
            'F06':'COLLATZ_RUNDE42_BIDIREKTIONAL.md','F07':'COLLATZ_RUNDE43_EINMUENDUNG.md',
            'F08':'COLLATZ_RUNDE42_BIDIREKTIONAL.md','E11':'COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md',
            'E12':'COLLATZ_RUNDE43_KANDIDATENMENGEN.md',
        }
        source = ', '.join(refs)
        if not refs:
            target = paper.get(r['id'], 'COLLATZ_RUNDE44_WIDERLEGUNGSPRUEFUNG.md'
                               if r['role']=='refuted' else 'COLLATZ_RUNDE44_FORSCHUNGSLUECKEN.md')
            source = f"[{r['source']}]({target})"
        if refs and r['role'] == 'equiv':
            source = r['source'].split()[0] + ' · ' + source
        lines.append(f"| {r['id']} | {r['role']} | {r['proposition']} | {r['basis']} | {source} |")
    Path('COLLATZ_RUNDE44_SATZINDEX.md').write_text('\n'.join(lines) + '\n', encoding='utf8')
    print(Counter(r['basis'] for r in rows))


if __name__ == '__main__':
    render(*verify())
