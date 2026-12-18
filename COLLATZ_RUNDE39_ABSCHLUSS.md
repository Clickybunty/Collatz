# Runde 39 · Das Minimum ist kürzer als jeder der beiden exakten Ränder

**Der allgemeine Zyklusausschluss bleibt offen.** Für einen hypothetischen primitiven Umlauf mit kleinstem ungeraden Zustand N und k ungeraden Zuständen gilt formal
$$N\ge7000,\qquad 10(\lfloor\log_2N\rfloor+1)<k,\qquad N^{10}<2^k.$$
Das Minimum passt deshalb in weniger als oder gleich $\lfloor k/8\rfloor$ Bits. Sowohl der vordere als auch der hintere exakte Rand bestimmt für sich höchstens einen solchen Wert. Bei 306 können beide Rechnungen dennoch denselben falschen Kandidaten liefern.

|Klasse|Ergebnis|
|---|---|
|A|[Äquivalenz der Zielfassungen](COLLATZ_RUNDE39_LEAN_PRUEFUNG.md) und [Längenschranke](COLLATZ_RUNDE39_KOMPENSATION.md). Ab dem Minimum erzwingen r Wiederholungen von 12 die strikte Grenze $30r<k$.|
|A und D|[Primzahl- und Restklassenprüfung](COLLATZ_RUNDE39_PRIMFAKTORBILANZEN.md). Ein gemeinsames Potential modulo 81 verwirft alle 33 Gitter bei Länge 46. Zwei Potenzschichten reduzieren einen Viererkonflikt auf zwei Tests.|
|B|[Unendliche Familien und Synergien](COLLATZ_RUNDE39_SYNERGIEN.md). [Gegenfamilie](COLLATZ_RUNDE39_EIGENE_ANSATZE.md) mit beliebigem festen Prüfumfang und höchstens sechs möglichen Fehlerkanten ohne vollständige V2-Höhen.|
|C|[Abgleich mit externer Literatur](COLLATZ_RUNDE39_EXTERNER_ABGLEICH.md). Numerische externe Untergrenzen werden getrennt von der formalen Beweiskette geführt.|
|D|[Zwei Prüfungen](COLLATZ_RUNDE39_NUMERISCHE_PRUEFUNG.md) schließen alle 87 offenen Eingaben. Damit reicht der endliche H-Befund lückenlos bis 60.|
|E|[H3](COLLATZ_RUNDE39_UEBERDECKUNG.md) als hinreichende Überdeckung. [Fehlendes Lemma](COLLATZ_RUNDE39_FEHLENDES_LEMMA.md) über die Verträglichkeit der Mitte.|
|F|[Gegenmodell](COLLATZ_RUNDE39_GEGENMODELLE.md) zur reinen Randtrennung, k=306 und N=7279.|
|G|[Rückkopplungen](COLLATZ_RUNDE39_RUECKKOPPLUNGEN.md). Die Prüfung modulo 27 mit geordneter Vorgeschichte reicht bereits für alle 33 Listen. Produkt und gesamte Exponentenbilanz sind bei korrekten Tiefen äquivalent.|

[Gesamtaudit](COLLATZ_RUNDE39_GESAMTAUDIT.md) · [Graph](COLLATZ_RUNDE39_ABHAENGIGKEITSGRAPH.md) · [Reproduktion](COLLATZ_RUNDE39_REPRODUKTION.md) · [Übergabe](UEBERGABE_AN_CHATGPT_RUNDE_39.md)
