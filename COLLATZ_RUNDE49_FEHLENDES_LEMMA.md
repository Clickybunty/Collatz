# P16 · Zwei getrennte Tests für den Rest eines Wortes

**Offener hinreichender Ansatz.** Sei $k\ge7621$, $k\le A<2k$, $G=2^A-3^k>0$, $N\ge4000000$ ungerade, dreierfrei, $N\equiv3\bmod4$, $3NK<kD_0$. Entferne alle durch den 665er-Preis mit P aus P8 ausgeschlossenen Tripel. Iteriere ab N genau $j=\lfloor k/2\rfloor$ Schritte. Verlange paarweise verschiedene Quellen und Ziele im Sinne einer Liste $x_0,\ldots,x_j$ ohne Wiederholung, $x_i>N$ für $1\le i\le j$. Setze $t=k-j$, $s=A-S_j\ge t$. Der noch erforderliche Offset des Restwortes wäre
$$R=2^sN-3^t x_j.$$
Es wird keine Rückkehr gefordert. Ein Restwort mit Summe s und positiven Tiefen hat Präfixsummen $d_0=0$, $i\le d_i\le s-t+i$ für $0<i<t$. Verlange zusätzlich
$$2^{d_i}N\le (3+1/N)^i x_j,\qquad
3^{t-i}N\le2^{s-d_i}N\quad(0<i<t).$$
Die zweite Bedingung folgt für eine Rückkehr aus dem verbleibenden Wachstum ab mindestens N und dem positiven Offset. Verbinde die Präfixdecken mit $d_i<d_{i+1}$. Die zulässigen Folgen bilden eine endliche Menge V. Definiere $B(d)=\sum_{i<t}3^{t-1-i}2^{d_i}$.

**Fehlendes Teillemma für den schwierigen Bereich** $kK<\ln2$ und $\gcd(k,A)=1$. Für jedes verbleibende Tripel ist V leer, R außerhalb $[\min_V B,\max_V B]$ oder $R\bmod 3^{\lfloor t/2\rfloor}$ fehlt unter den Resten von B auf V. Für die übrigen Tripel braucht es ein getrenntes Komplementlemma mit derselben Alternative oder bereits einen Kapazitätsausschluss. Beide sind offen. Jede Hälfte gilt nur für einen Teil der Parameter. Die kombinierte Forderung ist als hinreichende Verschärfung möglicherweise zu stark.

**Beweisversuch.** Das Minimum wird bei $d_i=i$ erreicht, falls V nicht leer ist. Die größte Folge erhält man von hinten durch Abschneiden an der jeweiligen Decke und bei $d_{i+1}-1$. Sie dominiert jede andere induktiv. Der Resttest benutzt nur die letzten $\lfloor t/2\rfloor$ Exponenten, weil die früheren Terme modulo dieser Dreierpotenz verschwinden. Daher kann man Intervalle und Reste ohne exakten Zielvergleich prüfen. Insbesondere bei $R<3^t-2^t$ scheitert bereits das Minimum. Die maximalen Exponenten liefern die gewichtete Absenkung aus P7. Aus der Breite des Intervalls folgt aber kein fehlender Rest. Lokale Klassen können sich überdecken. Ein Beweis der Alternative gelang nicht.

**Kette.** Ein echter Zyklus übersteht P8, bezeugt den offenen Präfix und liefert in V sein Restwort mit $B=R$. Das verletzt jede der drei Alternativen in seinem Bereich. Zusammen mit den früheren Mindestgrenzen würden die beiden Lemmata somit den allgemeinen Ausschluss liefern. Anders als bei einem Test auf $R\notin B(V)$ werden Intervalle und Reste getrennt geprüft. Als nächstes ist die stärkere Vermutung gezielt zu falsifizieren, bevor längere Restlisten formalisiert werden.
