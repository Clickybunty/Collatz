# Kritische Prüfung und Korrekturen

Der [Index](COLLATZ_RUNDE44_SATZINDEX.md) führt bei X die zurückgewiesene Behauptung, bei T den positiven Befund. Alle Gegenmodelle müssen die behaupteten Voraussetzungen erfüllen. Kein Beispiel hier ist ein Gegenbeispiel zur Collatz-Vermutung.

| ID | Belastungsprobe und Urteil |
|---|---|
| X01 | [Plus-eins-Bericht §6](PRUEFBERICHT_PLUS_EINS.md). Über wechselnde Starts können relative Abstände beliebig klein werden. Für festen ganzzahligen Start N bleibt bei Verfehlung eine relative Lücke von mindestens 1/N. |
| X02 | Die rationalen Werte 19/5, 31/5, 49/5 schließen mit Tiefen 1,1,3 exakt. Jeder Faktor ist kleiner als vier und das Produkt ist 32. Die rationale Schleife verletzt die geforderte Ganzzahligkeit. |
| X03 | Ein Wort mit k−1 Einsen und letztem Exponenten k hat Summe 2k−1 und erfüllt für k≥3 die grobe Produktspanne. Seine größte Tiefe wächst unbeschränkt. Ein Summenbudget allein genügt nicht. |
| X04 | [Audit der Runde 12, O02](COLLATZ_KATALOG_AUDIT_RUNDE_12.md). Ein langer Lauf aus Einsen und ebenso vielen Dreien hat positive rationale Schließung, da 2^(4r)>3^(2r) bei r Paaren. Über den Einserlauf wächst der Wert mindestens um (3/2)^r. Das ist eine Aussage über positive rationale Schleifen. |
| X05 | Gitter B mit zwei Vorzeichenmustern und zulässigem Mittelpunkt. Die exakten Punkte verfehlen beide die gemeinsame Bedingung, siehe [Trennung](COLLATZ_RUNDE44_UNABHAENGIGKEIT.md). |
| X06–07 | [Runde 37](COLLATZ_RUNDE37_ABSCHLUSS.md). Bei k=29 vermischt die Gesamthülle verschiedene Geschichten. Bei 46 erreicht bereits eine Worthülle das Ziel. Daraus folgt keine realisierende gemeinsame Belegung. |
| X08 | [Runde 39](COLLATZ_RUNDE39_GEGENMODELLE.md). Bei k=306 liefern beide Ränder N=7279. Eindeutigkeit innerhalb jedes Randes garantiert keinen Konflikt. |
| X09 | [Drop40.record](formal/lean/CollatzFormal/Drop40.lean). Der Start 1008932249296231 steigt erst bei U-Schritt 559 unter den Start. Die vorgeschlagene Grenze beträgt 501. Ein erster positiver Koeffizientenschnitt mit nichtnegativem Rest hat eine untere Längengrenze. Das ist keine obere Abstiegsgrenze. |
| X10 | Bei u=2, r=0 und beliebigem C wählt man I≥max(2,2+C) und R≥max(1,C). Der [adaptive Satz](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md) widerlegt jede solche Wahl. |
| X11 | [Ziffernbäume](COLLATZ_RUNDE43_KANDIDATENMENGEN.md). Gleiche lokale Kinderzahlen kontrollieren nicht, ob ein unendlicher Pfad schließlich nur Nullen hat. Schon verschachtelte Klassen 1 mod 2^j und −1 mod 2^j haben Dichte 2^−j. Nur die erste Kette enthält eine gemeinsame positive natürliche Zahl. |
| X12 | [Barrier42](formal/lean/CollatzFormal/Barrier42.lean). Bei festem I und R liefern ausreichend lange Einserläufe und hohe Dreierteilbarkeit beliebig große Gegenzeugen. |

## Zusätzliche Gutachterbefunde

* **Früher Beweisanspruch.** Die [deutsche Fassung von 2025](27JanuarCollatzSchrankeDe.TeX) beansprucht im Abstract vollständige Konvergenz. Der beobachtete Faktor 3^53/2^83≈2,00418 ist ein konkreter Quotient. Auf einem exakten positiven Umlauf gilt 3^k/2^A<1 wegen des positiven Offsets. Eine empirische Auswahl ersetzt die universelle Abschätzung weder auf Zyklen noch auf freien Bahnen. Der historische Anspruch wird ausdrücklich zurückgenommen.
* **Fehlerfortpflanzung.** Aus Lⱼ=Σᵢ<ⱼ 4^(j−1−i)2^Aᵢ(xᵢ−1)>0 folgt 2^Aⱼ xⱼ<4^j N. Rückkehr verlangt Lⱼ=(4^j−2^Aⱼ)N. Beide Seiten können positiv sein. Das Plus-eins-Argument entscheidet den Fall A≥2j, lässt A<2j offen.
* **Komponenten.** Das Minimum eines Zusatzzyklus braucht kein Komponentenminimum zu sein. Ein kleinerer externer Vorläufer darf in einen Zyklus münden. 11→17 unter U zeigt außerdem, dass die Restregel 2→1 modulo 3 nur für C gilt. Die eigentliche Dreierfreiheit auf periodischen Bahnen bleibt korrekt.
* **Grenzübergang.** Für jedes j gibt es unbeschränkt viele Kandidaten. Das erlaubt keinen Tausch mit „es gibt n für alle j“. Der bloße Grenzwert einer Folge von Resten kann außerhalb der positiven ganzen Zahlen liegen. Die Abschätzung H(J)→0 liefert auch keinen einheitlichen positiven Mindestabstand der Potenzen.
* **Fensterquote.** 52 884/241 128 ist der Anteil neu ausgeschlossener Hebungen der alten Restmenge. 188 244/4 478 976 bezieht sich auf alle ungeraden Klassen. Beide beschreiben eine Probe mit fester Zeitschranke ab 7000. Kein Quotient misst die Wahrscheinlichkeit einer divergenten Bahn. Der Start 7 erfüllt keinen der fünf Grundfilter und erreicht trotzdem die Eins.
* **Zirkularität.** H3 unter den Höhenbedingungen, die vollständige inverse Überdeckung und das Entweichen der Stufenminima sind jeweils äquivalent zu ihrem Ziel. Es wäre zirkulär, die rechte Seite aus der Zielaussage herzuleiten und dann als Beweisgrund zu benutzen.
* **Fremdquellen.** Die Autorenverwechslung bei Mon06 und die falsche arXiv-Zuordnung bei NFB sind im [Literaturvergleich](COLLATZ_RUNDE44_LITERATURVERGLEICH.md) korrigiert. Die ältere externe Prüfdatei enthält sorryAx bei einzelnen Fremddeklarationen. Der Projektgraph importiert diese nicht.
* **Versionsgrenzen.** Das Fehlen einer versionierten Katalogdatei von Runde 38 und die wechselnden Ausführungsstände alter Archivprogramme begrenzen die Reproduktion aus einem einzigen Git-Export. Die separaten Daten dürfen nicht als einheitliche unabhängige Bestätigung gezählt werden.

Bei der erneuten Prüfung wurde kein zusätzliches Projektaxiom und kein Gegenbeispiel gegen die präzisen Hauptsätze gefunden. Diese Aussage erfasst den beschriebenen Testumfang und lässt weitere Fehler in nicht einzeln rekonstruierten Papierbeweisen offen.
