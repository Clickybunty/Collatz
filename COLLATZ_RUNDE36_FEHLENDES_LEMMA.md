# Empfehlung für Runde 37 · Wie viel Vorgeschichte braucht das Produktbudget?

Die offene Frage ist jetzt präziser. Ein Ausschluss über die unbeschränkt übertragbaren Nahtvorlagen erklärt keine Wörter, die auch das Produktbudget treffen. Zudem kann die Zusammenfassung verschiedener Vergangenheiten eine falsche Produktmöglichkeit vortäuschen. Das zeigt k=29.

## Kandidat M · Getrennte Produktintervalle bei begrenztem Gedächtnis

Für jedes $k\ge2$ und alle Eingaben aus [H](COLLATZ_RUNDE36_HYPOTHESE_H.md) mit bestandenen Randtests fixiere die V2-Listen und die beiden exakten Endstücke. Betrachte alle Tiefenpräfixe mit gleichem k,A,N, gleichen Endstücken, gleicher aktueller Position und Tiefensumme, gleicher aktueller Eingangs- und Ausgangstiefe und gleichem letzten Tiefenblock von Länge $\min(j,\lceil\sqrt{k}\rceil)$. Fordere auf jeder Kante nur die Existenz eines exakten Paares aus den beiden betreffenden Listen. Die Zeugen dürfen wechseln.

Ordne jeder vollständigen zulässigen Tiefenfolge das Intervall
$$I(w)=\left[\prod_{i<k}(3+1/\max X_i),\ \prod_{i<k}(3+1/\min X_i)\right]$$
zu. Leere Listen oder fehlende Kanten entfernen das Wort. **Zu prüfen** ist die starke Aussage, dass für jede nichtleere Endklasse der beschriebenen Zusammenfassung die Intervallhülle aller I(w) die Zahl $2^A$ verfehlt. Verwendet man als Endposition k, gehört die Tiefe bei k wieder zum Anfang. Das ist eine hinreichende Verschärfung der Produkthüllenprüfung. Ein Erfolg würde H schon über Einzelschritte und reine Preise liefern. Er ist bisher nicht begründet.

## Erste Widerlegungsversuche

* Suche zwei unterstützte Wörter derselben Endklasse, deren Produktbereiche auf entgegengesetzten Seiten liegen. Das widerlegt M, auch wenn jedes Wort einzeln leicht ausscheidet. Ersetze in diesem Fall die Hülle durch eine Vereinigung disjunkter Intervalle und miss deren Anzahl.
* Suche danach ein einzelnes Wort mit $2^A\in I(w)$. Prüfe Injektivität, reservierte Werte, gemischte Preise und sämtliche kurzen Teilbilanzen auf genau diesem Wort. Ein Treffer gegen M allein widerlegt H nicht.
* Untersuche k ab 42 nach frei festzulegendem Budget. Priorisiere die wenigen nach dem vorderen Test verbleibenden Anker und Breiten, die zugleich genügend Masse für das Produkt lassen. Erhalte die Rückwärtsphase explizit. Gib für jeden verworfenen Zustand einen lokalen Preis- oder Restbeleg aus.
* Schließe formal die Brücke von der quantifizierten konkreten Preisaussage zu Cover und verifiziere zuerst die Tabellen für k=29. Danach die starke 25727-Naht bis Cycle analog zu 66943.

Die Gefahr besteht darin, durch unbegrenzte Verfeinerung nur alle Wörter einzeln zu rekonstruieren. Das eigentliche Ziel ist eine beweisbare Kompressionsgrenze oder ein struktureller Gegenbeweis dazu. Eine monotone globale Nichtnullheit wird dabei nicht vorausgesetzt.
