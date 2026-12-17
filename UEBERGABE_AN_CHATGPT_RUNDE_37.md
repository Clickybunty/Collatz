# Übergabe an Stevan Menicanin und ChatGPT · Runde 37

[Abschluss](COLLATZ_RUNDE37_ABSCHLUSS.md) · [Daten](research/round37) · [Formaler Status](COLLATZ_RUNDE37_LEAN_PRUEFUNG.md)

1. **M.** Die Endklassenfassung scheitert am Paar bei 29. Die Einzelwortfassung und die reine Vereinigung der Wortintervalle scheitern zusätzlich bei 46. [Beide Belege](COLLATZ_RUNDE37_GEGENBELEG_M.md) sind in Lean geprüft.
2. **Ersatz.** Disjunkte Komponenten pro kompatibler Fortsetzung erhalten und rückwärts durch das Restprodukt dividieren. Bei Einzelintervalltreffern gemeinsame Werte und notwendige Fehlergleichungen erhalten.
3. **Vorgeschichte.** Bei 29 reichen genau neun Schlusssymbole zur terminalen Seitentrennung. Bei 46 reicht dafür selbst das vollständige Wort nicht. Eine asymptotische Untergrenze für Familien mit strikt getrennten Einzelintervallen fehlt.
4. **M3.** Die beiden Geschichten bei 103 scheitern an 1619 gegen 1607. Bei 46 wurden 594 Rückwärtszweige durch den Gleichheitstest verworfen. In zwei [minimalen Fällen](COLLATZ_RUNDE37_GEGENMODELLE.md) braucht der gewählte lokale Ausschluss zusätzlich einen globalen Preis. Eine Streichung bei 1055 genügt in Zeile 21.
5. **Familien.** 19+32m unterschreitet nach den U-Tiefen 1,3 das Minimum. Die [Blockformel](COLLATZ_RUNDE37_M4_HEBUNG.md) erweitert das auf unbeschränkt viele Lauflängen.
6. **12, 24, 48.** Die 12 misst einen Schnittabstand. Bei 66943 fehlen durch Phase und Spanne die Null, ±24 sind erreichbar. Bei 81007 erzwingen die Grenzen einen 48er-Schritt, die Null bleibt möglich.
7. **Natürliche Realisierung.** Unendlich viele Sprünge der kleinsten positiven Vertreter schließen jeden entsprechenden Zweig aus. Unbeschränktes $2^{r+b}/3^b$ bei r folgenden Einsen nach b bisherigen Einsen genügt. Periodische Zusatzzyklen werden dadurch nicht allgemein ausgeschlossen.
8. **H.** [Endlich bis 50](COLLATZ_RUNDE37_HYPOTHESE_H.md) ohne offenen Restfall. Unter den 124 neuen Eingaben blieben bei 46 genau 33 vollständige Wörter zur Abschnittsprüfung. Es genügten zehn Einzel-, acht Zweier- und 15 Dreierwidersprüche. Die 33 Zertifikate wurden unabhängig mit 3386 Tupeln geprüft. Kein Gegenmodell zu H.
9. **Lean.** 568 benannte Sätze, 33 neu. Darunter beide Widerlegungen, die konkreten Produktschnitte, die H-Tabelle bei 29, ein direkter Cycle-Ausschluss bei 29 und die Naht 25727 bis Cycle. Die allgemeine Korrektheitsbrücke von der H-Definition zur Tabellenrekursion liegt in Textform vor. Der gesamte Pilot ist nicht formalisiert.
10. **Gegenmodelle.** Hüllen können selbst perfekte Seitentrennung zerstören. Eine freie Einzelwortbox kann die Null vortäuschen. Die Sprache aller minimumstreuen T-Präfixe ist nicht regulär. Dies betrifft nicht automatisch die strengere Zyklussprache.
11. **Lücke.** Es fehlt eine Überdeckung für jede Wortlänge, die gemeinsame Zustände, Restpreise und offene Bindungen erhält. Für unbeschränkte Bahnen ist eine eigene zweigweise Sprungerzwingung nötig.
12. **Runde 38.** [Gemeinsame Reservierung](COLLATZ_RUNDE37_FEHLENDES_LEMMA.md) ganzer lokal erfüllbarer Wege gegen das Außenprodukt testen. Das erste Ziel ist ein zusätzlicher Ausschluss bei bestandenen Einzelreservierungen.
