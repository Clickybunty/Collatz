# Numerische Integrität der Runden 1–50 und M01

**Urteil.** Die Warnung ist berechtigt. Im [Regressionsprotokoll](methodM01/numeric.json) sind zwei verschwindende logarithmische Größen und mehrere verlorene strikte Ungleichungen reproduziert. Bei den untersuchten Beweisentscheidungen wurde kein falsches historisches Ergebnis nachgewiesen. Sechs wiederholte Prüfprogramme bestanden. Das ist eine begrenzte Aussage über den geprüften Bestand. Die offenen Brücken für E≥141, k≥79 335 und E≥358 bleiben offen.

## Umfang und Verfahren

Basis ada959a693737eba15e525a1d6b5d74255a92c0e. [Prüfer](pruefe_numerische_integritaet.py) liest die Git-Objekte ohne Wiederherstellung lokal gelöschter Dateien. Er untersucht die gespeicherten Python-Syntaxbäume auf echte Division einschließlich /= und Gleitkommaliterale, außerdem Textmuster für Logarithmen, Exponentialfunktionen, Konversionen, Toleranzen, Solver, negative Exponenten und Festbreitentypen. [Fundstellen](methodM01/numeric_scan.csv) enthalten Namen, SHA-256 und Zeilennummern. division enthält auch Pfadoperatoren und Brüche, fixed auch Variablennamen wie np. Ein Treffer ist ein Prüfhinweis. Leere Felder belegen keine allgemeine Sicherheit.

* Im Ausgangsbaum 154 Python-, 144 Lean-, drei HTML-Dateien und ein CJS-Programm. Weitere 13 Python- und 41 Lean-Objekte aus der erreichbaren Vorgeschichte. 610 Markdown-Dateien und 187 frühere Objekte auf markierte Python-Blöcke geprüft, 15 Treffer mit Zeilennummern im verketteten Blocktext.
* 23 Archivdurchläufe einschließlich Verschachtelung, mit 331 Python- und 1 483 Lean-Einträgen sowie vier Webdateien. Kopien sind keine unabhängigen Prüfungen. M01 zusätzlich check, search, verify und TransportM. Statische Sichtung des lokalen Arbeitsbaums ohne Ausführung fremder unveröffentlichter Prüfroutinen. Keine fremden Arbeitskopien im Datenexport.
* Keine vollständige Typinferenz oder Laufzeitüberwachung aller früheren Fassungen. Freier mathematischer Text, nicht gespeicherte Experimente, fremde Bibliotheksinternas und nicht markierte eingebettete Programme sind durch diesen Scan nicht zertifiziert. Nicht jede Runde besitzt separat archivierten Quellcode. Die Nachprüfung konzentriert sich auf potenziell entscheidende Stellen. Der Scanner ist kein Lean-Beweis.

## Befunde nach Rechenweg

