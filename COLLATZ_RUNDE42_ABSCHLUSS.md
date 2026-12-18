# Runde 42 · Inverse Überdeckung und Kompensation

**Die vollständige Collatz-Vermutung bleibt offen.** Auch der separate Ausschluss zusätzlicher positiver Zyklen bleibt offen. Die zwei wichtigsten Fortschritte betreffen die nötige Länge von Einmündungszeugnissen und die maximale relative Kompensation.

## Was ein Beweis durch Einmündung leisten muss

Die [inverse Erzeugung](COLLATZ_RUNDE42_INVERSE_UEBERDECKUNG.md) und die Existenz eines kleineren ungeraden Starts mit gemeinsamem Folgewert für jeden ungeraden Start über eins sind jeweils äquivalent zur klassischen Vermutung. Für beliebige feste I und R gibt es beliebig große ungerade n, bei denen alle Versuche mit i ≤ I und b ≤ i+R scheitern. Die [Sperre](COLLATZ_RUNDE42_EINMUENDUNGSLEMMA.md) gilt selbst bei frei wählbaren Halbierungstiefen. Sie widerlegt eine ganze Klasse endlicher Beweispläne.

Die [Rückwärtsfamilien](COLLATZ_RUNDE42_RUECKWAERTSFAMILIEN.md) und die [gemeinsame Rekonstruktion](COLLATZ_RUNDE42_BIDIREKTIONAL.md) liefern dennoch strikte Gewinne. Im Fenster i,b ≤ 6 ab n ≥ 7000 kommen zum Vorwärtsabstieg 21440 rein inverse und 5122 weitere seitliche Klassen hinzu. 20094 von 373248 ungeraden Klassen bleiben im Fenster offen. Die [Ausnahmemenge](COLLATZ_RUNDE42_AUSNAHMEMENGE.md) müsste den unbeschränkten Test überstehen.

## Was die Höhe erzwingt

Die [Schalenabschätzung](COLLATZ_RUNDE42_SCHALENABSCHAETZUNG.md) liefert eine längenunabhängige, mit der Mindesthöhe verschwindende Schranke für die relative Kompensation. Sie schließt die Cap-Voraussetzung für injektive Wege. Die [gemeinsame Bildbelegung](COLLATZ_RUNDE42_KOMPENSATION.md) liefert auf Papier mit exakter endlicher Rechnung für Zyklen ab Minimum 2^62 eine Kehrwertsumme unter 2. Damit ist bei positivem Koeffizientenschnitt nur der jeweils kleinste über 3^j liegende Zweierwert möglich. Die [exakte Gleichheit](COLLATZ_RUNDE42_GLEICHHEITSFALL.md) bleibt zu behandeln.

[Exponentendefekte](COLLATZ_RUNDE42_EXPONENTENDEFEKTE.md), [Fensterzählung](COLLATZ_RUNDE42_FENSTERZAEHLUNG.md) und [Asymmetrie](COLLATZ_RUNDE42_ASYMMETRIE.md) erklären die weiteren Einschränkungen. Der [offene Kern](COLLATZ_RUNDE42_FEHLENDES_LEMMA.md) trennt endliche Wörter von unendlichen Hebungen.

## Nachweise und Grenzen

[Lean-Prüfung](COLLATZ_RUNDE42_LEAN_PRUEFUNG.md) · [Gegenproben](COLLATZ_RUNDE42_GEGENMODELLE.md) · [Literatur](COLLATZ_RUNDE42_LITERATURVERGLEICH.md) · [Rückkopplungen](COLLATZ_RUNDE42_RUECKKOPPLUNGEN.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_42.md).

Ausgangspunkt war main bei e9b929fb954896f55c0995929db41726c35da10f. Die Löschung des historischen Graphen blieb unangetastet. Eine explorative Suche bis Rückwärtslänge 25 wurde nach Herleitung der allgemeinen Sperre abgebrochen. Kein Schluss benutzt diese Suche. Eine verweigerte Prozessabfrage hatte keine Auswirkung auf die Nachweise. Der endgültige Commit und der Vergleich mit origin/main werden nach Erstellung des Archivs separat berichtet.
