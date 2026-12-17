# Runde 37 · Von der Produktlücke zum gemeinsamen Schnitt

**Beide Fassungen von M sind widerlegt. H wurde bis einschließlich k=50 endlich bestätigt. Der allgemeine Zyklusausschluss und der Ausschluss unbeschränkter Bahnen bleiben offen.**

Bei 29 überbrückt die Hülle zweier verschiedener Geschichten eine echte Lücke. Bei 46 erreicht bereits ein einziges Wortintervall das Ziel. Das wichtigste positive Ergebnis ist eine lokale Verbindung mit dem globalen Produkt. Das Streichen eines einzigen preiswidrigen Wertes macht zwei für sich mögliche Kanten gemeinsam unmöglich. Zu jeder der drei beteiligten Bedingungen gibt es einen Weglasszeugen.

## Ergebnisse

* [Gegenbelege](COLLATZ_RUNDE37_GEGENBELEG_M.md), [M1](COLLATZ_RUNDE37_M1_GEDAECHTNIS.md), [M2](COLLATZ_RUNDE37_M2_PRODUKTSCHNITT.md) und [M3](COLLATZ_RUNDE37_M3_TIEFENBINDUNG.md) trennen Endklassenspeicher, Restprodukte und tatsächliche Zwischenwerte.
* [Gitterweiten](COLLATZ_RUNDE37_GITTERWEITEN.md) erklären die zusätzliche Verdopplung bei 81007 mit erreichbarer Null. [Gegenmodelle](COLLATZ_RUNDE37_GEGENMODELLE.md) und [Rückkopplungen](COLLATZ_RUNDE37_RUECKKOPPLUNGEN.md) zeigen die minimalen Gruppen.
* [M4](COLLATZ_RUNDE37_M4_HEBUNG.md), [M5](COLLATZ_RUNDE37_M5_SPRUNGZERTIFIKAT.md) und [Überdeckung](COLLATZ_RUNDE37_MUSTERUEBERDECKUNG.md) geben Familien, ein Sprungkriterium und eine Grenze für endliche Automaten.
* [H](COLLATZ_RUNDE37_HYPOTHESE_H.md) dokumentiert die 595 Eingaben, den Pilot und seine Zählweise. [Lean-Prüfung](COLLATZ_RUNDE37_LEAN_PRUEFUNG.md) dokumentiert die 33 neuen Theoreme und die verbleibenden Schnittstellen.
* [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_37.md) und [fehlendes Lemma](COLLATZ_RUNDE37_FEHLENDES_LEMMA.md) beschreiben die nächste Entscheidung.

## Reproduktion

Im Repository mit Python 3 und aktivierten Assertions in dieser Reihenfolge ausführen.

~~~text
python -B pruefe_h36.py
python -B memory37.py
python -B pilot37.py
python -B rest37.py
python -B verify37.py
python -B audit_runde37.py
~~~

Die Programme schreiben ihre Daten nach [research/round37](research/round37), Laufzeit und Speicherwerte verändern sich. Für das formale Inventar zuerst die Schritte im Lean-Bericht ausführen. Die übernommene Dynamik und Gitterarithmetik stammen aus dynamik_runde36.py, anker_runde36.py und elimination_runde36.py. Die unabhängige Kontrolle verify37.py importiert keines dieser Module. Die direkte exakte Fortsetzung bleibt im Messbereich billiger. Die lokale Aussage erklärt, welche Teilbedingungen bereits ausreichen.
