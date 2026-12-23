# S01 · Ein einziger Teilbarkeitstest genügt

**Bewiesen ist die Reduktion. Der allgemeine Zyklusausschluss bleibt offen.**

Für jedes nichtleere Wort positiver Tiefen setze D=2^A−3^k und B gleich dem gewichteten Präfixzähler. Ein zusätzlicher positiver Zyklus existiert genau dann, wenn wenigstens ein solches Wort D>0, D∣B und B>D erfüllt. Die Teilbarkeit an einer Markierung genügt, weil sich der ggT bei Rotation nicht ändert. Die ungeraden Ziele sichern jede einzelne Zweierbewertung. Der gekürzte Nenner q ist entweder eins oder mindestens fünf.

Der [Äquivalenzbeweis](COLLATZ_S01_AEQUIVALENZBEWEIS.md) schließt Wiederholungen und die klassische Abbildung ein. Die [Quellenprüfung](COLLATZ_S01_LITERATURVERGLEICH.md) ordnet die Reduktion der bestehenden Forschung zu. Insbesondere waren Rotation und Nenner bereits vor S01 bekannt.

## Was die Untersuchung darüber hinaus ergibt

* Bei primitiven Umläufen mit kontrahierender Blockzerlegung erzwingt ein Lauf aus h gleichen Blöcken mit Tiefensumme A₀ pro Block und gekürztem Blockfixpunkt c/b die Schranke q b R≥2·2^(hA₀). R ist die Spannweite der Blockfixpunkte. [Beweis und Grenze](COLLATZ_S01_FEHLENDES_LEMMA.md).
* Für (1,1,3)^m gefolgt von (2) gilt für jedes m≥1 exakt g=7 bei m≡3 modulo sechs und sonst g=1. Ein unendlicher Teil dieser Familie erlaubt keine gleichsummige Zerlegung mit Wiederholung. [Vergleich mit Runde 28](COLLATZ_S01_GEMEINSAME_UNVEREINBARKEIT.md).
* Bei einem Schnitt X,Y ist D(X)B(Y)−D(Y)B(X) genau die Differenz der Rotationszähler. Ein Schnitt nach einer Eins erfasst bereits den vollen ggT mit D. Weitere Kongruenzen allein lösen das Problem nicht. Die [großen Kontrollen](COLLATZ_S01_KONTROLLRECHNUNGEN.md) widerlegen eine universelle kleine Abstandsschranke für den rationalen Kandidatenraum.
* Die absolute Restgröße kann eins erreichen. Der relative Rest hat selbst unter primitiven Kandidaten Infimum null. [Gegenmodelle](COLLATZ_S01_GEGENMODELLE.md).

## Was offen bleibt

Für primitive Wörter mit sämtlichen Bᵢ>D>0 fehlt ein Beweis, dass wenigstens eine Primzahlbewertung von B kleiner als die entsprechende Bewertung von D ist. Eine rein kontrahierende Zerlegung ist nicht immer möglich. Eine universelle positive relative Lücke ist widerlegt. Auch ein Beweis der absoluten Restbedingung würde die Möglichkeit unbeschränkter Bahnen offenlassen.

[Lean](COLLATZ_S01_LEAN_PRUEFUNG.md) und [Nanoda](COLLATZ_S01_NANODA_PRUEFUNG.md) sichern die dort bezeichneten Aussagen. Die stärkere Blockschranke ist auf Papier bewiesen. Die [Transfermatrix](s01/transfer.csv) erschließt den historischen Katalog teilweise regelbasiert. Die ausstehende Einzelrevision der Frühfassungen und aller Modellvarianten bleibt abgegrenzt.

[Kernmanuskript](s01/DE.pdf) · [English manuscript](s01/EN.pdf) · [40 Antworten](COLLATZ_S01_ENTSCHEIDUNGSFRAGEN.md) · [Reproduktion](s01/REPRODUKTION.md)
