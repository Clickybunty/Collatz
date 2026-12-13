"""Runde 04. Ganze Zahlen, keine Logarithmen. Aufruf: python pruefe_operations_rhythmus.py"""

from math import gcd


def maximum_minimum(a, k):
    """Ganzzahliger Anteil von X(a/k), a/k > log_2(3)."""
    b = 0
    for j in range(k):
        b = 3*b + (1 << (j*a // k))
    return b // ((1 << a) - 3**k)


def fits(n, a, k, rhythm):
    if (1 << a) <= 3**k:
        return False
    if rhythm:
        return maximum_minimum(a, k) >= n
    return (n**k << a) <= (3*n+1)**k


def certificate(n, a, k, rhythm):
    """Farey-Nachbarn der Lösung. Sie schließen alle kleineren Nenner aus."""
    assert k > 1 and gcd(a, k) == 1
    q = pow(a, -1, k)
    p = (a*q - 1) // k
    r, s = a-p, k-q
    assert min(q, s) > 0 and r*q - p*s == 1
    assert (1 << p) < 3**q and (1 << r) > 3**s
    assert not fits(n, r, s, rhythm) and fits(n, a, k, rhythm)
    return f"{p}/{q}", f"{r}/{s}"


def minima(n):
    """Direkter Durchlauf über k. Der erste Treffer jeder Art genügt."""
    power = 1
    balance = None
    for k in range(1, 6*n + 1):
        power *= 3
        a = power.bit_length()
        two = 1 << a
        # Notwendig durch 1 - (1 - 1/(3n+1))**k <= k/(3n+1).
        if (3*n+1)*(two-power) > k*two:
            continue
        if not fits(n, a, k, False):
            continue
        if balance is None:
            balance = a, k
        if fits(n, a, k, True):
            return balance, (a, k)
    raise ArithmeticError("Die bewiesene Schranke 6n wurde überschritten.")


def descent(n, limit=200):
    """Bis zum ersten kleineren ungeraden Wert. Die Spitze zählt auch gerade Werte."""
    x = peak = n
    total = 0
    for j in range(1, limit+1):
        y = 3*x+1
        peak = max(peak, y)
        a = (y & -y).bit_length()-1
        x = y >> a
        total += a
        if x < n:
            return j, total, x, peak
    raise ArithmeticError(f"Innerhalb von {limit} U-Schritten kein Abstieg für {n}.")


def main():
    if not __debug__:
        raise RuntimeError("Für die Zertifikate ohne -O starten.")
    print("d n | Bilanz A k A+k links rechts floor(X) | Rhythmus ebenso")
    for d in range(1, 9):
        n = max(3, 10**(d-1)+1)
        row = [d, n]
        for rhythm, (a, k) in enumerate(minima(n)):
            left, right = certificate(n, a, k, rhythm)
            cap = maximum_minimum(a, k)
            row.extend(["|", a, k, a+k, left, right, cap])
            # Auch an der geraden Dezimalgrenze kein früherer Bruch.
            if d > 1:
                certificate(n-1, a, k, rhythm)
            if rhythm:
                assert n <= cap < 10**d
        print(*row)

    for n in (7, 31, 50_001):
        pairs = minima(n)
        for rhythm, (a, k) in enumerate(pairs):
            certificate(n, a, k, rhythm)
        print("Schwelle", n, "Paare (A,k)", pairs)

    print("N | U-Schritte | Halbierungen | erster kleinerer U-Wert | C-Spitze")
    for n in (7, 31, 703, 1407, 2111):
        print(n, *descent(n))
    print("Weitere Einzelstarts")
    for n in (6171, 2047, 4095, 8191, 3071, 6143):
        print(n, *descent(n))
    # Vollständige kleine Gegenfallsuche im angegebenen Ausschnitt.
    print("Vierstellig, N = -1 mod 64, bis zum zweiten Treffer")
    hits = 0
    for n in range(1023, 2112, 64):
        if descent(n)[0] >= 41:
            print(n)
            hits += 1
            if hits == 2:
                break


if __name__ == "__main__":
    main()
