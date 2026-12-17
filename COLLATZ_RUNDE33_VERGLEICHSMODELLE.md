# Runde 33 · Festlegung vor der Suche

Referenz ist c12abdeaefbd197cbcb7fad0342f8da7de0a9f4c. Ein Vergleich fixiert das Wort a mit positiven Tiefen, den Schnitt 0 am angenommenen Minimum N, die Ankerliste, alle getesteten Indizes und dieselben äußeren Domänen. Überall $S_i=\sum_{j<i}a_j,\ T_i=3^i/2^{S_i},\ \rho=2^{S_k}/3^k>1$. Die innere Suche liest weder den rationalen Fixpunkt noch dessen Breite oder den Rest von G03. Die vorbekannten Wörter dienen als Prüfmaterial, nicht als zufällige Stichprobe.

* M0 ist das Vergleichsprotokoll der alten Verfahren. Separat ausweisen: min900, D03, Anstieg, Endklasse, D06, K03, M02, segmentWidth, cycleThree, cycleBlocks, Laufbreite, frühere Potential- und Teilerprüfungen, exaktes Anfangsverfahren 03. Ein bekannter Fehlschlag genügt zum Verwerfen eines Anspruchs auf Stufe 3. Ungeprüfte Filter bleiben ungeprüft. Ein unbeschränkt bis k ausgeführtes 03 entscheidet bereits jeden festen Start.
* M1 dupliziert Schnittzustände und lokale Fehler. Je Weg sowohl einen exakten Zeugen (Fehler null) als auch die Projektion mit Fehlern prüfen. Alle Kopien haben dieselben Domänen.
* M2 identifiziert Schnittzustände. M2s behält getrennte Fehler, M2e identifiziert zusätzlich die über Gleichheitstransport verbundenen Fehler. M2₀ setzt beide null und ist die stärkere lokale Referenz. Für K3 analog mit mehreren Wegen. Gemeinsame Parameter sind immer identisch.
* M3 ergänzt ausdrücklich bezeichnete Gitter und Intervalle. Bei einer Trennung unter diesen Einschränkungen werden sie auch M1 und M2s gegeben. Der Buchstabe eines Profils bezeichnet dieselben Zusatzdaten auf allen Stufen. Zustände sind positive ungerade ganze Zahlen, außer bei ausdrücklich bezeichneten Relaxationen. Getrennt lockern wir Fehler und Zustände.
* M4 prüft ausschließlich nach der Auswahl $GN=P$ und $G\mid P$ mit $G=2^{S_k}-3^k$, $P=\sum_{j<k}3^{k-1-j}2^{S_j}$. Skaliert gilt $GN=qP$. Die rationale Kontrolle ist kein ganzzahliger Kandidat.

## Profile

A verwendet an inneren Stellen $\max(N+2,NT_i)\le x_i\le N\rho T_i$. Die untere Schranke folgt vorwärts aus positiven Offsets und Primitivität, die obere aus dem Rückweg nach N durch Weglassen aller positiven Summanden. Dies benutzt globale Rückkehr als Ungleichung, keine vollständigen affinen Schritte des Suffixes. Profil B entfernt diese Information durch gröbere, ausdrücklich angegebene Außenintervalle oder die vorwärts gültige Schranke $NT_i(1+1/(3N))^i$. Modulare Eingangsbedingungen aus kurzen Vergangenheiten und exakte Ausgangsbewertung dürfen ergänzt werden. Primteilerreste nur aus echten Präfixen. Profil C untersucht Blockwörter ohne vorgegebenen Anker, mit expliziten Projektionen und getrenntem Schlussrest. Ein Fenster muss mindestens einen vollständigen Schritt auch außerhalb seiner lokalen Restherleitungen lassen. Bloße Bilanz der Tiefen zählt nicht als Schrittrekonstruktion.

