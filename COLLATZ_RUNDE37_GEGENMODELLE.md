# Gegenmodelle und Weglassproben

Alle Zeilennummern beginnen bei null. [Restdaten](research/round37/checks.json) und [Weglasszeugen](research/round37/drops.json) stehen in derselben Reihenfolge. null im JSON bedeutet, dass auch nach der jeweiligen Lockerung kein Zeuge im geprüften Abschnitt gefunden wurde. Es handelt sich um vollständige endliche Aufzählungen dieser Abschnitte.

|Entfernte Bedingungsgruppe|Abschnitte mit positivem Zeugen unter 33|
|---|---:|
|Reine Fixierungspreise|12|
|Verschiedenheit|0|
|Nullsumme|28|
|Gleiche Fehler bei gleicher Tiefe|17|

Die zehn Einzelkanten brauchen Preis und Summe. Sechs Zweierabschnitte scheitern schon an der Summe auf ursprünglichen Listen, zwei brauchen alle drei Gruppen Preis, Summe und Bindung. Unter den Dreierabschnitten geben zehn sowohl bei Wegfall der Summe als auch der Bindung einen Weg frei. In fünf Fällen genügt für den gewählten Ausschluss bereits die Bindung auf den Listen mit Preisprüfung. Keine Aussage über Minimalität ganzer Wörter wird daraus abgeleitet.

## Ein einzelner gestrichener Wert genügt

Zeile 21 hat N=31, A=73, die Tiefenfolge 1111221211211123112121111111331111121243121126 und die Enden (31,47,71,107,161,121) sowie (521,391,587,881,661,31). Die Stellen 24…26 haben die ursprünglichen Listen

* X = (1055,1067,1079)
* Y = (1583,1595,1607,1619)
* Z = (2363,2375,2387,2399,2411,2423,2435).

Das volle Wortintervall enthält das Ziel. Bei Fixierung x=1055 übersteigt schon das kleinste Produkt aller Listenwahlen das Ziel. Der Boden des Verhältnisses mal $10^{12}$ ist 1000004852916. Damit scheidet x=1055 durch einen reinen Preis mit q=−1 aus. Auf den übrigen ursprünglichen Listen erzwingen die zwei Einsen und die Nullsumme zwei exakte Kanten. 1067 führt zu 1601 außerhalb von Y, 1079 führt zu 1619 und weiter zu 2429 außerhalb von Z. Beide Einzelkanten haben dennoch Zeugen.

|Weggelassen|x,y,z|Fehler|
|---|---|---|
|Nur der Preis für 1055|1055,1583,2375|0,0|
|Nur die Summe|1079,1607,2399|−24,−24|
|Nur die Bindung|1079,1607,2423|−24,24|

Dies beweist Inklusionsminimalität der drei Bedingungen bei festem Listenhintergrund. Die beiden letzten Zeugen bestehen sogar die anderen eingesetzten reinen Extrempreise. Die erste Zeile behauptet nur lokale Verträglichkeit nach Weglassen der Preisbedingung in dieser Minimalgruppe. [Lean](formal/lean/CollatzFormal/Memory37.lean) prüft die ursprünglichen Gitter und die Produktschranke sowie den Schluss mit dem gestrichenen Wert.

## Grenze des Befunds

Das [Paar 29 und das Einzelwort 46](COLLATZ_RUNDE37_GEGENBELEG_M.md) widerlegen verschiedene Aussagen. Weder ist damit H widerlegt noch ein realer Zyklus gefunden. Das [Beispiel 81007](COLLATZ_RUNDE37_GITTERWEITEN.md) widerlegt eine pauschale Nichtnullheit in der Bilanzprojektion. Das [Sprachargument](COLLATZ_RUNDE37_MUSTERUEBERDECKUNG.md) betrifft die reine Mindesthöhenprüfung.
