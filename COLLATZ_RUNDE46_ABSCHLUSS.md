# Runde 46 · Was eine geschlossene Periode leisten müsste

Projektleitung Stevan Menicanin · KI-gestützte mathematische Untersuchung · keine externe Begutachtung

**Der allgemeine Ausschluss zusätzlicher positiver Collatz-Zyklen bleibt offen.** Bewiesen ist eine strikte Einschränkung der Besuche im Band [N,21N/20]. Für jeden hypothetischen primitiven Zusatzzyklus mit ungeradem Minimum N, k ungeraden Quellen, Halbierungssumme A und m Bandquellen gilt

    E = 8k − 5A − m > 0.

Der entscheidende Schritt ist eine Aussage über vier Einheiten der ganzzahligen Größe 8d−5S. Zwischen zwei Bandwerten erzwingen sie 53 ungerade Schritte und 84 Halbierungen. Der Endwert übersteigt den Anfangswert. Wären alle Übergänge elementar, läge vier Besuche nach dem größten Bandwert ein noch größerer Bandwert. Genau hier funktioniert die vorgeschlagene erzwungene Erweiterung. Eine längere Lücke unterbricht das Argument.

[Beweis und quantitative Fortsetzung](COLLATZ_RUNDE46_NIEDRIGBAND.md) · [Vierertest](COLLATZ_RUNDE46_12_17_STRUKTUREN.md) · [Endliche Mengen](COLLATZ_RUNDE46_STRUKTURELLER_FEHLBESTAND.md) · [Prüfung](COLLATZ_RUNDE46_LEAN_PRUEFUNG.md)

## Antworten an die Projektleitung

1. **Restpfade.** Offen sind nur Kandidaten mit nicht elementaren Lücken, ausreichendem E, passenden Masken, Höhen und Kompensationswerten. Kein solcher vollständiger Zusatzzyklus ist nachgewiesen.
2. **Im Projekt neu ausgeschlossen.** Der gesamte elementare Umlauf und jeder Lauf ab 22 elementaren Abständen. Eine internationale Erstfeststellung ist ungeklärt.
3. **Unendliche Familien.** Diese Verbote gelten unabhängig von k. Hinzu kommen zu dicht belegte Höhenfenster, unzulässige Tiefen und im K2-Zweig die Wortfamilie mit n≡60 mod 81 und anfänglichen Einsen vor Tiefe zwei.
4. **E=0.** Vollständig ausgeschlossen, auch über die Periodennaht.
5. **Untergrenze.** E/k>20863/4625740, E≥35 aus der eigenen kleinen Prüfung, E≥141 mit Runde 41. Für die absolute Grenze ist keine obere Periodenlänge angenommen.
6. **Letzte Tiefe.** Sie kostet lokales Budget, höchstens 7p+10q+1. Die Werte 8 und 11 sind in offenen Segmenten erreichbar.
7. **Beidseitige Realisierung.** Lokal ja. Globale Gleichheit am selben N und vollständigen Wort ist offen.
8. **Konflikt.** Vier elementare Abstände, Bandbindung und Nichtanstieg vom Maximum sind zusammen unmöglich. Die Neunzehnerprüfung verschärft dies für offene Läufe.
9. **Redundanz.** Vollständige affine Schnittfehler sind skalierte Schließungsfehler. Die Tiefengrenze allein wird für den Beweis gegen E=0 nicht benötigt.
10. **Asymmetrie.** Das neue fallende Potential aus vier Bandwerten benötigt die Abstandsbedingungen. Die alte Normierung allein kehrt nicht zurück.
11. **Kompensation.** Für verletzte Kapazitätsgrenzen ausgeschlossen. Für sämtliche Wörter fehlt die Trennung.
12. **k+1.** Für den elementaren Fall und bei nachgewiesenem Belegungsdefizit ja. Kein solcher Schluss für jeden Kandidaten.
13. **Jede endliche Menge.** Offen. Die universelle Aussage ist zum Zyklusausschluss äquivalent.
14. **Unabhängig von der Länge.** Ja für die beschriebenen Familien und den bedingten Randsatz. Kein universeller Ausschluss.
15. **Lean.** cycleBudget, extension, Produkt- und Kegelrechnung sowie no22 und depth mit ihren angegebenen Voraussetzungen. Die stärkeren numerischen Grenzen sind gesonderte Papier- und Rechenergebnisse.
16. **Nanoda.** Alle 17 neuen Satzwurzeln samt Abhängigkeiten wurden akzeptiert. Die Negativkontrolle scheiterte wie vorgesehen.
17. **Publikationswert.** Prüfenswert sind der formale Vierer- und Neunzehnerkonflikt sowie der quantitative Rand. Das 665er-Phasenprinzip hat Vorarbeiten. Siehe [Literaturabgleich](COLLATZ_RUNDE46_NEUHEITSPRUEFUNG.md).
18. **Weitere Ansätze.** Gleitende Bandpotentiale, Wegenden als Ressource, rationale Phasenränge und gemeinsame Rückwärtsmasken bei fast maximaler Tiefe.
19. **Allgemeines Ziel.** Weder der allgemeine Zyklusausschluss noch der Ausschluss unbeschränkter Bahnen ist gelungen.
20. **Fehlendes Lemma.** Bei den in [FEHLENDES_LEMMA](COLLATZ_RUNDE46_FEHLENDES_LEMMA.md) präzisierten rotierten Wörtern müsste D∤B gelten. Die volle Maskenprüfung am abgerundeten Fixpunkt enthält schon die Schließungsfrage.

## Soll-Ist-Abgleich

P0–P1 sind in RESTPFADE und RESTKLASSEN behandelt. P2–P4 liefern den Hauptsatz, Laufgrenzen und offene Tiefenzeugen. P5–P6 ergeben exakte Schnittbedingungen und zwei endliche Obergraphen. P7–P9 prüfen Normierungen und Kapazitäten. P10–P13 liefern bedingte Erweiterung, Weglassproben, Teilpotential und positive Überschussgrenzen. Die allgemeine Konfliktsuche bleibt ergebnisoffen. Es gibt keine vollständige Klassifikation aller unbeschränkt langen Wörter, keine erschöpfende Minimierung des historischen Katalogs und keine Lean-Deckung aller Papierzusätze. Die Grenzen sind im [Prüfbericht](COLLATZ_RUNDE46_WIDERLEGUNGSPRUEFUNG.md) festgehalten. Kein bestehendes Veröffentlichungspaket wurde bearbeitet.
