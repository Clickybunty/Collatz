# Runde 51 · Ergebnis für die Projektleitung

**Die allgemeine Frage bleibt offen.** Die stärkste dynamische Schranke ist die [relative Mindeststreuung](COLLATZ_RUNDE51_MINDESTSTREUUNG.md). Die überraschendste Rückmeldung zur Ausgangsidee ist der [vollständige Euler-Test](COLLATZ_RUNDE51_EXPONENTIELLE_ABWEICHUNG.md). Die [Klassifikation der Gegenmodelle](COLLATZ_RUNDE51_GEGENMODELLE.md) ist eine eigenständige endliche Aussage.

[Manuskript DE](manuscript51/Kern_DE.pdf) · [Manuscript EN](manuscript51/Kern_EN.pdf) · [Entscheidungsmatrix](COLLATZ_RUNDE51_ENTSCHEIDUNGSMATRIX.md) · [Reproduktion](tools51/REPRODUKTION.md) · [Beweisversuche](COLLATZ_RUNDE51_ALLGEMEINER_BEWEISVERSUCH.md)

## Die 40 Abschlussfragen

01. **Allgemeiner Zyklusausschluss.** Nein. Die gemeinsame Überdeckung für beliebige N,k fehlt.
02. **Unbeschränkte Bahnen.** Kein Ausschluss. Lineare Blockkomplexität erzwingt eine positive obere Exponentialrate.
03. **Collatz.** Offen. Beide vorigen Probleme sind zu lösen.
04. **Universeller positiver Transport.** Keine unabhängige Positivität. Es gibt bedingte Gitterlücken.
05. **W≥2.** Für W>0 bewiesen. Ohne diese Voraussetzung bleibt die Behauptung äquivalent zum Zyklusausschluss.
06. **Familien.** Für jedes l≥0 verbietet die zeitversetzte Kollision die beiden in BELEGUNGSDEFIZITE angegebenen Quellen in jedem relativen Abstand außer 17 modulo k. Dies ist ein Strukturverbot. Kein neuer absoluter Bereich von Periodenlängen.
07. **Unmögliche Tiefen.** b=1, falsche Parität modulo drei, Verletzung der 9/27-Bedingung, fehlende Tiefe, Höhe oder eine Kollision mit anderer Stelle. Die genauen Ungleichungen stehen in RUECKKEHRTIEFEN.
08. **Endpaar.** Es fixiert zwei Werte, das Restziel z, den Tiefenverbrauch und das affine Mittelbudget. Bei 47 scheitern die einzigen beiden Zweige getrennt.
09. **Adaptive Prüfung.** Bei 31 reduzieren fünf Rückwärtstiefen und ein Vorwärtsschritt 1995 Wörter auf 148. Zwei Gruppen enthalten das Ziel noch in ihrer Hülle.
10. **Innenlücken.** Bei 31 scheitern die beiden Gruppen um 3360845 mit dem Index m₄+m₅. Bei 167 fehlt das ganze offene Intervall (9931949,10201517).
11. **Schwellen.** 223 und 503 trennen den offenen Zeugen zu 31. Modulo fünf verwirft alle vier konkret untersuchten Produktmodelle.
12. **Transportzertifikate.** W≥8 bei gemeinsamer Summen- und Produkterhaltung und erwiesenem Defekt. Dazu kommen robuste Schnittpreise mit begrenzter Gegenlast.
13. **Belegungsdefizite.** Verschiedene Verschiebungen ergeben 665r≥Σe_s≥Σd_s und eine fraktional gepackte Variante.
14. **Gemeinsame Unvereinbarkeit.** Die zwei Niedriglisten erfüllen alle gleichen Verschiebungstests bis 25, kollidieren aber bei 20 und 3. Bei 31 reichen einzelne Teiltiefen nicht.
15. **Gerichtete Streuung.** Ja. Die Kantenformel liefert sogar den größeren Faktor (N−1)/(5(7N+1)).
16. **Quantitativer Gewinn.** Ab vier Millionen übersteigt V/(kμ²) den Wert 0,0397. Eine ganzzahlige Budgetprojektion wechselt das Vorzeichen, ihr Start steigt aber unabhängig direkt ab.
17. **Integrale.** Exakte Auswertung von Schwellen und Fehlflächen. Ein Mehrgewinn setzt engere zulässige Treppen voraus.
18. **Analytische Schranke.** Die strikte Kapazitätsformel in ZENTRALE_FORMEL verbindet die Fensterkorrelation mit Jensen.
19. **Gegenmodelle.** Zwei minimale Fünfermengen, vollständig bis k=9. Mit Wiederholungen gibt es 1860 Quellen mit gleichem Produkt und zwei gleichen Potenzsummen.
20. **Weitere Momente.** k−1 Potenzsummen und Produkt genügen bei gleicher Größe. Eine universelle feste Anzahl für Mengen bleibt offen.
21. **Alte Modelle.** X17 trennt Produkt und Reproduktion. X10 trennt zusätzlich die Summe und hat unter den vier Beispielen das kleinste W.
22. **Produktivste M01-Familie.** Nach Reichweite der bewiesenen Schranke die quadratische Streuungsanalyse in Kombination mit diskreter Dynamik. Kein gleichaufwendiger Vergleich aller 42 Familien.
23. **Stärkste Kombination.** Mehrere Zeitverschiebungen mit Cauchy und Jensen für allgemeine Bedingungen, Endpaare mit gemeinsamem Teiltiefenindex für endliche Lücken.
24. **Beenden.** Reine Umgewichtung vollständiger Tests und unkontrollierte Differenzen fast gleicher Logarithmen.
25. **Bestätigte Projektidee.** Das Euler-Moment erkennt jede Multiplizitätsänderung. Der feste Summand eins geht in die gerichtete Kantenlücke ein.
26. **Einschränkung.** D_e ist entlang der Dynamik nicht monoton. Die lokale Abweichung n−1 belegt keine globale Verlustsumme.
27. **Staubkorn.** Offen bleibt, ob irgendeine Abweichung auf jeder endlichen Menge >1 zwingend übrig bleibt.
28. **Zentrale Formel.** Ja, als notwendige Bedingung mit nachgewiesenen Lasten und Streuungskoeffizienten.
29. **Einzigartigkeit.** Die Eins bleibt einziger positiver U-Fixpunkt. Der neue Test erfasst auch Bild 1 eindeutig. Kein allgemeiner Periodenausschluss.
30. **Lean.** 14 neue Sätze einschließlich cycleSpread, jensen, sortedArea, cyclePrice, pair und split. Umfang in LEAN_PRUEFUNG.
31. **Nanoda.** Sämtliche 14 neuen Wurzeln mit Abhängigkeiten wurden angenommen. Die Negativkontrolle scheiterte erwartungsgemäß.
32. **Papier und Rechnung.** Fensterkoeffizient, Endgruppen-DP, gemischte Hall-Zeiten, Euler-Anwendung, Klassifikation, allgemeine Multimengenkonstruktion und Wachstumskonsequenz.
33. **Historische Pflichten.** Keine der drei vollständigen Entladungen E≥141, k≥79335, E≥358.
34. **Publikationspotenzial.** Zuerst Streuung und kleine Klassifikation, anschließend der Euler-Test als kurze Anwendung. Externe Begutachtung ausstehend.
35. **Überschneidungen.** Vallender, Rajba und Wąsowicz, Carr und O’Sullivan, Halbeisen und Hungerbühler, Hercher und die klassische Flusstheorie. Siehe LITERATURVERGLEICH.
36. **Kleinste Lücke.** Eine fehlende oder doppelt beanspruchte Bildstelle in jeder nichtleeren endlichen Menge >1. Keine bewiesene syntaktische Minimalität.
37. **Schwierigkeit.** Äquivalent zum Zyklusausschluss. Keine bewiesene Vereinfachung und keine geklärte Äquivalenz zum Fluchtproblem.
38. **Eigene nächste Richtung.** Optimiere nichtnegative Fenstergewichte gegen die simultanen Korrelationen und prüfe die Schranke an rationalen Schleifen.
39. **Strategie.** Erzeuge für die mechanische Teilklasse gemeinsame Niedriglisten und packe zeitversetzte Konflikte mit Kosten. Vergleiche mit dem direkten Hinweg und der bisherigen Ranghülle.
40. **Wichtigste Erkenntnis.** Die tatsächliche Kantenrelation erzwingt messbare Streuung über viele Zeitabstände. Selbst ein vollständiges einzelnes Moment liefert dagegen ohne dynamischen Zusatz keinen Widerspruch.
