# Welche Kandidaten bleiben?

Für ein und dieselbe Rotation, denselben Anker und dieselben Zustände gelten die folgenden notwendigen Bedingungen gleichzeitig. Ein Wechsel des Zeugen zwischen Zeilen ist nur bei ausdrücklich unabhängigen Projektionen zulässig.

| Verfahren | Zum Überleben erforderlich | Reichweite |
|---|---|---|
| L1 und alte Schnitte 40, 134 | Eine zulässige Enddifferenz und ein ganzzahliger Mittelzustand im gemeinsamen Restgitter, bei 134 einschließlich beider gerichteter Siebenerklassen | Eine nichtnegative Obergrenze allein liefert keinen Zeugen. |
| L2 | Vorwärts- und Rückwärtsweg erreichen jede Stelle mit unterem Wert höchstens oberem | Für getrennte reine Ketten vollständig. |
| L3 | Gemeinsame Komponenten besitzen auf allen Abschnitten kompatible Werte im Budget | Unter der ersten Stufe muss dieselbe Komponente überall null sein. |
| L4 | Die gemeinsame Fehlerprojektion trifft den Orthanten | Für einen wirklichen Zyklus gehört sogar null zur Projektion. |
| K4 | Bei der Gruppenform aus [Runde 33](COLLATZ_RUNDE33_K4_BLOCKFAMILIE.md) ist die H-Anzahl durch fünf teilbar und der gehobene Test modulo 25 besteht | Außerhalb dieser Gruppenform kein solcher Schluss. |
| M02 | Jede wiederholte Kontextklasse passt in die verfügbare Breite | Seltene Wiederholungen oder große Breite können genügen. |
| Primfaktoren | Alle gerichteten Restbilder zu jedem gewählten Primzahlpotenzteiler des Ankers stimmen am gemeinsamen Zustand überein | Ein ggT allein genügt nicht. |
| Anfang und Ende | Der exakte Anfang trifft jede geprüfte Tiefe, der Suffix besitzt einen dreierfreien ganzzahligen Rückweg | Das festgelegte Budget prüft nur zwölf Schritte und zwei direkte Endreste. |

## Zwangsfolgen

**Einengung.** Wenn ein Kandidat L2 überlebt, bilden die Vorwärtsminima und Rückwärtsmaxima gültige engere Intervalle. Fallen sie an z zusammen, dann erzwingt $D u-3z-1$ für $u=u_0+hm$ eine Klasse modulo Dh. Sie kann null trotz des homogenen Teilers $6D$ ausschließen. Jede identifizierte Stelle mit kleinerem oberen Budget scheitert. Genau diese Folgerung liefert in [B](COLLATZ_RUNDE34_L3_GITTERWEITEN.md) den Abstand 24. Allgemein genügt auch eine feste Klasse von z modulo Dh. Eine kleinere Menge möglicher z liefert eine Vereinigung von Restzweigen. Das ist eine zusätzliche rechnerische Konsequenz, während „kein trennendes Gewicht“ nur die Negation des Gewichtstests ist.

**Breite und Wiederholung.** Für eine Kontextklasse ist $b=2^{G+1}3^m$. Aus der M02-Formel folgt $c\le1+\lfloor(2\lfloor W/b\rfloor+1)/3\rfloor$ bei Breite W. Denn $\lfloor3(c-1)/2\rfloor\le\lfloor W/b\rfloor$. Insbesondere erzwingt $b>W$ Einmaligkeit. Bei festen m und f und höchstens R möglichen Kontexten muss die Summe der R Kapazitäten mindestens k sein. Das ist eine Packungsfolge des Altverfahrens. Die [Familie](COLLATZ_RUNDE34_L5_TRANSFER.md) demonstriert die Gegenrichtung zur erhofften universellen Kopplung. Wenige lange Wiederholungen und ein hoher Gipfel ermöglichen M02 trotz L4-Konflikt. M02 verhindert diesen Konflikt also nicht.

**Resttransport.** Mehrere gerichtete Primzahlpotenzen vergrößern die Schrittweite per kgV. Überschreitet diese eine L2-Breite, bleibt höchstens ein Zustand. Damit ist der erste Mechanismus wieder anwendbar. Beispielhaft waren bei 134 zwei gerichtete Klassen zusammen wirksam. Die Abwesenheit des speziellen K4-Musters erzwingt allein weder eine enge Mitte noch das Auftreten eines der neuen Muster.

## Offene Ausnahmeklassen

Zu untersuchen bleiben vor allem gemischte Wörter mit kurzen Wiederholungen und breiten, beidseitig kompatiblen Schnittgittern, Wörter ohne zwei übergreifende Komponenten an den getesteten Schnitten und solche mit einem gemeinsamen nichtnegativen Lift in jeder kurzen Projektion. Verschiedene lokale Lifts können global unverträglich sein. Ein Satz, der jeden Überlebenden eines Tests zwingend in ein anderes Verbot führt, fehlt. Keine dieser Beschreibungen beweist die Existenz eines Zyklus.
