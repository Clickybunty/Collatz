# Collatz · Runde 33 · Gemeinsame innere Zustände

**Ergebnis.** Es gibt strengere innere Projektionen mit überprüfbaren Einzelzeugen. Für das bekannte 200er-Wort scheitern alle vier vorgegebenen Anker an kurzen inneren Wegen ohne G03 und ohne exakte Suffixberechnung. Sie waren bereits durch 03 ausgeschlossen. Keiner der Versuche weist einen neuen Ausschluss gegenüber dem gesamten bisherigen Bestand nach. Die allgemeine Zyklusfrage und die Fluchtfrage bleiben offen.

## Was die neuen Tests unterscheiden

| Vergleich | Zeugen im schwächeren Modell | Widerspruch |
|---|---|---|
| Schnitt 40 | Exakte Einzelwege und 20 gemeinsame Zustandsbelegungen bei getrennten Fehlern | Gemeinsamer Fehler verlangt dieselbe Endklasse modulo 5. |
| Schnitt 134 | Bei Wegfall jeweils einer gerichteten Siebenerklasse existiert eine gemeinsame Lösung. | Beide Klassen zusammen verhindern die nötige Endgleichheit modulo 5. |
| Wege 25–30 und 40–47 | Jede Zeile hat ganzzahlige Lösungen, jedes Endtupel eine gemeinsame rationale Lösung. | Die zulässigen Klassen der Fehlersumme modulo 5 sind disjunkt. |
| Schnitt 77 | Es bleiben bei gemeinsamem Fehler zwei Gitterpunkte. Bei getrennten Fehlern ist positive Zunahme möglich. | Die beiden gemeinsamen Fehler −12 und −24 verletzen beide die positive Zunahme. |
| Zwei lange Einsenhälften | Beide Hälften exakt, gemeinsam mit getrennten Fehlern möglich | Der verschobene Schnittzustand muss ein zu großes Vielfaches von $6^r$ sein. |
| K4 | Bei durch fünf teilbarer H-Zahl besteht der Fünfertest immer. | Modulo 25 schränkt die Reihenfolge der Gruppen die gemeinsame Restklasse ein. |

## Stufen

* **1 und 2 erreicht.** Die konkreten Trennungen betreffen benannte Modelle. Die Eliminations- und Gitterregeln sind überwiegend Standardalgebra.
* **3 nicht nachgewiesen.** Keine Kandidatenliste mit vollständigem M0-Erfolg und anschließendem neuen Widerspruch. Bei fester Startzahl entscheidet ein unbeschränkter exakter Präfixtest bereits die Wortverträglichkeit.
* **4 und 5 für abgegrenzte Klassen erreicht.** K4 und die Siebenerfamilie, die lange Anstiegsfamilie mit wirkungslosem Fünferrest und die durch Höhen und Lage definierten Anstiegswörter. Die unendlichen Ankerprogressionen betreffen Paare aus Wort und Anker. Diese Klassen sind ausdrücklich von einem neuen Gesamtgewinn zu unterscheiden.
* **6 und 7 offen.** Keine vollständige Überdeckung, kein Ausschluss aller Fluchtbahnen.

## Dokumentenwegweiser

| Thema | Berichte |
|---|---|
| Verfahren | [Vergleichsmodelle und Regressionen](COLLATZ_RUNDE33_VERGLEICHSMODELLE.md) · [Synergien und Gegenzeugen](COLLATZ_RUNDE33_SYNERGIEN.md) |
| K1–K3 | [Fehlerprojektion](COLLATZ_RUNDE33_K1_FEHLERPROJEKTION.md) · [Innere Schnitte](COLLATZ_RUNDE33_K2_INNERE_SCHNITTE.md) · [Gittermatrix](COLLATZ_RUNDE33_K3_GITTERMATRIX.md) |
| Familien | [K4](COLLATZ_RUNDE33_K4_BLOCKFAMILIE.md) · [Affine Blockmethoden](COLLATZ_RUNDE33_AFFINE_BLOCKMETHODEN.md) · [Überdeckung und Anstiegsfamilie](COLLATZ_RUNDE33_UEBERDECKUNG.md) |
| Additive Frage | [Positive Zunahme im inneren Gitter](COLLATZ_RUNDE33_PLUS_EINS_GITTER.md) |
| Audit | [Bedingungskatalog](COLLATZ_RUNDE33_BEDINGUNGSKATALOG.md) · [Graph](COLLATZ_RUNDE33_ABHAENGIGKEITSGRAPH.md) · [Lean und Reproduktion](COLLATZ_RUNDE33_LEAN_PRUEFUNG.md) |
| Einordnung | [Rückkopplungen](COLLATZ_RUNDE33_RUECKKOPPLUNGEN.md) · [Publikationsreife](COLLATZ_RUNDE33_PAPER_STATUS.md) · [Fehlendes Lemma](COLLATZ_RUNDE33_FEHLENDES_LEMMA.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_33.md) |

Die Zahlenrechnungen sind in [pruefe_runde33.py](pruefe_runde33.py) und [witnesses.json](research/round33/witnesses.json) zugänglich. Der [Audit](audit_runde33.py) bestätigt 30 neue und insgesamt 462 eigene benannte Theoreme. Insbesondere cycle40 schließt die angegebene lokale Tiefenlage beim Minimum 4991 direkt im Projektmodell aus. Die Familienparameter und die allgemeine Überdeckungsfrage werden durch diesen Typ nicht quantifiziert.