Für jedes Profil zählen Widersprüche erst nach Prüfung der positiven Vergleichszeugen. Ein MUS wird relativ zu explizitem Hintergrund definiert. Bei leerem Modell gibt es keine tatsächlich variablen Parameter. Als unabhängiger Gewinn gegenüber M0 zählt nur ein nachweislich vollständiger Durchlauf aller Altverfahren ohne früheres Scheitern. Die Stufen 4 und 5 können schon von einem bekannten Test impliziert sein.

## Kontrollen

Aus dem Projektstamm mit Python und UTF-8 die Skripte pruefe_runde30.py, zertifikate_runde31.py und matrix32.py ausführen. Die älteren Programme dürfen als separat geführte Regressionen ihre eigenen exakten Höhen verwenden. Die Suche übernimmt daraus nur die vorab feststehenden Wortdaten und Anker 1919, 2687, 4223, 4991. Als universelle Kontrollen dienen Tiefe 2 bei N=1 außerhalb der Zusatzannahmen und 113 mit Zählern 19,31,49 und q=5. Für die E3-Familie gilt der analytische [Nachweis aus Runde 31](COLLATZ_RUNDE31_P5_FAMILIEN.md), exemplarisch n=301,302.

## Nachtrag nach dem Einfrieren der Modelle

Die getrennten Regressionen liefen erfolgreich. Die Bezeichner E3, HH und „altes Dreieck“ beziehen sich auf die präzisen [Einzelmodelle von Runde 31](COLLATZ_RUNDE31_P5_FAMILIEN.md).

| Kontrolle | reproduziertes Ergebnis |
|---|---|
| 1111212232 | Bei Verschiebung 2 erfordern beide Bahnsummen zusammen mindestens 88. Zeuge (3,1,9,11,9). M02 verlangt 54, verfügbar sind 444046/6487. Bereits ausgeschlossen. |
| k=17 | Beide Einzelpotentiale geprüft. Alte/HH-Höhe 503/442. Erstes leeres Dreieck bei 7 bzw. 6, M02-Bedarf 1728. |
| k=29 | Höhen 1961/1547. Erst unter HH ein leeres Dreieck bei 7. |
| k=41 | Höhen 6834/5253. Leeres Dreieck bei 23 in beiden Varianten. |
| E3-Familie | n=301 und 302 mit beiden Einzelzeugen und gescheiterter Kopplung geprüft. Allgemeiner Beweis in Runde 31. |
| W200 | Lokaler Bedarf und M02 jeweils 39366. Bei 4991 alte Projektionszahl 100, Test mit beiden Primteilern null. Offene Tiefe 2 hat 45 Stellen, Restklasse 223093 modulo 242789. |
| 113 | 2·31=3·19+5, 2·49=3·31+5 und 8·19=3·49+5. Rational geschlossen, ganzzahlig nach Skalierung mit Operator 3x+5. |

Beim W200 sind min900 für die betrachteten Anker, D03 am Start, Hüllen, Packung, D06, K03, cycleThree, segmentWidth in der damaligen Fassung, lokale Laufbreite und die frühere Budgetkontrolle nach [Runde 32](COLLATZ_RUNDE32_P8_MATRIXVERKETTUNG.md) kein Nachweis eines umfassenden Bestehens. Tatsächlich scheitert 03 bei den vier Ankern bereits an den nullbasierten Stellen 6,8,7,6. Der gemeinsame 7/23-Test hatte 4991 bereits vor dieser Runde erfasst. M4 verwirft alle vier. Kein neues Wort wird als M0-Überlebender bezeichnet. Die übrigen alten Einzelverbote wurden nach einem entscheidenden Fehlschlag nicht als bestanden verbucht.

Die historischen Programme rechnen G03 zu Kontrollzwecken mit. Die gesonderte Suche in pruefe_runde33.py liest nur W200 und die vier festgehaltenen Zahlen. Der optionale Schalter --reference aktiviert den vollständigen Nachvergleich. Profil B gilt nur für die Projektion echter Bahnen mit minimalem N, nicht als Satz über alle beliebig gestörten Folgen.
