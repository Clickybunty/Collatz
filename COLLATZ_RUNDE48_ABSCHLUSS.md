# Runde 48 · Wissenschaftliche Entscheidungsmatrix

Stevan Menicanin · 22. Dezember 2026 · [Auftrag](COLLATZ_RUNDE48_FORSCHUNGSAUFTRAG.md) · [Prüfbericht](COLLATZ_RUNDE48_LEAN_PRUEFUNG.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_48.md)

**Der allgemeine Ausschluss zusätzlicher positiver Collatz-Zyklen bleibt offen.** Die Runde liefert eine scharfe Injektivitätsgrenze mit Mindesthöhe, direkt am Zyklus bewiesene Defizit- und Hochlaufregeln sowie eine quantitative Verbesserung des gemeinsamen Phasenpreises. Ein fester lokaler Prüfbereich allein kann die volle Gleichzeitigkeit verfehlen.

## Belegung und Injektivität

1. **Defizitregel bewiesen?** Ja. [P2](COLLATZ_RUNDE48_BELEGUNGSDEFIZIT.md) und Occupy48.deficit zeigen $665r\ge\sum_s d_s$ für korrekt überdeckende Listen und zertifizierte Fensterzeugen. Keine Hypothese eines positiven Defizits.
2. **Positives Defizit?** Bedingt ja. Bei $2^{13}\mid N+1$ fällt die niedrige Wahl an Position 12 aus, wenn die Schritte vom Minimum mitgeführt werden. Für alle Minima offen.
3. **r=0 allgemein ausgeschlossen?** Nein. Unter anderem für die obige Ankerklasse und bestimmte Hochlaufprofile ausgeschlossen.
4. **Allgemeine Untergrenze?** [P15](COLLATZ_RUNDE48_ERZWUNGENE_ERWEITERUNG.md) liefert zusätzlich $r\ge\max(0,\lceil(u-27g)/29\rceil,\lceil(u-15g-12c)/17\rceil)$ mit g Hochlaufanfängen. Die absolute Untergrenze bleibt null. Keine positive allgemeine Dichte.
5. **Einwand zur Injektivität?** Richtig. [P3](COLLATZ_RUNDE48_INJEKTIVITAET.md) beweist $y\ge4x+1$ bei gleichem ungeradem Nachfolger und $x<y$.
6. **Größte einheitliche Tiefe?** Genau 20 auf offenen Wegen mit $N\ge4000000$, Start im 21/20-Band und allen Zwischenwerten einschließlich Ziel mindestens N. Der Beweis enthält eine endliche, doppelt kontrollierte Rechnung. Ohne erhöhte virtuelle Treffer mindestens 21. Auf dem Zyklus selbst jede Tiefe.
7. **Erste mögliche Vereinigung?** Ohne Boden bereits bei zwei. Mit Boden bei 21, etwa 1927118587 und 1927118591 bei $N=1840000003$ mit Ziel 2346739771. [P4](COLLATZ_RUNDE48_MEHRSTUFIGE_NACHFOLGER.md) klassifiziert die drei Präfixpaare.
8. **Gewinn der Bilder?** Keine freie Zusatzwirkung bis 20. Bei 21 scheitern vorher getrennte Singletonlisten. Jedes derartige Paar verlangt beim größeren Start die erhöhte Stufe sechs nach 17 Schritten. Für vollständig verknüpfte Wege greift bereits die alte Vorgängerbedingung.
9. **Hall?** Exakt für freie Verschiedenheit, nicht für die zeitliche Schließung. Bei deterministischen Vorwärtsbildern dominiert die tiefste gleichzeitige Prüfung. [P6](COLLATZ_RUNDE48_HALL_VERFAHREN.md) behandelt Kosten, Reservierung und Minimalbeispiele.

## Übergänge und Geometrie

10. **Welche Defekte?** Unter den überlappenden Masken $P|aF, Pa|F$ sind alle Nichtvielfachen von $2^{a+S_F+1}3^{|P|+1}$ unmöglich. Die vier Fälle stehen in [P7](COLLATZ_RUNDE48_KANTENDEFEKTE.md).
11. **Welche Kanten?** Jede Kante mit ausschließlich null im geschnittenen Defektgitter. Mit globaler Höhenhülle genügen bereits je $\lfloor k/4\rfloor$ Maskenschritte für alle Kanten bei $k\ge7621$, siehe [Größenbeweis](COLLATZ_RUNDE48_MASKENREICHWEITE.md) mit Matveev. Das ist eine Schließungsregel.
12. **Tragfähige Geometrie?** Das logarithmische Raster begrenzt die billigsten Hochlaufanfänge auf höchstens 33 pro 665 Quellen. Auch die exakte Phase ist auf ungeraden ganzen Höhen injektiv.
13. **Darstellungsbedingt?** Blüten, Spiralwindung, Goldwinkel und radiale Formen hängen von der Zeichenvorschrift ab. [P8 und P11](COLLATZ_RUNDE48_GEOMETRISCHE_STRUKTUREN.md) trennen sie vom arithmetischen Urbildast.
14. **Unbelegbare Phasen?** Ja für einzelne Stufen und Zweige. Die [Ankerklasse](COLLATZ_RUNDE48_PHASENVERSCHIEBUNG.md) verlangt einen virtuellen Treffer, für den kein niedriger Repräsentant entlang des festen Weges möglich ist. Kein allgemeiner Nachweis einer auf sämtlichen Stufen leeren Position.
15. **Phasen und Defizit?** Gerichtet transportierte Phasenintervalle schneiden die offenen Masken. Jede fehlende niedrige Option belastet r bei vorausgesetztem virtuellen Treffer. Zusatzfenster 53 und 306 haben 3–4 beziehungsweise 21–22 Treffer. [P10](COLLATZ_RUNDE48_PHASEN665.md).
16. **Quantitative Wiederholungs- und Vielfaltsgrenze?** Ja. Für alle t gilt $tk-\sum_w(t-p_w)_+C_w\le b(A-k)$ bei Überschusskosten $p_w=S(w)-b$ und sicheren Kapazitäten. [P12](COLLATZ_RUNDE48_MUSTERVIELFALT.md) zeigt den Zusammenhang zur billigsten zulässigen Auswahl. Kein universeller Konflikt.

