# Runde 34 · Gemeinsame Positivität in gemischten Fenstern

**Das Existenzziel L4 ist in beiden Varianten erfüllt.** Bei zwei vollständigen primitiven Wörtern der Länge 306 ist jede Fehlerkomponente einzeln positiv erreichbar. In der gemeinsamen ganzzahligen Projektion scheitern alle Vorzeichenbelegungen. Die Wörter bestehen die vorab festgelegten Filter. Eine längere Anfangsprüfung verwirft beide früh.

| Fall | N | Fenster | entscheidender Befund |
|---|---:|---|---|
| A |37103|1313 ab 75|Sechs Tupel, Maximum von e+g gleich −24|
| B |16367|1221 ab 80|Nur (−12,72) und (48,−72), Mittelwert (18,0)|

**Die stärkste Vereinfachung** entsteht in B. Die äußeren Untergrenzen und die Rückwärtsrechnung fixieren die Mitte bei 32017. Der erste Viererschritt erlaubt höchstens Fehler null und der zweite verlangt mindestens 24. Die Gleichheit der Fehler dieser beiden Schritte genügt. Die übrige Kopplung kann entfallen.

**Reichweite.** Mit stabilen Gitterverschiebungen und variablen Wortlängen erhält man zwei unendliche Klassen vollständiger Vergleichswörter. Die Konstruktion nutzt ausdrücklich die globale M02-Breite. Die falschen Anfangstiefen an Index 13 bzw. 12 bleiben erhalten. Es gibt keinen gezeigten Mehrwert gegenüber sämtlichen älteren Verfahren, keinen universellen Zyklusausschluss und keine Aussage gegen unbeschränkte nichtperiodische Bahnen.

## Nachweise

- [Vergleichsgrundlage](COLLATZ_RUNDE34_VERGLEICHSGRUNDLAGE.md), [L4 mit vollständigen Tupeln und Kosten](COLLATZ_RUNDE34_L4_VORZEICHENTRENNUNG.md), [maschinenlesbare Pfade](research/round34/certificates.json)
- [Fall A](COLLATZ_RUNDE34_GEWICHTETE_POSITIVITAET.md), [Fall B](COLLATZ_RUNDE34_DISKRETE_TRENNUNG.md), [Minimalgruppen](COLLATZ_RUNDE34_SYNERGIEN.md)
- [L1](COLLATZ_RUNDE34_L1_DIFFERENZGRENZEN.md), [L2](COLLATZ_RUNDE34_L2_MINIMALWEGE.md), [L3](COLLATZ_RUNDE34_L3_GITTERWEITEN.md), [L5 und Familienbeweis](COLLATZ_RUNDE34_L5_TRANSFER.md)
- [Rückkehrmarke](COLLATZ_RUNDE34_100_PROZENT.md), [Ausweichbedingungen](COLLATZ_RUNDE34_AUSWEICHBEDINGUNGEN.md), [Rückkopplungen](COLLATZ_RUNDE34_RUECKKOPPLUNGEN.md)
- [Lean und Reproduktion](COLLATZ_RUNDE34_LEAN_PRUEFUNG.md), [219 Katalogeinträge](COLLATZ_RUNDE34_BEDINGUNGSKATALOG.md), [Publikationsstatus](COLLATZ_RUNDE34_PAPER_STATUS.md)
- [Nächstes Lemma](COLLATZ_RUNDE34_FEHLENDES_LEMMA.md), [Übergabe und Antworten](UEBERGABE_AN_CHATGPT_RUNDE_34.md)
