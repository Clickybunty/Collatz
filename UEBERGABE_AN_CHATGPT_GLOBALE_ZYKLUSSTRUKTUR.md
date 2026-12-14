# Übergabe – Runde 7 zu globalen Zyklusdifferenzen

[Hauptbericht und Beweise](FORSCHUNG_GLOBALE_ZYKLUSDIFFERENZEN.md) · [These, Antithese und symbolische Gegenkonstruktion](THESE_ANTITHESE_ZYKLUSSTRUKTUR.md)

## Ergebnis

**OFFEN.** Weder ein neuer positiver ganzzahliger Zyklus noch ein allgemeiner Widerspruch wurde gefunden. Die Untersuchung ist ausschließlich theoretisch. Es wurden keine Startzahlen gesucht, Folgen simuliert, Exponentenwörter aufgezählt oder Programme zur Kandidatensuche ausgeführt.

## BEWIESEN – Allgemeine Aussagen

1. **Unvermeidbare Wiederholungen.** Bei Länge $l$ erscheint ein Teilwort wenigstens $k2^{-lA/k}$ Mal. Für $k\ge4$ ergibt sich eine Wiederholung der Länge $\lfloor\log_4 k\rfloor$. Der Beweis über Gewichte positiver Tupel braucht keine Obergrenze für einzelne Exponenten.
2. **Exakte Zweierbewertung.** Für zwei verschiedene Stellen addiere die Halbierungssumme ihres gemeinsamen Vorlaufs und den kleineren Exponenten an der ersten Abweichung. Das Ergebnis ist exakt $v_2(q|x_i-x_j|)$. Jede gleiche unmittelbar vorangehende Operation liefert zusätzlich einen Dreierfaktor. Die Gesamtbilanz der Abstandsquotienten steht in § 3.2.
3. **Alle Paare zugleich.** Das Produkt der skalierten Differenzen ist durch $\prod_{r=1}^{k-1}r!$ teilbar. Die erzwungenen Zweier- und Dreierbewertungen verschärfen diesen Faktor über die jeweiligen Maxima. Die Obergrenze entsteht aus allen Rangabständen der sortierten Zustände. Beide Schranken gelten ebenso für jede Teilmenge mit ihrer eigenen Spannweite.
4. **Ganzzahligkeit der Abstände.** Jeder Anstiegsabstand besitzt gekürzt bereits den gesamten gemeinsamen Nenner $q$. Ein vollständig ganzzahliges Abstandsgitter mit nichtganzzahligen rationalen Zuständen ist daher unmöglich. Dies ist eine Äquivalenz zur Ganzzahligkeit, kein universeller Ausschluss.

## WIDERLEGT – Zwei zu starke Schlüsse

* Das beschränkte Halbierungsbudget erzwingt auf Wortebene keine überlogarithmisch langen Wiederholungen. Eine Familie aus nur 1 und 2 mit unterschiedlichen binär codierten Abschnitten erreicht zugleich beliebig hohes rationales Minimum und strikte innere Präfixungleichungen.
* Die ausreichende Größe der gesamten Spannweite garantiert keine lokale Verträglichkeit. Bei dieser Familie wächst die rationale Spannweite mindestens exponentiell in $k$, die drei global geforderten Mindestbreiten wachsen höchstens polynomial. Trotzdem erzwingen die konkreten Stellen 4 und 6 mit $m=\lceil\log_2 k\rceil$ und vorgegebener Minimumsschranke $J$ die Ungleichung $q>512\cdot8^{8m-1}/(162Jk+225)$. Für die konstruierten hinreichend großen $k>J$ ist Ganzzahligkeit unmöglich.

## Gegenprüfung und offene Aufgabe

Die vier Ebenen sind getrennt. Das formale Wort ist primitiv. Die rationale Schleife hat exakte Bewertungen. Eine echte Startklasse realisiert die Schritte mit allen inneren Werten über dem Start, bei hinreichend großem Start unterbietet erst das Ende diesen. Eine ganzzahlige Periode wird durch den lokalen Abstand ausgeschlossen.

Für die Gegenprüfung stehen die folgenden Stellen im Vordergrund. Die Zahl der möglichen Einsen deckt das erforderliche Budget, weil $3/8<2/5<5/12<17/40$. Die Marker und die feste Lage der Codes machen die Fenster ab Länge $3L$ eindeutig. Die Suffixschranke im zweiten Teil sichert das strikte Minimum. Die Produktprüfung an der Gesamtspanne trifft keine Aussage über das tatsächliche Produkt unskalierter rationaler Abstände.

Der nächste mathematische Schritt wäre eine von der speziellen Konstruktion unabhängige Lokalisierung. Können für jedes primitive Wort zwei Stellen oder eine größere Teilmenge gefunden werden, deren tatsächliche Breite unter der jeweiligen notwendigen Mindestbreite liegt? Die Konstruktion benutzt einen langen gemeinsamen Anfang. Dessen Existenz für alle Wörter ist nicht bewiesen. Eine solche Lokalisierung wäre hinreichend, ihre Notwendigkeit ist offen.

## Repository

Ausgangsstand auf main war `a4254cd6fb54234d146f73d0abb1bf607e1987a4`. Die drei bereits unverfolgten Vorarbeiten zu geschlossenen Komponenten, Anstiegen und Abstiegen sowie der Synthese bleiben lokal unverändert. Nur die drei Dokumente zu Runde 7 gehören zum Forschungscommit.

**Verifizierter Forschungsstand.** [d0e4bcf948752e31f20874ab2b7fa931f702a64c](https://github.com/Clickybunty/Collatz/commit/d0e4bcf948752e31f20874ab2b7fa931f702a64c) wurde erfolgreich nach origin/main gepusht. HEAD und die direkte Abfrage von refs/heads/main bei GitHub waren identisch. Git zeigte keine offenen Änderungen an verfolgten Dateien. Die drei oben genannten unverfolgten Berichte blieben erhalten. Der Vergleich mit dem Ausgangsstand enthielt ausschließlich die drei neuen Rundendokumente. Die Git-Prüfungen waren fehlerfrei. Git meldete die lokale LF/CRLF-Umstellung. Dieser Nachweis wird separat committed.
