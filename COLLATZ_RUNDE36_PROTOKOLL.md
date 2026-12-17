# Vorabfestlegung · Runde 36

Ausgang b697c0b2ec32fb73b6882f66401b8cb53375f92a. Erst Rekonstruktion 66943, dann K3 vor der Nahtsuche. Ein Prozess je Suchskript, exakte Integer- und Bruchrechnung, Zählbudgets statt Zeitabbruch. Keine automatisierte Ausweitung nach einem Fehlschlag. Weitere Versuche gesondert kennzeichnen.

1. Alle 16 gespeicherten 306er-Datensätze der Runde 35 einschließlich Vorstufen, gleiche N und h, zunächst 1+1, dann 2+2, dann 4+4 an allen offenen inneren Stellen. Für 4+4 pro Hälfte zwei verschiedene Tiefen und dieselbe Tiefenmenge in der zweiten Hälfte. Höchstens 160 Vertreter pro Liste. Getrennt zählen, was Größe, K3 oder fehlende Einzelwege erledigen. Pro Länge erstes Beispiel je erreichter Zielstufe speichern. Keine globale Erfolgsquote aus Duplikaten.
2. Erweiterung mit k=306, A=485, h zuerst 14 dann 20, N ungerade 1001 bis 99001 nach ends aus Runde 35 einschließlich Reserve acht. Je h höchstens 200000 lokale 4+4-Versuche, Start 85 bis 220, Summenboden minus 0 bis 6, Tiefenpaare aus 1,2,3 und Kontext 1 bis 4. Seed 36000+h. Bis 240 Werte je Liste. P exakt, Z mit Nullsumme und allen Gleichheiten gleicher Tiefen bis Abstand drei innerhalb je eines Fensters, Q mit Nichtnegativität. Beide P nichtleer, Z disjunkt bei überlappenden Hüllen, P-Hüllen als zusätzliche Stufe. Gemeinsamer positiver Weg mit allen Bindungen bis Abstand drei auch über die Naht. Höchstens 20 lokale positive Kandidaten mit je 5000 Brückenversuchen, dieselben starken Filter wie in Runde 35 einschließlich V2-D03, M02, Einsenlauf höchstens sechs, Modul 5 und 7, positive logarithmische Bilanz, primitive Lage, nichtleere Gitter. Abbruch beim ersten vollständigen Treffer je h. Vollständige Q-Projektionen nur für ausgewählte Zertifikate, bei der Suche genügt ein konstruktiver Weg. K6 für alle Nahtwerte der Haupttreffer. Unabhängige Nachprüfung über getrennte Erzeugung der Listen und Relationen sowie direkten exakten Lauf.
3. K2 an den vier Tiefenmustern und weiteren Bindungen, Minimalität durch unbeschränkte ganzzahlige Lösbarkeit der übrigen Koordinaten. H zunächst alle k bis 16 mit vollständiger Ankergrenze und positiver Bilanz, anschließend analytische und gezielte größere Gegenproben. K6 zusätzlich auf sieben Hauptwörtern der Runde 35. Keine unkontrollierte Erzeugung gigantischer Listen. K7 nur für geprüfte Vorlagen.

## Nachtest nach zwei Treffern mit Einzelpunkt-P

Stärkere P-Stufe separat. Je h bis 200000 Versuche Seed 36100+h, nur der häufige Kontext 1 1221 1221 1 und Summenboden minus 4 bis 7, bis 320 Vertreter. Rest wie zuvor. Positivsuche je Naht höchstens 15000 besuchte Teilpfade wie im Hauptlauf. Bei Misserfolg keine Unmöglichkeitsbehauptung. K6 für jeden ausgewählten Nahtwert über gemeinsame Extremalzeugen oder Preise.

## Nachtest H

Der erste schwache DFS-Lauf wurde für 17 bis 41 mit einem Maximum von 300000 Knoten je Länge ergänzt. Zur Beseitigung der dortigen Abbrüche folgt ein unabhängiger Test mit V2-Vorderanker, exakten Endstücken, Einzelkanten und beidseitigen Produktgrenzen für k=2 bis 41. Bis 300000 Knoten je Länge, danach Abbruch nur der betroffenen Länge. Zusätzlich Test der notwendigen Vorwärtsbedingungen für k=42 bis 306 ohne vollständige Worterzeugung.

## Rückkopplung K5 auf H

Nach Überschreiten des DFS-Budgets wird bis einschließlich 41 zusätzlich eine dynamische Ober- und Untergrenze der Produktkosten über dem Graphen möglicher Einzelschritte berechnet. Gleiche Position, Tiefensumme, Eingangs- und Ausgangstiefe und identische aktuelle Liste werden zusammengefasst. Keine Begrenzung der Knotenzahl in dieser endlichen Variante. Zum Schutz der Unabhängigkeit nur Hüllen vom Vorderanker und keine Mitteloffsets.

## Erweiterte P-Gegenprobe

Nach 400000 erfolglosen Versuchen im symmetrischen Kontext liefert K2 eine schnellere Vorprüfung für verschiedene Kontexte. Je h bis zu 50000 Versuche Seed 36200+h, Summenboden minus 4 bis 9, innere Paare aus 1 bis 4, außen jeweils 1. Höchstens 400 Vertreter, übrige Anker-, Positions- und Brückenbedingungen gleich. Stopp beim ersten starken Volltreffer. Nur bei nachgewiesenem gemeinsamem Z-Wert vorzeitig verwerfen.

## Nachtest des offenen positiven Weges

Bei h=20 erreichte das gemischte Profil den stärkeren Konflikt, der vorläufige Positivtest fand keinen Zeugen. Vollständige Komposition der bereits vorhandenen Einzelrelationen liefert zwei zulässige Nahtwerte. Nachtest ausschließlich dieses Treffers mit dem ersten Wert und dem unveränderten Budget von 5000 Brücken.

## Korrektur des Brückengenerators

Beim Einzeltest 25535 passierte keine vollständige Brücke den Einsenlauf. Die rechte Brücke benötigt 119 Stellen mit Summe 141. Ersatz nur dort durch 22 Zweien und 97 Einsen, verteilt auf 23 Lücken mit Länge höchstens sechs, erste höchstens vier. Seed wie zuvor, 5000 Brücken, sonst unveränderte Filter. Alte Phase bleibt reproduzierbar.
