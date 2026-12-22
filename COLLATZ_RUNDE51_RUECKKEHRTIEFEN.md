# Anschluss ohne doppelte Naht

Für t≥2 und a,b≥1 mit q=t−2 und d=s−a−b≥q gilt
$$3y=2^bN-1,\quad 9z=2^{a+b}N-2^a-3,\quad R=9R_M+2^d(2^a+3),\quad R_M=2^dz-3^qx_j.$$
Einsetzen liefert die Formeln, die beiden algebraischen Kerne stehen in Balance51.pair und split. Der Zähler für z muss durch 9, aber nicht durch 27 teilbar sein. Modulo drei folgt zunächst die Ganzzahligkeit von y, dann folgt aus der zweiten Division dessen Dreierfreiheit. Positive Tiefen erzwingen ungerade Quotienten und damit exakte Bewertungen. Die Potenzen modulo 27 wiederholen sich nach 18. b ist gerade für N≡1 mod 3 und sonst bei dreierfreiem N ungerade.

Für eigene innere Positionen gelten (2^b−3)N>1 und (2^(a+b)−9)N>2^a+3. Also b≥2. Obere Grenzen B_y,B_z verlangen 2^bN≤3B_y+1 und 2^a y≤3B_z+1. Belegte Indizes werden identifiziert, übrige Kollisionen verworfen. Bei t=2 muss d=0 und z=xⱼ sein, bei t=1 direkt 2^sN=3xⱼ+1 und s≥1, bei t=0 s=0 und xⱼ=N. Bei k=2 ist z=N zulässig als Naht. k=1 verlangt (2^a−3)N=1, also N=1.

Rekursiv kann man bis zur nächsten Kollision, leeren Liste oder engen Hülle zurückgehen. Für das Mittelstück lautet die Suffixprüfung 3^(q−i)N<2^(d−mᵢ)z bei i<q. Ein Ersatz von z durch N verwirft eventuell echte Wege. Die Zweige in den Daten haben stets mehr freie Stellen als die geprüfte Rückwärtslänge. Die Tiefen dürfen nicht unabhängig von N und dem Höhenbudget pauschal gestrichen werden.