|Stelle|Rolle und Befund|Kontrolle oder Ersatz|
|---|---|---|
|pruefe_plus_eins.py 18, 58 und check_short_cycles|Decimal prüft eine gerundete README-Zeichenfolge. Gleichheit bei 100 Stellen reicht für eine rationale Gleichheit nicht aus.|Orbit, Abstand, ggT und Potenzgrenze ganzzahlig. Skript samt CSV erneut erfolgreich.|
|research/visualizations/round24/figures.py 112, study.py und Folgestudien|1e−9 ist eine grafische Plausibilitätsschwelle. Gerundete Winkel, Korrelationen und Stichproben sind illustrativ.|Exakt gilt für dy=cx+b und beliebiges θ durch Dreiecksungleichung modulo eins ‖bθ‖≤d‖yθ‖+c‖xθ‖. R25 prüft u.a. Wortvergleiche durch Potenzen und Fraction.|
|R29–37, insbesondere pruefe_runde29, 31, 33, 35, 36, verify37|Dezimalstrings als Fraction und floor/ceil auf Brüchen erhalten rationale Grenzen. R33 startet das rationale Umlaufbeispiel mit F(b,g).|R31 entdecke nutzt MILP für Vorschläge. R34 wort_runde34.py 8 verwendet k·0,68 als Suchheuristik. Exakte Wahl bei Bedarf 25·len(w)<17k. Keine Vollständigkeit aus dem Suchlauf.|
|search39.py 31|1e−5 beim Rekonstruieren einer Solverlösung kann Kandidaten verlieren oder durchlassen.|check39.py verlangt 81 Integer und prüft die Minimalkosten aller 33 Zeilen. Wiederholte scores.json stimmt überein.|
|research/round40/index.html 34–38, 74–78|Number verliert bei n=2^73−1 im lokalen Drittelterm den Abstand 1/(3n) zu 1/3. Phase und Distanz sind Näherungen.|Korrigierter Vergleich als Bruch in tests, viewerMissing. Die historische Anzeige bleibt erhalten. Iteration, Endvergleich und Differenz laufen über BigInt. Für Exaktheit die Differenz als Bruch ausgeben.|
|R41–46, research41.py, audit_44/checks.py, tools46/cert.py|Division in Phasensummen und geometrischen Reihen ist bei den gesichteten Fraction-Operanden rational. Keine Vorzeichenentscheidung aus einer grafischen Kurve abgeleitet.|Potenzvergleich und rationale Reihenreste beibehalten.|
|tools47/check.py 10–25, tools48/cost.py 7–15, tools48/phase.py 5–18|Rationale atanh- bzw. Restreihen mit gerichteten Schranken. Das große Exponentenpaar im [Nulltest](COLLATZ_M01_EXAKTE_NULL_UND_POSITIVITAET.md) dient in phase.py als rationale Approximation.|windows, cost und phase erneut identisch. Bei cap kann der Quotient nicht aus zwei ganzzahligen Einsen entstehen, da R>3. Mindestens ein Operand ist Fraction.|
|tools48/figure.py 38, tools49/prefix.py 23,68|log1p bzw. float für Grafik oder Druck. Bei zu kleinem Argument kann selbst log1p scheitern.|Exakte Vorzeichen aus ganzzahligen Differenzen, keine Auswertung von Pixeln.|
|tools49/bounds.py 17 und Zeugenvergleich|2**(1/q) als Startschätzung wird durch Potenzvergleiche korrigiert. (k2−u)/2 erzeugt float, hier exakt 152429/2.|Wiederholung mit rein ganzzahligen Startwerten und F(k2−u,2). Alle vier Schwellen, Zeuge und übrige JSON-Werte identisch.|
|R50 und M01|Kein Nachweis einer vertauschten Nullentscheidung in den gesichteten Prüfern. In M01 search.py ist die Schwelle 0,5 eine Auswahlhilfe.|check.py berechnet Kanten, Produkte, Momente, Transport und Streuung exakt. Die SVG-Koordinaten dienen der Anzeige. Erneute Ausführung ergab unveränderte Daten. Kein Beweis aus MILP-Zeitlimits.|

## Festbreitenrisiken

1. tools47/coverage.py. Vor der ersten Vektoriteration gilt x<2^20. Wegen T(x)+1≤3(x+1)/2 ist nach 20 Schritten x<3^20. Die Steigung ist höchstens 3^20, die Startanhebung höchstens floor(1008755705/2^20) Steigungseinheiten. Der Test verwendet eine zusätzliche Reserve. Ab 2^62 wechselt das Programm vor der nächsten Multiplikation auf Python-Integer. Unterhalb gilt 3x+1<2^64. Protokolliertes Maximum 707118223359971240.
2. tools48/depth.py. Aus der Obergrenze für S_i folgt rekursiv für beide Enumerationstraversierungen B≤55832168831 bis Tiefe 21. Auch Differenzen sortierter nichtnegativer Reste und die getesteten Summen mit Abstand liegen im int64-Bereich.
3. tools49/sieve.py. P=2^19, a<2P und nach zwölf Schritten b+1≤3^12·2P/2^19=2·3^12. Daher ist das Halbieren der Differenz vor dem modularen Produkt sicher. x<2P², also 21x<2^63. Vor 3y+1 und 20y stehen gesonderte Bereichsprüfungen. Diese Argumente gelten für die fixierten Parameter und aktivierte Assertions. Kein erneuter Vollscan der großen Vektorsiebe.

## Wiederholung und Konsequenzen

[Wiederholungsskript](methodM01/replay_numeric.py) verwendet temporäre Kopien genau benannter Quellen aus der Basis. [Protokoll](methodM01/replay_numeric.json) prüft fünf JSON-Ergebnisse auf inhaltliche Gleichheit sowie den Plus-eins-Lauf auf sämtliche Assertions. [Anleitung](methodM01/REPRODUKTION.md). Regressionen für 24 Bitgrößen von 50 bis 1076 einschließlich aller acht verlangten Größen. Bei neuen Schwellen sind Parametergrenzen erneut herzuleiten. Fehlt bei striktem Vergleich ein trennendes Intervall, lautet das Ergebnis offen. Keine rückwirkende Änderung historischer Quellen.
