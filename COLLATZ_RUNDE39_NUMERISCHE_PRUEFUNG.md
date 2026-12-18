# Numerische Prüfung · alle 87 offenen Eingaben

**D.** Die beiden lokal gespeicherten pending-Listen wurden mit den Endstücken der neu erzeugten Eingabefolge verglichen. Sie stimmen eintragsweise überein. Beide beginnen mit N=47, bei k=51 mit A=81 und bei k=58 mit A=92. Die Rechnung erzeugt aus dem versionierten Bestand alle 196 Eingaben der Längen 51 bis 60 neu. Die lokale Datei aus Runde 38 ist zur Reproduktion entbehrlich.

|k|Alle|Aus Runde 38 offen|Nach Runde 39 offen|
|---:|---:|---:|---:|
|51|30|23|0|
|52|9|0|0|
|53|7|0|0|
|54|14|0|0|
|55|8|0|0|
|56|24|0|0|
|57|10|0|0|
|58|71|64|0|
|59|14|0|0|
|60|9|0|0|

## Hauptlauf

[pilot39.py](pilot39.py) startet mit den zwei unterbrochenen Ankern. Im wiederverwendeten [Graphen](pilot37.py) bleibt der Standardpfad unverändert. Ein optionaler Aufruf übergibt den vollständigen Satz exakter Suffixkandidaten. Je Eingabe waren bis zu 20 Millionen Übergänge oder 20000 Restpfade vorgesehen. Die [Primärdatei](research/round39/anchors.json) zählt 28 201 898 Übergänge. Das pending bei (58,47,92) dokumentiert den ersten Abbruch und wird bewusst nicht überschrieben. Bei (51,47,81) genügten 242693 Übergänge für drei verbleibende Endstücke. Alle anderen Eingaben außer dem zweiten Anker waren ebenfalls ohne vollständigen Restpfad abgeschlossen.

[forward39.py](forward39.py) baut den zweiten Anker nochmals auf. Vom hinteren exakten Block bleiben 310 Kandidaten. Der Vorwärtszustand enthält die kumulierte Tiefe, die vorigen Gitter und die dortigen Tiefen. Das bekannte erste Ende ist $p=103$ nach sieben Schritten ab 47. Für das innere Produkt über 44 Schritte vom Wert p zum Wert Z mit Tiefensumme R muss die Klammer $2^R Z/p$ treffen. Die Zustandsvereinigung nimmt die äußere Intervallhülle. Das kann falsche Kandidaten behalten. Eine echte Möglichkeit geht nicht verloren.

299298 angebotene Übergänge lassen nach Ein- und Zweierprüfungen drei Suffixindizes 297, 304, 307 ab null übrig. Mit drei Gittern Vorgeschichte enden alle drei an Position 33 nach je 53 angebotenen Übergängen. Bei der Dreierprüfung erzwingen die ersten zwei Fehler den dritten, worauf Ganzzahligkeit, Mitgliedschaft, Verschiedenheit und Gleichheit bei wiederholter Tiefe geprüft werden. Große lokale Produkte dürfen im Filter ungeprüft passieren. [Alle Endstücke und Ergebnisse](research/round39/forward.json) sind gespeichert. Die erneute Suffixerzeugung, Testkosten innerhalb einer Kante und der unabhängige Lauf sind in den 28 201 898 nicht enthalten.

## Unabhängiger Kontrolllauf

[verify39.py](verify39.py) importiert keine Suchmodule. Es enumeriert $1\le A<2k$ mit $3^k<2^A$, alle dreierfreien $N\equiv3\bmod4$ ab 7 bis zur monotonen Produktgrenze und alle zulässigen inversen Endstücke. Die Grenze $A<2k$ folgt aus $3+1/N<4$. Nach einem bereits rückwärts aufgebauten Teil verbleiben j Schritte ab p und R Tiefeneinheiten bis y. Die notwendige Hülle lautet
$$p3^j\le y2^R\le p(3+1/N)^j.$$
Am inneren Ende folgt sie aus den reinen Preisen auf X. Jeder feste weitere Endschritt multipliziert das Produkt mit einem Faktor zwischen 3 und $3+1/N$. Deshalb darf die Hülle bereits beim Aufbau des Suffixes verwendet werden. Alle freien Tiefen brauchen mindestens eine Einheit.

Von 196 Eingaben besitzen 29 überhaupt ein so mögliches Endstück. Die [Kontrolle](research/round39/replay.json) zählt 122810 vor dem Graphen, 1402 nach der Vorwärtshülle, vier nach lokalen Tests bis Länge zwei und null nach Länge drei. Die Zahlen beziehen sich auf Endstücke, nicht auf verschiedene vollständige Wörter. Für 51/47 werden 1505 → 3 → 0 → 0 gezählt, für 58/47 entsprechend 4721 → 310 → 4 → 0. Die Differenz vier gegenüber drei entsteht bei einer anderen Oberapproximation. Bei mehr als 512 lokalen Tupeln verzichtet der zweite Prüfer auf den betreffenden Mehrkantentest.

Die exakten Kanten werden unabhängig durch die Bildprogression mit Schritt 18 geprüft. Ein Folgegitter mit Schritt $6\cdot2^a$ durchläuft modulo 18 spätestens nach drei Stellen alle möglichen Phasen. Singletons werden direkt durch Mitgliedschaft behandelt. Die globalen Intervalle umfassen sämtliche V2-Werte. Die Zweier- und Dreierprüfungen verwenden lokale Injektivität und jeweils die gesamte Fehlernullsumme. Dabei werden nur notwendige Teilbedingungen von H verworfen. Ein H-Überlebender würde jede Einzelliste besitzen und die reinen Preise bestehen. Ein echter Rest müsste dann die übrigen Abschnitte und Einzelpreise durchlaufen.

**Keine vollständige Restliste wurde an die Zusatzprüfung übergeben.** Es gibt daher keine neuen positiven H-Abschnittszeugen, keine neue nachweisbare Verbesserung gegenüber ganz H und keinen Anlass, Suffixe als vollständige Wortgegenbeispiele zu zählen. Das endliche Ergebnis schließt an [Runde 37](COLLATZ_RUNDE37_HYPOTHESE_H.md) an. Keine allgemeine Induktion über k.
