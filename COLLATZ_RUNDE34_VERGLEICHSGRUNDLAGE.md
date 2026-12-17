# Runde 34 · Vorab festgelegtes Protokoll

Basis 712ffe1. Die beiden lokalen Beratungsdateien bleiben unverändert außerhalb des Commits. Für ein zyklisches primitives Wort positiver Tiefen a der Länge k sei $S_i=\sum_{j<i}a_j$, $D_i=2^{a_i}$, $T_i=3^i/2^{S_i}$, Start $x_0=N$ am vermuteten Minimum. Alle Indizes beginnen bei null.

1. Tatsächlich addiert wird 1 vor der Division, also $1/D_i$ danach.
2. Akkumulierter Zusatz $x_i-NT_i=P_i/2^{S_i}$ bei exakten Schritten mit $P_0=0,P_{i+1}=3P_i+2^{S_i}$.
3. Relativer Zusatz $(x_i-NT_i)/(NT_i)$.
4. Modellfehler $e_i=D_ix_{i+1}-3x_i-1$, exakt stets null.
5. Affiner Rückkehrfehler $P_k-(2^{S_k}-3^k)N$, null ist G02, Existenz eines ganzzahligen positiven Fixpunkts G03 bei positiver Bilanz. Nur separater Vergleich.
6. Abweichung von 100 Prozent $x_i/N-1$, auch bei wachsendem relativem Zusatz mit wechselndem Vorzeichen möglich.
7. Transportdefekt $e_i-e_j$ innerhalb einer Komponente, null erlaubt gemeinsame Fehler ungleich null.

## Suchplan vor dem ersten Lauf

Ebene A benutzt ausschließlich Profil B. An Stellen j des Fensters einschließlich beider Enden gilt
$X_j=[\max(N+2,\lceil NT_j\rceil),\lfloor NT_j(1+1/(3N))^j\rfloor]$
geschnitten mit $x\equiv(-1)^{a_{j-1}}\pmod3$ und $3x+1\equiv2^{a_j}\pmod{2D_j}$. Verbinde gleiche Tiefen in Abstand 1 bis 3 innerhalb der vier Schritte. Erste Stufe zwei gemischte Zweierhälften mit denselben zwei Tiefen aus 1 bis 3, beliebige Reihenfolge. Äußere Kontexttiefen 1 bis 4. Ziehe höchstens 200000 lokale Konfigurationen, Seed 3401, aus ungeraden 901 bis 50001 mit zwölf korrekten, oberhalb des Starts verlaufenden Schritten und ohne Siebenerlauf, Startindex 40 bis 240, Präfixsumme $\lfloor i\log_2 3\rfloor-b$ mit b von 0 bis 2. Maximal 35 Zustände je Stelle. Abbruch nach erfolgreichen Beispielen beider Typen mit vollständiger Fortsetzung. Zuerst getrennte Nullwege und L2, anschließend alle Anfangstripel, die zwei restlichen Zustände sind bestimmt. Vergleich ab jedem linken Start exakt fortsetzen bis zur ersten Verletzung. Kosten als Anzahlen, keine Laufzeitbehauptung.

Ebene B konstruiert unabhängig vom inneren Beweis vollständige Wörter mit k=306, Summe 485. Bis 20000 zufällige Ergänzungen je ausgewähltem Treffer, höchstens 100 Treffer je Typ. Positive Bilanz $1<2^{485}/3^{306}\le(1+1/(3N))^{306}$. Direkte Endaktion modulo 5 und 7 fixiert N. Primitivität, maximale zyklische Einsenlauflänge sechs, zwölf Startschritte exakt. D03 an jedem maximalen Anstieg der Länge r verlangt einen ungeraden Start mit $v_2(x+1)=r+1$ und Ende $(3/2)^r(x+1)-1$, beide in der globalen Höhe $[N,M]$, am Anfang Start N. M ist das Maximum der oberen B-Grenzen aller Stellen. M02 vollständig zyklisch für jeden wiederholten Kontext mit m vergangenen und f künftigen Tiefen, G Summe der künftigen Tiefen, c Treffer. Verlange $2^{G+1}3^m(3\lfloor(c-1)/2\rfloor+((c-1)\bmod2))\le M-N$, einschließlich leerem Kontext und aller Zwischenpositionen. Diese globale Breite kann schwach sein. Keine Gleichsetzung mit positionsweisen Hüllen, rationaler Fixpunktbreite oder allen Altverfahren. Außerhalb des Anfangs und des inneren Fensters bleiben Schritte unausgerechnet. Die zwei kleinen Endreste sind nur Filter.

## Regression

Vor dem Suchlauf liefen python pruefe_runde31.py (Potentiale und Determinantenteiler), python pruefe_runde32.py (49999 Starts) und python pruefe_runde33.py --reference (200er-Wort, Schnitte 40, 77 und 134, Matrizen, Blockkontrollen und getrennte Schließung). K1 benutzt gemeinsame Nullfehler in unabhängigen Kopien, y=1 und y=3 widersprechen bei Identifikation. K2 liefert bei 40 disjunkte Fünferreste, bei 134 erst mit beiden gerichteten Siebenerklassen. K3 trennt gemeinsame Fehlersummen der Wege 25–30 und 40–47 modulo 5. K4 nutzt die Identität von vier L-Blöcken modulo 5 und die Translation um 2 je H. Siehe [alte Zertifikate](research/round33/witnesses.json).