## Gegenmodelle, Kosten und Ausschluss

17. **Welche Vergleichsmodelle fallen?** I–III verletzen ganzzahlige Abstände erstmals bei 9, 9 und 8. Bei Länge 20 wurden 68752400, 68689113 und 23773460 Konflikte reproduziert. Modell IV scheitert an J06. [P13](COLLATZ_RUNDE48_GEGENMODELLE.md).
18. **Zusätzliche Modelle?** Der rationale Fünferumlauf zum Wort 11123 besteht alle untersuchten reinen Paar- und M02-Abstände über sämtliche Wortlängen. Die [lokale Gegenfamilie](COLLATZ_RUNDE48_LOKALE_GRENZE.md) besteht simultane feste Bildtests mit r=0, aber die Produktgleichheit scheitert.
19. **Zusätzliche Q-Grenze?** [P14](COLLATZ_RUNDE48_KOMPENSATIONSVERLUST.md) liefert $87Q\ge30(k-P_b)/(b+1)-33k/665$ für $b\ge1$. Zusammen mit den bisherigen Untergrenzen und den Bildpreisen das Maximum verwenden.
20. **Allgemeine Kapazitätsunvereinbarkeit?** Offen. Die für wachsende Höhen garantierte Last ist nicht einheitlich groß genug.
21. **Erzwungene Erweiterung?** Kein allgemeiner Beweis. Dass jede endliche nichtleere Menge ungerader Werte über eins unter U verlassen werden muss, ist bereits äquivalent zum Zyklusausschluss.
22. **Asymmetrie?** [P16](COLLATZ_RUNDE48_ASYMMETRIE.md) bestätigt die lokalen strikten Identitäten. Die akkumulative Skalierung ändert die Randwerte. Die rationale Kompensation ist möglich.
23. **Verworfen?** Zusätzlicher Gewinn durch bloßes Verschieben identischer Wörter, unabhängige Addition mehrerer Vorwärtsbildtests, universelle Erkennung durch reine Mindestabstände und monotones Wachstum von Q innerhalb einer Schale.
24. **Echter Zusatzgewinn?** Die durchgehende analytische Schwelle des Vergleichspaars fällt von 1006345722 auf 1005841384. Bei 1006100003 reicht der neue Preis auch gegen die frühere exakte Fensterlast. Die separate R47-Abdeckung hatte die Region schon entschieden. Kein neuer absoluter Periodenrekord.
25. **Erstmals ausgeschlossene unendliche Familien?** Explizit ausgeschlossen sind die Kombination r=0 mit $2^{13}\mid N+1$, die beiden verletzenden Hochlaufprofile und die gemeinsame zyklische Wahl der P4-Paare. Das sind unbeschränkte Parameterklassen. Eine erstmals gegenüber sämtlichen älteren Methoden ausgeschlossene Familie vollständiger Zykluskandidaten ist nicht belegt.
26. **Eigene Ansätze?** Doppelte Offsetzählung und 17er-Stufennachweis, feste lokale Gegenfamilie, phasenbeschränkte Kosten, Hochlaufzerlegung an virtuellen Grenzen und adaptive Reichweite.

## Formale Reichweite und nächste Frage

27. **Lean?** 26 neue Sätze in Band48, Occupy48, Edge48, Load48 und Gaps48. [Prüfbericht](COLLATZ_RUNDE48_LEAN_PRUEFUNG.md) nennt die exakten Grenzen. Insbesondere keine vollständige Lean-Erschöpfung für 20/21 und keine unbedingte neue Formalisierung von 141, 79335 und 358.
28. **Nanoda?** Alle 26 neuen Wurzeln samt Abhängigkeiten akzeptiert. Negativkontrolle ohne propext abgelehnt. Projektweit 929 öffentliche und 20 private Theoreme auf Axiome geprüft.
29. **Publikationswert?** Am klarsten abgegrenzt sind die scharfe Tiefe 20/21 mit Stufencharakterisierung und die Gegenfamilie für feste Reichweiten. Die phasenbasierte Kostenrechnung ist ein weiterer Kandidat. [Internationaler Abgleich](COLLATZ_RUNDE48_NEUHEITSPRUEFUNG.md). Priorität ungeklärt.
30. **Allgemeiner Beweis gelungen?** Nein.
31. **Fehlendes Lemma?** [Präzise Formulierung](COLLATZ_RUNDE48_FEHLENDES_LEMMA.md). Unter den dort angegebenen offenen Masken, stufenkonsistenten Wegen und der globalen Korrekturhülle müsste jede Belegung die strikte Kapazitätsobergrenze erreichen oder überschreiten. Die stärkere lokale Verhältnisauflage erzwingt bereits die Originalkanten.
32. **Nächste Richtung?** Die globale Korrektur zwischen den Stufen verteilen und den Preis an variablen, höhenabhängigen Maskenlängen prüfen. Zuerst eine Scheinbelegung mit korrektem globalem Budget suchen oder die erzwungene Identifikation beweisen. Weitere freie Bildzählungen im bereits injektiven Bereich haben geringe Priorität.
