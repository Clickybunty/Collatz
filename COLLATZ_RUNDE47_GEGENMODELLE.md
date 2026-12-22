# P10 · Ein rationaler Umlauf mit vielen hohen Quellen

tools47/models.py erzeugt bei k=47468, A=75235 die Summen Sᵢ=⌊iA/k⌋−δᵢ. δ ist entweder null, die Indikatorfunktion für i=35 oder der Indikator für 13k≤100(iA mod k)≤54k. Alle Differenzen sind positiv. Aus B₀=0 und Bᵢ₊₁=3Bᵢ+2^Sᵢ folgt mit D=2^A−3^k die rationale Lösung x₀=Bₖ/D. Geprüft werden ganze Zähler zᵢ=Dxᵢ, exakte Division, Rückkehr, Minimalität, Nichtganzzahligkeit und k verschiedene Reste als hinreichender Verschiedenheitsnachweis.

|Variante|⌊N⌋|u|r|c=E=J|
|---|---:|---:|---:|---:|
|Grundwort|1044289613|0|0|227|
|Index 35|1044278632|1|0|227|
|Phasenstreifen|808216230|19462|0|227|

Alle haben 2414, 701 und 227 echte Abstände der Längen 12,17,29. Das letzte Modell übersteht die aggregierte Fensterforderung an u sogar für alle b. Für b≥2 genügen schon 3u>k, für b=1 ist die Endrangkapazität größer als k. Es erfüllt die exakte logarithmische Bilanz, die Phasengrenzen und die Kosten für hohe Quellen. Wegen Maximum <3N kosten alle hohen Quellen mindestens 1/3. Es ist kein Modell der ganzzahligen Restbedingungen oder des Abstiegstests.

Die letzten 20 Tiefen vor den Indizes 40 und 52 sind identisch. Die Enddifferenz hat ganzzahligen Anteil 29069423, benötigt wären mindestens 6973568802. Diese konkrete Verletzung der ganzzahligen Gitterweite ist in models.json mit Wort dokumentiert. Bei den ersten beiden Modellen liefern die Indizes 20 und 32 analoge Verletzungen. Das Modell trennt die Zahl hoher Zustände von der gemeinsamen Belegung einzelner Wortklassen. Es widerlegt keine Behauptung, die ausdrücklich natürliche Quellen verlangt.
