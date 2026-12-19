# Verbleibende Beweisaufgabe

Ein kleinstes Gegenbeispiel müsste seiner ganzen schwachen Komponente voranstehen. Für jeden ungeraden Start n>1 wäre ein Index i und ein positives Tiefenwort der Länge b (auch leer) zu finden, so dass bei y=U^i(n)

    0 < 2^S y−B < 3^b n,      3^b | 2^S y−B.

Dies ist nach certificate und joinIff die exakte Zielform. Als unbewiesene Annahme liefert sie keinen Fortschritt. Die Fenster dürfen nicht allein von v₂(n+1), v₃(n) abhängen.

**Konkreter nächster Test.** Für Starts mit erster höherer Tiefe zwei und s=v₃(n−1)≥1 bestimme L wie im [Sperrsatz](COLLATZ_RUNDE43_ADAPTIVE_LAENGEN.md). Prüfe zuerst die erste weitere höhere Tiefe bei i=u+L+1 oder Rücküberschuss s+1. Dabei stets die Größen- und Ganzzahligkeitsbedingung am selben Bild prüfen. Für ein weiteres Sonderzeichen fällt die Positivität der rationalen Rückkopie als allgemeines Argument weg. Eine Ersatzschranke müsste ihre möglichen kleinen ganzzahligen Werte kontrollieren. Für andere Anfangsmuster ist dieser Test keine Abdeckung.

**Alternativer Gesamtweg.** [inverseSplit](formal/lean/CollatzFormal/Synthesis42.lean) verlangt gleichzeitig den Ausschluss jeder primitiven zusätzlichen Zyklusrotation und unendlich viele strikte Hebungen für jedes unendliche Light-Wort. Die Sperre zeigt, wie lange eine endliche Behinderung bestehen kann. Für einen festen natürlichen Start fehlt ein Zwang zum späteren Widerspruch. Beide globalen Fälle bleiben offen.
