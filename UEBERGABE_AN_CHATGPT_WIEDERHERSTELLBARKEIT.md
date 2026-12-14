# Übergabe – Wiederherstellbarkeit verlorener Teilbarkeiten

14. Dezember 2026 · [Vollständiger Bericht](FORSCHUNG_WIEDERHERSTELLBARKEIT_TEILBARKEIT.md)

## BEWIESEN – Konflikt am gemeinsamen Exponenten

Für das Präfix der Länge $j$ und $M\mid D$ sei $z_j=2^{-S_j}B_j\bmod M$. Zwei verbleibende Schritte $(a,b)$ mit festem Budget $H=a+b$ verlangen $2^a\equiv-3-9z_j\bmod M$. Die einzelnen Zielreste müssen in den Zweieruntergruppen liegen. Die ermittelten Exponentenklassen müssen paarweise modulo dem ggT der Ordnungen übereinstimmen und im erlaubten Intervall einen gemeinsamen Vertreter haben. Das ist für den modularen Test notwendig und hinreichend. Die reale Startklasse und die inneren Minimumsbedingungen sind separat zu prüfen.

Bei $65\mid B_j$ müsste $a\equiv1\bmod4$ und zugleich $a\equiv10\bmod12$ gelten. Der Konflikt schließt jeden solchen Zweischrittschluss mit $65\mid D$ aus. Auch 25 und 13 erzwingen widersprüchliche Parität. Die kürzeste Dauer ab einem früheren Nullrest ist bei 65 und 325 genau drei Schritte, denn $B(3,2,c)=65$ und $B(4,11,c)=32825$ für jeden letzten Exponenten $c\ge1$.

## WIDERLEGT – Dauerhafter Verlust

Für $k=40,A=64$ enthält $D$ die Faktoren 5 und 13 jeweils genau einmal. Das Präfix $u$ aus § 3 erlaubt nach 38 Schritten die getrennten Treffer durch $(1,22)$ und $(10,13)$, aber keine gemeinsame Lösung. Das andere Wort $w$ in § 4 stellt bei denselben Gesamtdaten beide Teilbarkeiten gleichzeitig wieder her. Die vollständigen ggT mit $D$ lauten 5, 13 und 65. Keine dieser Zahlen ist $D$.

Die 40 exakten Bewertungen, die strikten inneren Ungleichungen und der erste Abstieg am Schluss wurden für alle drei Starts geprüft. Ein zusätzlicher Versuch mit 20 Einsen und $(4,11,2)$ scheiterte bei Schritt 22 an der Minimumsprüfung. Er ist als Gegenbeispiel zur Gleichsetzung von modularer und dynamischer Zulässigkeit dokumentiert. Die Variante mit 40 anfänglichen Einsen erfüllt die inneren Ungleichungen.

## BEWIESEN – Reichweite bei freien Wortpositionen

§ 5 zeigt für $\gcd(M,6)=1$, dass $M-1$ unabhängig vertauschbare Paare $(1,2)$ und $(2,1)$ bei festem Budget sämtliche Reste erzeugen. Das Wachstum der Menge erreichbarer Reste um mindestens eins je Paar beruht auf der Addition einer Einheit im Restklassenring. Für 5 und 13 wurden beide endlichen Paarfamilien exakt kontrolliert.

§ 6 verbindet diese Aussage mit der Wahl von $k,A$. Jede endliche vorab bestimmte Primzahlmenge über 3 kann mit ihren vollen Potenzen in $D$ gemeinsam getroffen, verloren und erneut getroffen werden. Ein weiterer Primteiler verhindert den ganzzahligen Schluss. Das strikte innere Minimum bleibt gewährleistet. Insbesondere sollten die Parameterauswahl, der freie letzte Exponent und die Trennung von wechselnden Starts und festem Start gegengeprüft werden.

## OFFEN – Allgemeiner Ausschluss

Die erfolgreichen Ausschlussklassen decken nicht nachweislich alle primitiven Wörter ab. Bei wählbarem $D$ kann die Zahl der für einen festen Modul benötigten Paare größer als die verfügbare Länge werden. Für jedes noch mögliche Wort fehlt ein vom Wort abhängiger Teiler von $D$, der $B_k$ nicht teilt. Volle Teilbarkeit würde über die Rotationen bereits eine echte Periode mit einer strikten Minimumsrotation ergeben.

## Git und Ausgangsstand

Branch main mit origin/main, Ausgangsstand `8a552088cf87f124bd8cfd8a9ff04d6a8119bb96`. Drei unverfolgte Berichte zu geschlossenen Komponenten, Anstiegen und Abstiegen sowie der Synthese waren bereits vorhanden. Sie bleiben unverändert außerhalb des Commits.

**Verifizierter Forschungsstand.** [814da4feb3feb45b33b725e58a85af5de84eb1a0](https://github.com/Clickybunty/Collatz/commit/814da4feb3feb45b33b725e58a85af5de84eb1a0) wurde erfolgreich nach origin/main gepusht. HEAD und die direkte GitHub-Abfrage von refs/heads/main ergaben denselben Hash. Die Differenz zum Ausgangsstand bestand ausschließlich aus den beiden hinzugefügten Dateien. Die Prüfungen der Links, Formelbegrenzungen und Git-Differenzen waren fehlerfrei. Git meldete die lokale LF/CRLF-Umstellung in der Übergabe. Es bestanden keine offenen Änderungen an verfolgten Dateien und weiterhin die drei zuvor genannten unverfolgten Berichte. Dieser Nachweis folgt in einem separaten Übergabecommit.
