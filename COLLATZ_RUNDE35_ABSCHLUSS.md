# Runde 35 · Wo Kompensation scheitert

**Ein allgemeiner Nichtnullsatz bleibt offen.** Die gleichgerichtete lokale Abweichung ist exakt positiv. Bei einer Rückkehr ändert sich jedoch die Normierung. Das neue Ergebnis betrifft die gemeinsame Belegung endlicher Zustandslisten.

* [V1](COLLATZ_RUNDE35_V1_GRENZEN.md) schärft die hinreichende Schwelle für einen alten Nullweg. [V2](COLLATZ_RUNDE35_V2_VERANKERUNG.md) bindet beide Endstücke ein. [V7](COLLATZ_RUNDE35_V7_FENSTER.md) trennt damit für h=14 und 20 in beiden L4-Varianten trotz altem Nullweg.
* [V3](COLLATZ_RUNDE35_V3_MINDESTMASSEN.md) gibt Rang- und logarithmische Mindestmassen. Die [globalen Optima V4](COLLATZ_RUNDE35_V4_KOMPENSATION.md) trennen keines der sieben ausgewählten Wörter. Die [gemeinsame Teilbilanz V5](COLLATZ_RUNDE35_V5_TEILBILANZEN.md) trennt drei trotz positiver Vergleichskette, darunter eine echte diskrete Lücke bei N=66943.
* [Staubkorn](COLLATZ_RUNDE35_STAUBKORN.md) und [V6](COLLATZ_RUNDE35_V6_OPERATOR.md) unterscheiden lokale Positivität, Skalierung und Schließung. [Überdeckung](COLLATZ_RUNDE35_UEBERDECKUNG.md) und [Streifentransfer](COLLATZ_RUNDE35_STREIFENTRANSFER.md) liefern unbeschränkt wachsende Vergleichsfamilien. [Ausweichbedingungen](COLLATZ_RUNDE35_AUSWEICHBEDINGUNGEN.md) bleiben offen.

## Reproduktion ab Repository-Wurzel

[Versuchsplan und Nachtests](COLLATZ_RUNDE35_PROTOKOLL.md) · [Daten](research/round35) · [Rückkopplungen](COLLATZ_RUNDE35_RUECKKOPPLUNGEN.md)

~~~powershell
python -B pruefe_runde34.py
python -B familie_runde34.py
python -B suche_runde35.py
python -B suche_runde35.py --plus
python -B suche_runde35.py --chain
python -B kapazitaet_runde35.py
python -B kapazitaet_runde35.py --chain
python -B kapazitaet_runde35.py --link
python -B modelle_runde35.py
python -B pruefe_runde35.py
python -B streifen_runde35.py
python -B -X utf8 audit_runde35.py
~~~

Die sechs Suchläufe schreiben die Treffer neu. Bei Wiederholung blieben die SHA-256-Werte der JSON-Dateien gleich. Zur reinen Nachprüfung diese sechs Zeilen weglassen. Python ohne Optimierung ausführen, da die Prüfer Assertions verwenden. Die 16 gespeicherten Suchergebnisse enthalten auch Vorstufen und Wiederholungen. Der [Audit](COLLATZ_RUNDE35_AUDIT.md) und die [Lean-Prüfung](COLLATZ_RUNDE35_LEAN_PRUEFUNG.md) trennen die 29 neuen formalen Aussagen von numerischen und handschriftlich begründeten Schritten.

[Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_35.md) · [Nächstes Lemma](COLLATZ_RUNDE35_FEHLENDES_LEMMA.md)
