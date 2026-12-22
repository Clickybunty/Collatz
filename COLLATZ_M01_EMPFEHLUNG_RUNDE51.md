# Entscheidungsvorlage für Runde 51

Runde 51 bleibt bis zur Auswertung und Freigabe zurückgestellt. Empfohlen wird folgende spätere Aufgabenstellung.

## Primär · Ein Preis für jeden Rückkehrzweig

Fixiert das tatsächliche einfache Präfix ab N und eine unabhängig vollständige Wortobermenge. Für $t=k-j$, $s=A-S_j$ und die letzten beiden Tiefen a,b reserviert
$$y=(2^bN-1)/3,\qquad z=(2^{a+b}N-2^a-3)/9.$$
Prüft Ganzzahligkeit, Paritäten, Dreierfreiheit, Höhen und alle Überschneidungen mit dem Hinweg. Der Mittelteil benötigt $2^{s-a-b}z-3^{t-2}x_j$. Er muss die zugehörigen gemeinsamen Restextrema erreichen. Bei t=2 ist z die Naht selbst. Bei kürzeren Wegen direkt prüfen. Keine doppelte Belegung an der Naht.

Verwendet für unentschiedene Zweige wenige vorab festgelegte Schwellen, etwa N, $21N/20$, $(4N-1)/3$ mit richtiger offener Grenze, $2N$, y und z. Verlangt an jeder Schwelle eine gemeinsame Auswahl. Sucht zuerst eine einzelne Sperre, dann einen Preis nach M5, schließlich eine Verzweigung bei uneindeutigem gebrochenem Zeugen. Ermittelt gemeinsame Restkosten statt einer Summe unabhängiger Gitterpreise.

**Abnahme.** Bericht je Beispiel mit identischem Präfix, gleichen Moduli und denselben Höhenannahmen. Vergleiche gepoolte Extrema, bedingte Extrema, einen weiteren Vorwärtsschritt, volles Listenmatching, Transporttest und exakte Entscheidung. Bei 47 mit j=7 und Modulus 216 sind die 102 Wörter bereits durch Endpaare getrennt. Das ist eine Kontrolle, kein neuer Erfolg. Für einen Zusatzgewinn muss eine gegenüber dieser stärkeren Prüfung offene Instanz ausgeschlossen oder eine unendliche Grenze der Methode nachgewiesen werden. Kein Ausschluss gegenüber vollen Kanten ist behauptet.

## Sekundär · Häufigkeit und Faktorzahl

Untersucht für eine injektive T-Bahn die Zahl verschiedener L-Blöcke und die Zahl der Besuche unter $2^L$. Vergleicht die M3-Untergrenze mit unabhängig beweisbaren Obergrenzen für konkrete Generatorfamilien. Bearbeitet die verbleibende positive obere Exponentialrate und nichtautomatische Wörter getrennt. Ein allgemeiner Ausschluss folgt erst nach Abdeckung auch dieser Fälle.

## Nachrangig · Verifikation

Formalisiert die endlichen Schnittpreise, die korrekten Zeitumrechnungen und die Grenzübergänge in M3. Weiterhin eigenständig zu behandeln sind die Höhenannahmen und der Restfall 47468/75235 für die historischen Zielgrößen E≥141, k≥79335, E≥358. Diese Zahlen sind keine allgemeinen Eingangsdaten für die vorgeschlagene Untersuchung.
