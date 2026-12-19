# Abhängigkeitsgraph nach Runde 43

[Transitive Satzabhängigkeiten](research/round43/dependencies.json) · [Inventar](formal/lean/INVENTORY43.tsv) · [Vorstand Runde 42](COLLATZ_RUNDE42_ABHAENGIGKEITSGRAPH.md). 4409 erreichbare gerichtete Satzpaare, Breite 453. Die Breite bezeichnet Unvergleichbarkeit im erfassten Graphen.

    oddAlong → fromJoin
    smaller1 / smaller2 → ruleC / ruleD
    ruleA … ruleE + fromJoin → eliminate
    irreversible → backwards → cycleFree
    joinIff → intersection → escape
    maskIff → inverseWord → certificate

classify und countClasses kontrollieren die periodische Seite separat. nested begründet die Monotonie. escape verlangt eine offene Voraussetzung. Das vollständige maschinelle Verzeichnis ist maßgeblich für die formalen Kanten.

Die analytischen Abhängigkeiten außerhalb Lean verlaufen von der Wortgleichung über die Schranke B/2^S und die Dreierkongruenz zur Rückkopie im [Sperrsatz](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md). Die [Fensterrechnung](COLLATZ_RUNDE43_RESTKLASSEN.md) hängt von der affinen Wortklassifikation ab. Die rekursive Gegenrechnung verwendet echte Schritte. Keine dieser beiden Rechnungen liefert die Voraussetzung von escape.
