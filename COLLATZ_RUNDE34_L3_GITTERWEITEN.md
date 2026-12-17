# L3 · Mindestkosten und ein kürzerer Beweis für B

Auf $[u,v)$ definiere $D=2^{S_v-S_u}$, $A=3^{v-u}$, $w_j=3^{v-1-j}2^{S_j-S_u}$, $p=\sum w_j$ und $W_C=\sum_{j\in C}w_j$ auf diesem Abschnitt. Fortgesetztes Einsetzen ergibt $Dz=Ax+p+\sum W_Ce_C$. Die notwendige obere Schranke für die Fehlersumme ist $B=DU-AL-p$ bei $x\ge L,z\le U$.

**Satz.** Für nichtnegative Gitterfehler $e_C=d_Cm_C$, ganze $d_C\ge1,m_C\ge0$, und jede nichtleere Gruppe J mit unabhängig belegter positiver Komponente j gilt
$$B\ge\sum_C W_Cd_Cm_C\ge W_jd_j\ge\min_{C\in J}W_Cd_C.$$
Die mittlere Ungleichung folgt durch Weglassen nichtnegativer Summanden und $m_j\ge1$. Dies ist der Kern von [gridCost](formal/lean/CollatzFormal/Signs.lean). Ist $DU<AL+p$, scheitert jeder positive Weg. Sonst erzwingt $B<W_Cd_C$ die Nullsetzung dieser Komponente. Bei $D=2,A=3,L=3,U=7,p=W=1,d=12$ gilt B=4 und (3,5) ist exakt möglich. Man hat einen Fehler festgelegt, ohne einen Weg auszuschließen.

**Moduli.** Bei korrekter Ausgangsbewertung und ungeradem Nachfolger ist der Fehler durch $2D_j$ teilbar. Der Eingangsrest am Nachfolger gibt zusätzlich den Faktor 3. Gemeinsame Komponenten verwenden das kgV aller gesicherten Weiten. Zwei weitere Teiler 12 und 18 ergeben 36, nicht 216. Bei gerichteten Resten nutze die verschobene Klasse und prüfe vor dem Schnitt die Verträglichkeit modulo ggT. Eine Summe liegt in der entsprechenden Offsetklasse modulo $\gcd_C(W_Cd_C)$. Die Umkehrung kann wegen Nichtnegativität und Boxen scheitern.

**Mehrere Gruppen.** Die positiven Komponenten treffen jede geforderte Gruppe. Gewichte $\alpha_J\ge0$ mit $\sum_{J\ni C}\alpha_J\le W_Cd_C$ liefern durch Summieren über die getroffenen Gruppen $B\ge\sum_J\alpha_J$. Das erklärt die Addition für disjunkte Gruppen und die Gefahr doppelter Zählung bei Überlappung. Mehrere Abschnitte lassen sich mit nichtnegativen Zeilengewichten zu einem neuen Budget zusammenfassen. Kein Nichtnullbeweis darf den gesuchten Ausschluss voraussetzen.

## Rückkopplung an Fall B

Die zehn unverengten Teilintervalle je Fenster erzwingen durch den einfachen Einzelkostentest keine Nullsetzung. [Prüfung](pruefe_runde34.py) summiert die Gewichte gleicher Tiefe je Teilintervall. Mit L2 ändert sich das Ergebnis. Schreibe die fünf Zustände als x,y,z,u,v.

* Vorwärts gilt $y\ge42689,\ z\ge32017$. Rückwärts liefert $v\le36041$ erst $u\le24019$, dann $z\le32017$ nach Rundung auf die Stellenklassen.
* Somit $z=32017$. Für den ersten Viererschritt bleibt $4z-3y-1\le0$. Der zweite hat $4u-3z-1=-72+48d$ für $u=23995+12d$. Der kleinste nichtnegative Wert ist 24.
* Ein gemeinsamer Fehler müsste zugleich höchstens null und mindestens 24 sein. Die äußere Gleichheit ist überflüssig. Dies nutzt keine exakte Fortsetzung und keine Rückkehrgleichung.

Hier erhöht die fixierte Mitte die Restweite von 24 auf 48 mit Offset 24. Das ist die quantitative Verschärfung der homogenen L1-Rechnung an einem gemischten Fenster. Sie benutzt die Vorzeichen der Außenkanten als zusätzliche Schranken. Der Widerspruch folgt bereits vor der Frage, ob alle Modellfehler null sein könnten.
