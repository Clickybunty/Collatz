# Runde 36 · Diskrete Phasen und verkettete Fenster

**Erreicht wurden zwei starke Nahtkonflikte, eine vollständige Lean-Anwendung auf 66943 und eine endliche Überdeckung bis Wortlänge 41. Der allgemeine Zyklusausschluss bleibt offen.**

1. [K1](COLLATZ_RUNDE36_K1_PHASE.md) erklärt die fehlende Null durch eine erzwungene Differenzklasse. [K2](COLLATZ_RUNDE36_K2_ELIMINATION.md) liefert eine allgemeine Elimination mit unabhängig geprüfter minimaler Anzahl ganzer Indexintervalle.
2. [K3](COLLATZ_RUNDE36_K3_ABBRUCHKRITERIUM.md) begrenzt die Suche. [K4](COLLATZ_RUNDE36_K4_RANDKONFLIKTE.md) findet für 25727 und 25535 disjunkte Z bei überlappenden P-Hüllen. [K5](COLLATZ_RUNDE36_K5_VERKETTUNG.md) zeigt den Verlust gemeinsamer Information über drei Fenster.
3. [K6](COLLATZ_RUNDE36_K6_GLOBALE_KAPAZITAET.md) eliminiert alle 392 Nahtwerte der vier Hauptfälle durch den reinen Produkttest. Die [gemeinsame Verschiebung K7](COLLATZ_RUNDE36_K7_TRANSFER.md) überträgt beide starken Muster, zugleich scheitern die Familien am Produktbudget.
4. [H](COLLATZ_RUNDE36_HYPOTHESE_H.md) wurde bis 41 durch zwei Programme bestätigt. Der [formale Satz](COLLATZ_RUNDE36_LEAN_PRUEFUNG.md) ist eine bedingte Implikation. Die [Asymmetrie](COLLATZ_RUNDE36_ASYMMETRIE.md) allein reicht nicht aus.

[Versuchsplan](COLLATZ_RUNDE36_PROTOKOLL.md) · [Gegenmodelle](COLLATZ_RUNDE36_GEGENMODELLE.md) · [Rückkopplungen](COLLATZ_RUNDE36_RUECKKOPPLUNGEN.md) · [Nächstes Lemma](COLLATZ_RUNDE36_FEHLENDES_LEMMA.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_36.md)

## Reproduktion

Python 3.13, Standardbibliothek und Projektmodule. Ab Repository-Wurzel ohne Optimierungsflag. Reine Nachprüfung des [Datenbestands](research/round36) nach dem Lean-Build und den in der Lean-Prüfung beschriebenen Scans

~~~powershell
python -B pruefe_runde35.py
python -B pruefe_runde36.py
python -B pruefe_kernel36.py
python -B schnitt_runde36.py
python -B pruefe_h36.py
python -B -X utf8 audit_runde36.py
~~~

Zur erneuten Erzeugung aus dem versionierten Stand schreiben die folgenden Programme in research/round36. Die beiden symmetrischen Zusatzsuchen dauern wesentlich länger als die unabhängige Zertifikatsprüfung. Die Reihenfolge verwendet die bereits hinterlegte vollständige Komposition joinstest für die nachträgliche Ergänzung von 25535.

~~~powershell
python -B naht_runde36.py
python -B -c "from naht_runde36 import stronger; stronger(14); stronger(20)"
python -B stark_runde36.py
python -B kette_runde36.py
python -B elimination_runde36.py
python -B kapazitaet_runde36.py
python -B pruefe_runde36.py --save
python -B schnitt_runde36.py --save
python -B deckung_runde36.py
python -B anker_runde36.py
python -B dynamik_runde36.py
python -B -X utf8 audit_runde36.py --save
~~~

Ohne bestehenden Ordner zuerst die Suchskripte bis einschließlich kapazitaet ausführen und die beiden Prüfer mit --save starten. Danach ab stark_runde36.py wiederholen, damit der nachträgliche Treffer und alle abhängigen Protokolle enthalten sind. Die beiden ersten H-Suchen sind historische Kontrollläufe mit Zählgrenzen. Maßgeblich sind dynamik und pruefe_h36.
