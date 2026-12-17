# Runde 32 · Primzahlpotenzen und Synchronisation

**MATHEMATISCH BEWIESEN.** Für $N=\prod p^{e_p}$ ist $u_p(i)=\min(e_p,v_p(x_i))=\min(e_p,v_p(P_i))$, mit $v_p(0)=\infty$. Die Schwellenäquivalenz für alle $p^j\mid N$ ist [primePower](formal/lean/CollatzFormal/Recovery.lean). Dann $g_i=\prod p^{u_p(i)}$, $D_i=\prod p^{e_p-u_p(i)}$. Bei $p\ne3$ ungerade gilt
$$u_p(i+1)\ge j\iff x_i\equiv-3^{-1}\pmod{p^j}\quad(1\le j\le e_p).$$
Exakte Stufe unterhalb der Sättigung verlangt Scheitern bei j+1. In $\mathbb Z_p$ misst die Bewertung den Abstand zu $-1/3$, weil 3 und $2^{a_i}$ Einheiten sind. Für 3 bleibt die neue Bewertung null. Die gleichzeitigen Zielklassen für alle Potenzen ergeben per chinesischem Restsatz eine einzige Klasse modulo N. Die lokale Zweierbedingung ist $3x_i+1\equiv2^{a_i}\pmod{2^{a_i+1}}$. Sie ist unabhängig kombinierbar mit dem ungeraden Modul für frei gewählte Vorgänger. Bei vorgegebener Bahn ist kein neuer Vertreter frei wählbar.

## Verbot von Nachbartreffern

**LEAN-VERIFIZIERT.** Jeder gemeinsame Teiler von $x_i,x_{i+1}$ teilt $2^{a_i}x_{i+1}-3x_i=1$. Also $\gcd(g_i,g_{i+1})=1$, $g_ig_{i+1}\mid N$. Jeder gerade vorhandene Primfaktor geht beim nächsten ungeraden Schritt verloren. Daraus folgen
$$\operatorname{kgV}(D_i,D_{i+1})=N,\qquad D_iD_{i+1}=N\gcd(D_i,D_{i+1})\ge N.$$
Voller ggT erzwingt beidseitig ggT 1, voller Nenner dagegen keinen Nachbartreffer. Auf dem Kreis bilden die positiven Stufen jedes p eine unabhängige Knotenmenge, also höchstens $\lfloor k/2\rfloor$ Stellen einschließlich des Starts. Somit $\prod g_i\mid N^{\lfloor k/2\rfloor}$ und $N^{\lceil k/2\rceil}\mid\prod D_i$. Bei geradem k und voller Belegung einer Primzahl muss sie alternieren. Bei ungeradem k sind wenigstens zwei benachbarte Stellen ohne diesen Faktor vorhanden.

**Abstandsverschärfung.** Ist dieselbe Potenz m an beiden Enden eines Stücks vorhanden, teilt sie dessen Offset. Bei zwei Schritten ist dieser $3+2^a$. Für $m=13$ gilt $2^a\equiv10$, also $a\equiv10\bmod12$ (direkte Potenzfolge). Für $m=17$ ist ein Abstand zwei unmöglich, denn die Zweierpotenzen sind $1,2,4,8,16,15,13,9$ und enthalten nicht 14. Entsprechend gibt es bei $17\mid N$ höchstens $\lfloor k/3\rfloor$ Stellen mit Faktor 17, sofern k mindestens drei ist. Für k=2 verbietet das zweischrittige Rückkehrstück schon den Start.

Für ein festes $m\mid N$ definiere s als kleinste Länge eines positiven Stücks unter den erlaubten Tiefen, dessen Offset durch m teilbar ist. Jede zyklische Lücke zwischen m-Treffern hat Länge mindestens s, einschließlich der Rückkehr zur einzigen Stelle. Daher höchstens $\lfloor k/s\rfloor$ Treffer. Bei festem maximalem Exponenten a reicht zum Ausschluss von Länge l schon $\sum_{j<l}3^{l-1-j}2^{aj}<m$. Diese Schranke nutzt ein Tiefenbudget, keine Unabhängigkeitsannahme über verschiedene Stellen.

## Exponenten und Ordnungen

Bei einem Schritt mit $3x+1$ als Einheit modulo m kann das Ziel y nur erreicht werden, wenn $(3x+1)y^{-1}$ in der Zweieruntergruppe liegt. Dann ist a eindeutig modulo $\operatorname{ord}_m2$. Bei Nicht-Einheiten erst gleiche abgeschnittene Bewertungen prüfen und die gemeinsame Potenz kürzen. Im gesättigten Fall bleibt keine Exponentenforderung aus diesem Modul. Mehrere solche Bedingungen brauchen Verträglichkeit der Exponenten modulo den paarweisen ggT der Ordnungen. Der Restklassen-CRT für x garantiert diese zweite Verträglichkeit nicht. Für die lineare Fortpflanzung eines Anfangsfehlers modulo m gilt nach t Schritten $3^t2^{-S_t}$. Für $3\nmid m$ hängen seine beiden Potenzen nur von t modulo $\operatorname{ord}_m3$ und $S_t$ modulo $\operatorname{ord}_m2$ ab. Die additive Summe benötigt zusätzlich die inneren Phasen. Der vollständige Zustand $(P_i\bmod m,S_i\bmod\operatorname{ord}_m2)$ genügt für den nächsten Offset. Dies präzisiert die [frühere Untersuchung](FORSCHUNG_WIEDERHERSTELLBARKEIT_TEILBARKEIT.md).

## Klassen der Minima

| Klasse | Konsequenz für einen Zusatzzyklus |
|---|---|
| A prim | Nur ggT 1 oder N. Jeder Primtreffer ist voll. Erforderlich $N\equiv3\bmod4$, $N\ne3$. 31 widerlegt das Wiedergewinnverbot. |
| B Primzahlpotenz | $N=p^e$ erfordert $p\equiv3\bmod4$ und ungerades e. Positive Stufen dürfen nicht benachbart sein. 125 zeigt Stufen 1 und 2 ohne 3. |
| C zwei Primfaktoren | Genau einer der beiden Primzahlpotenzblöcke ist 3 modulo 4. Benachbarte nichttriviale ggT benutzen verschiedene Primzahlen. 671 erreicht beide zugleich. |
| D quadratfrei | Stufen sind binär. Eine ungerade Anzahl von Faktoren ist 3 modulo 4. 91 gewinnt 7 und 13 getrennt zurück. |
| E mehrere mit Vielfachheiten | Die Parität der Summe der Exponenten über $p\equiv3\bmod4$ ist ungerade. 245 gewinnt beide Primarten ohne die volle Siebenerpotenz zurück. |
| F allgemein | $N\equiv7,11\bmod12$ und die obigen Nachbar-, Lücken- und CRT-Bedingungen. |

Die Restklasse modulo 4 folgt aus der ersten Tiefe 1 am Minimum. Sie schließt insbesondere alle Quadrate aus. Diese Teilklassenverbote sind gegenüber A01 und D03 **REDUNDANT**. Kein vollständiger Ausschluss von A bis F. Ein zusätzlicher Test gegenüber einer konkret abgegrenzten Matrixrelaxation steht in [P8](COLLATZ_RUNDE32_P8_MATRIXVERKETTUNG.md).
