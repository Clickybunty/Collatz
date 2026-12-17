# V1 · Wann die alten Intervalle einen Nullweg enthalten

**Bewiesen, mit einer Verschärfung.** Es geht um die Leistungsgrenze des lokalen Ausschlusses. Ein erzwungener Nullweg ist kein Zyklus. Die Grenze entscheidet, welche Fenster dieses Verfahren überhaupt trennen kann.

## Exakte Reduktion auf eine Klasse

Es seien N ungerade und positiv, $a_j\ge1,\ S_j=\sum_{\ell<j}a_\ell,\ T_j=3^j/2^{S_j},\ B=1+1/(3N)$. Betrachte r Schritte ab i mit $0<i\le b=i+r$ und echtem Innenende. Bekannte Tiefen sind auch $a_{i-1}$ und $a_b$. Das alte Profil fordert an jedem j von i bis b
$$\max(N+2,NT_j)\le x_j\le NT_jB^j,\quad
x_j\equiv(-1)^{a_{j-1}}\pmod3,\quad
3x_j+1\equiv2^{a_j}\pmod{2^{a_j+1}}.$$
Alle Zustände ganzzahlig. Verbundene Fehler müssen gleich sein. Weder weitere Reste noch globale Injektivität werden zunächst verlangt.

Für den Nullweg setze $R_j=\sum_{\ell=i}^{j-1}1/(3T_\ell)$ und $\theta=x_i/T_i-N$. Einsetzen ergibt $x_j=T_j(N+\theta+R_j)$. Folglich schneidet jede Höhe das Intervall
$$\max(0,(N+2)/T_j-N)-R_j\le\theta\le N(B^j-1)-R_j.$$
Nenne den Schnitt $[L,U]$. Bei leerem Schnitt ist der Test beendet. Für die Zweierklasse beginne nach b mit einem beliebigen ungeraden Nachfolger modulo 2. Die Urbilder einer Klasse y modulo $2^t$ unter Tiefe a sind genau die Lösungen $3x+1\equiv2^ay\bmod 2^{a+t}$. Die Invertierbarkeit von 3 liefert eine Klasse und garantiert die Hinrichtung mit exakter Bewertung. Die Anfangsklasse modulo 3 ist frei kombinierbar und alle späteren Dreierklassen folgen aus der Rekursion. So ergibt sich $x_i=z\bmod m$ mit
$$m=3\cdot2^{S_b-S_i+a_b+1},\qquad m/T_i=18\cdot3^r/T_{b+1}.$$
Die Klasse liefert genau dann einen Weg, wenn
$$z+m\left\lceil(T_i(N+L)-z)/m\right\rceil\le T_i(N+U).$$
Das ist der direkte exakte Vergleich. Die Fehlerlisten werden separat gebildet.

## Ausreichende Breite

Gelte $T_j\ge1$ bis b. Dann $R_j\le(j-i)/3$ und Bernoulli liefert $N(B^j-1)\ge j/3$. Somit ist $[2,i/3]$ bei $i\ge6$ enthalten. Eine volle Gitterweite genügt. Daraus folgen die Schwellen $6+54\cdot3^r/T_{b+1}$ und unter $T_{b+1}\ge1$ die geforderte einheitliche Schwelle $6+54\cdot3^r$. Für r=4 sind das 4380.

**Schärfer.** Jedes Gitterelement mit $0<\theta\le i/3$ liefert $x_j>N$. Da N und alle Zustände ungerade sind, folgt schon $x_j\ge N+2$. In einem links offenen, rechts geschlossenen Intervall genügt ebenfalls eine volle Schrittweite. Bei einem Treffer genau links addiere eine Weite. Es genügt also
$$i\ge54\cdot3^r/T_{b+1}.$$
Bei $T_{b+1}\ge1$ ergeben sich 4374 für vier Schritte und 28697814 für zwölf. Die konkrete Restphase kann viel früher genügen. Das sind keine notwendigen Grenzindizes. Für $T_j<1$ gilt weiterhin das exakte Intervall, aber die verwendete Abschätzung ist dann nicht gesichert.

**Injektivität.** Jedes Paar verschiedener Stellen kann höchstens einen Parameter ausschließen, weil die Steigungen $T_j$ wegen der Teilerfremdheit von 2 und 3 verschieden sind. Bei f verbotenen festen Fremdwerten kommen höchstens $f(r+1)$ Ausschlüsse dazu. Multipliziere die schärfere Schwelle mit $1+\binom{r+1}2+f(r+1)$, dann verbleibt ein injektiver Nullweg ohne diese Werte. Das berücksichtigt keine weiteren frei variablen, gemeinsam gebundenen Außenstellen. Zusätzliche gerichtete Klassen vergrößern die Weite oder leeren das Gitter. Für einen schon bekannten Folgezustand statt seiner Ausgangsklasse entfällt die freie Translation.

Die [Lean-Sätze](formal/lean/CollatzFormal/Capacity.lean) gridPoint, late und sharpLate prüfen den rationalen Gitter- und Breitenkern mit expliziten Annahmen. CRT, Bernoulli und die Zählung der Kollisionen sind hier mathematisch hergeleitet. Die [alten Zahlenkontrollen](COLLATZ_RUNDE35_STRATEGIEVORSCHLAG.md) zeigen, weshalb eine konkrete kurze Box selbst bei erfüllter homogener Mindestlage keinen Nullweg haben muss.
