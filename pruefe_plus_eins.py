"""Exakte Kontrollen zu PRUEFBERICHT_PLUS_EINS.md, nur Python-Standardbibliothek."""

import csv
import re
from collections import Counter
from decimal import Decimal, localcontext
from fractions import Fraction as F
from math import gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parent
LIMIT = 10_000


def decimal(x, digits=18):
    with localcontext() as ctx:
        ctx.prec = digits
        return Decimal(x.numerator) / x.denominator


def orbit(n):
    """Liefert (Zeit, Anzahl ungerader Schritte, Wert) bis einschließlich 1."""
    m = 0
    for t in range(LIMIT + 1):
        yield t, m, n
        if n == 1:
            return
        if t == LIMIT:
            raise RuntimeError(f"Nach {LIMIT} Schritten noch bei {n}")
        m += n % 2
        n = 3*n + 1 if n % 2 else n // 2


def nearest(n):
    assert n >= 3  # Nach 1 bringen 4 und 2 keine Verbesserung.
    best = n + 1
    for t, m, x in orbit(n):
        d = abs(x - 2*n)
        if d < best:
            best, hit = d, (x, t, m, t-m)
    return best, *hit, t


def check_readme():
    doc = (ROOT / "README.md").read_text(encoding="utf-8")
    n, twice, y, shown = re.search(
        r"(?m)^n\s*=\s*(\d+)\s*2n\s*=\s*(\d+)\s*closest_value\s*=\s*(\d+)"
        r"\s*growth\s*=\s*([\d.]+)", doc
    ).groups()
    n = int(n)
    d = 2*n - int(y)
    assert int(twice) == 2*n and gcd(d, n) == 19 and n//19 > 500_000
    print("README:", len(str(n)), "Stellen, d =", d)
    for offset, delta in [(-2, -1), (0, 0), (2, -2)]:
        start = n + offset
        gap, x, t, m, h, stop = nearest(start)
        assert (gap, x, t, m, h, stop) == (d+delta, 2*start-gap, 790, 306, 484, 3604)
        assert decimal(F(gap, start), 100) == Decimal(shown)
        print("Offset", offset, "d/n =", F(gap, start))
    for t, m, x in orbit(n):
        if t in (136, 790, 791):
            print(t, m, t-m, "x/n =", decimal(F(x, n)), "x mod 4 =", x % 4)
    for start in [5, 7, 49_996_681, 49_996_683]:
        print(start, "(d, x, t, m, h, Stopp) =", nearest(start))


def check_csv():
    kept, removed, counts = [], [], Counter()
    total = below = longest = 0
    with (ROOT / "filtered_collatz_results.csv").open(newline="") as file:
        reader = csv.reader(file)
        assert next(reader) == ["n", "2n", "closest_value", "d(n)"]
        previous = 50_000_001
        for row in reader:
            n, twice, expected, distance = map(int, row)
            d, x, t, m, h, stop = nearest(n)
            assert n % 2 and n < previous and (2*n, x, d) == (twice, expected, distance), row
            previous = n
            counts[m, h] += 1
            total += stop
            longest = max(longest, stop)
            below += x < twice
            (removed if 50_000*d < 209*n else kept).append((F(d, n), n, d))
    print("CSV: Schritte, Maximum, unter 2n, (m,h):", total, longest, below, counts)
    print("Maximum der Bahn aus CSV-Zeile 790:", max(x for _, _, x in orbit(48_670_143)))
    print("Unter 0.00418:", [n for _, n, _ in removed], "Minimum:", min(removed))
    kept.sort()
    size = len(kept)
    print("Rest:", size, "Minimum:", kept[0])
    for i in range(4):
        j, r = divmod(i*(size-1), 4)
        print("Q", i, decimal(((4-r)*kept[j][0] + r*kept[j+1][0])/4))
    # Jedes Summenglied nach unten runden, Fehler im Mittel kleiner als 10^-24.
    scale = 10**24
    lower = F(sum(scale*d//n for _, n, d in kept), scale*size)
    assert decimal(lower) == decimal(lower + F(1, scale))
    print("Mittel gerundet:", decimal(lower))
    sx, sy = sum(n for _, n, d in kept), sum(d for _, n, d in kept)
    xx = size*sum(n*n for _, n, d in kept) - sx*sx
    yy = size*sum(d*d for _, n, d in kept) - sy*sy
    xy = size*sum(n*d for _, n, d in kept) - sx*sy
    slope = F(xy, xx)
    intercept = (sy - slope*sx)/size
    errors = [abs(d - slope*n - intercept) for _, n, d in kept]
    print("OLS Steigung, Abschnitt, R^2, MAE:", *map(decimal, (
        slope, intercept, F(xy*xy, xx*yy), sum(errors)/size)))
    print("Fehler <= d/100:", sum(100*e <= d for e, (_, n, d) in zip(errors, kept)))


def check_word(start, word):
    """Direkte Halbierungen, auch für Brüche mit ungeradem Nenner."""
    x = F(start)
    s = b = 0
    product = F(1)
    for j, a in enumerate(word):
        assert x > 0 and x.numerator % 2 and x.denominator % 2
        product *= 3 + 1/x
        b += 3**(len(word)-1-j) * 2**s
        s += a
        x = 3*x + 1
        for _ in range(a):
            assert x.numerator % 2 == 0
            x /= 2
        assert x.numerator % 2
        assert 2**s*x == product*start
    assert 2**s*x == 3**len(word)*start + b
    return x


def check_examples():
    assert check_word(1, [2, 2]) == 1
    assert check_word(25, [2]) == 19
    assert check_word(5, [4]) == 1
    assert check_word(7, [1, 1]) == 17
    for k, a in [(3, 5), (147, 233), (306, 485)]:
        h = a-k
        word = [1]*(k-1) + [h+1]
        z = F(3**k - 2**k, 2**a - 3**k)
        assert z.denominator > 1 and check_word(z, word) == z
        modulus = 2**(h+1)
        q = (1 + 2**h)*pow(3**k, -1, modulus) % modulus
        while (n := 2**k*q - 1) % 3 or n <= z:
            q += modulus
        y = check_word(n, word)
        assert y == (3**k*q - 1)//2**h and y < n
        print(k, a, "rational:", decimal(z), "ganzzahlig: n =", n, "1-y/n =", decimal(1-y/n))


def check_short_cycles():
    minimum = 50_001
    longest = max(t for n in range(3, minimum, 2) for t, _, _ in orbit(n))
    print("Ungerade Starts 3 bis 49999, max. C-Schritte:", longest)
    for k in range(1, 307):
        a = (3**k).bit_length()  # kleinste Zweierpotenz strikt über 3^k
        if (3*minimum + 1)**k >= 2**a * minimum**k:
            print("Erstes durch die Produktgrenze nicht ausgeschlossenes Paar:", k, a)
            assert (k, a) == (306, 485)
            return
    raise AssertionError("Kein Grenzfall gefunden")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Bitte ohne -O starten, damit alle Prüfungen aktiv sind.")
    check_examples()
    check_short_cycles()
    check_readme()
    check_csv()
