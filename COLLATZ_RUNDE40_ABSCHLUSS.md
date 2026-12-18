# Runde 40 · Welcher Abstand bleibt nach einem Umlauf?

Projektleitung Stevan Menicanin · 18. Dezember 2026

**Der allgemeine Zyklusausschluss bleibt offen.** Jeder lokale Fehlbetrag bleibt im Vergleich mit fortgesetzter Vervierfachung positiv. Die feste Startmarke und der fortgesetzte Idealwert entfernen sich aber ebenfalls voneinander. Exakte Gleichheit an der Startmarke verlangt die Gleichheit zweier positiver Größen. Diese lässt sich durch das Vorzeichen allein nicht ausschließen.

|Klasse|Ergebnis|
|---|---|
|A|[Gewichtete Fortpflanzung](COLLATZ_RUNDE40_FEHLERFORTPFLANZUNG.md), [Nullphase genau bei Rückkehr](COLLATZ_RUNDE40_WINKELABSTAND.md), rationale Abstandslücke bei Ungleichheit, Rekonstruktion aus Resten und endlicher Abschluss in Lean|
|B|[H3 ist äquivalent zum Zyklusausschluss](COLLATZ_RUNDE40_PRIMFAKTORPHASEN.md). [Gekürzte Resttests](COLLATZ_RUNDE40_EIGENE_ANSATZE.md) und [Varianzgrenze](COLLATZ_RUNDE40_DRITTEL_AKKUMULATION.md)|
|C|[Gemeinsame Rang- und Phasenpreise](COLLATZ_RUNDE40_VERTRETERWECHSEL.md) unter festen Reservierungen|
|D|[499999 kleine Starts und 20 Einzelprüfungen](COLLATZ_RUNDE40_AUFENTHALTSDAUER.md), vollständige V2-Intervalle für den Kontrollfall 7279|
|E|[Fehlendes Lemma](COLLATZ_RUNDE40_FEHLENDES_LEMMA.md) über ein unbedecktes Bild. Unbeschränkte Bahnen ebenfalls offen|
|F|[Aufenthaltszeitschranke](COLLATZ_RUNDE40_AUFENTHALTSDAUER.md) auch für dreierfreie Starts widerlegt. [Rationale Gegenprobe](COLLATZ_RUNDE40_GEGENMODELLE.md) zur rein gerichteten Argumentation|
|G|[Reziproke Dynamik](COLLATZ_RUNDE40_REZIPROKE_DYNAMIK.md), [lokale 25 %](COLLATZ_RUNDE40_25_PROZENT.md), [Produkt](COLLATZ_RUNDE40_MULTIPLIKATIVE_ASYMMETRIE.md) und [Spirale](COLLATZ_RUNDE40_LOGARITHMISCHE_SPIRALE.md) sind exakte Koordinatenwechsel|

[Fehlendes Drittel](COLLATZ_RUNDE40_FEHLENDES_DRITTEL.md) · [Grenzwerte](COLLATZ_RUNDE40_GRENZWERTE.md) · [Matrix](COLLATZ_RUNDE40_WIDERSPRUCHSMATRIX.md) · [Synergien](COLLATZ_RUNDE40_SYNERGIEN.md) · [Rückkopplungen](COLLATZ_RUNDE40_RUECKKOPPLUNGEN.md)

[Interaktive Darstellung](research/round40/index.html) · [Vergleich](research/round40/vergleich.html) · [Lean und Reproduktion](COLLATZ_RUNDE40_LEAN_PRUEFUNG.md) · [Graph](COLLATZ_RUNDE40_ABHAENGIGKEITSGRAPH.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_40.md)

673 eigene benannte Lean-Sätze, darunter 28 integrierte aus Runde 38 und 16 neue. 332 Katalogdatensätze. Die Angaben kennzeichnen den Projektbestand. Eine externe Erstentdeckung oder ein allgemeiner Beweis wird nicht beansprucht.

## Verifizierter Forschungsstand

Der Push des [Forschungscommits 90e743239be2d4e4134ffd9a1cfb9e7227aa9036](https://github.com/Clickybunty/Collatz/commit/90e743239be2d4e4134ffd9a1cfb9e7227aa9036) auf main war erfolgreich. Unmittelbar danach ergaben git rev-parse HEAD und git ls-remote origin refs/heads/main denselben vollständigen Hash. Lake meldete 8215 erfolgreiche Jobs einschließlich Cache. Der transitive Audit ergab ausschließlich propext, Classical.choice und Quot.sound. Dieser Nachtrag folgt dem geprüften Forschungscommit separat. Die bereits vorgefundene Löschung der historischen Graphdatei und die übrigen unversionierten Dateien außerhalb des Auftrags blieben unangetastet.
