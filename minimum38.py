"""Find a smallest conflict by hitting the violations of feasible assignments."""
from reserve38 import primes, valuation, zero, out
import json


def minimum(X):
    assert sum(map(len, X)) == len(set().union(*X))
    P = primes(X)
    cells = {x: [(p, valuation(x,p)) for p in P if valuation(x,p)] for G in X for x in G}
    witnesses = []
    cuts = []

    def learn(t):
        total = dict.fromkeys(P, 0)
        for x in t:
            for p, d in cells[x]:
                total[p] += d
        bad = {p for p in P if total[p]}
        assert bad
        cuts.append(bad)
        witnesses.append(t)

    def visit(group, limit, banned):
        cut = min((c for c in cuts if c.isdisjoint(group)), key=len, default=None)
        if cut is None:
            t = zero(X, sorted(group))
            if t is None:
                return sorted(group)
            learn(t)
            cut = cuts[-1]
        if len(group) == limit:
            return None
        # Branch on the first member of this cut selected in the solution.
        blocked = banned.copy()
        for p in sorted(cut - banned):
            answer = visit(group | {p}, limit, blocked)
            if answer:
                return answer
            blocked.add(p)

    learn([G[0] for G in X])
    for limit in range(1, len(P)+1):
        core = visit(set(), limit, set())
        if core:
            return dict(core=core, witnesses=witnesses)
    raise ValueError("No obstruction")


if __name__ == '__main__':
    data = json.loads((out / 'controls.json').read_text())
    report = {}
    for i, d in data.items():
        report[i] = minimum(d['X'])
        print(i, report[i]['core'], len(report[i]['witnesses']), flush=True)
    (out / 'minimum.json').write_text(json.dumps(report, separators=(',', ':')) + '\n')
