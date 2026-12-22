# Vergleich bei festgehaltenen Daten

Schreibe xᵢ=2^hᵢ yᵢ mit N≤yᵢ<2N. Dann Q=ΣN(1/yᵢ−1/xᵢ) und Nkμ+Q=ΣN/yᵢ. Für Q≥L und ΣN/yᵢ≤kD₀ ergibt Jensen bei Rückkehr
$$3Nk(\exp(K/k+cV/k)-1)+L<kD₀.$$
Die Ungleichung ist strikt wegen k>1 und Verschiedenheit. Für V≥βkμ² setze m=min(1/N,(D₀−L/k)/N). Bei m≤0 entfällt der Kandidat. Sonst
$$K<k[\ln(1+m/3)-cβm²].$$
Für 0≤β≤1 ist die Funktion auf dem Intervall streng steigend, denn 1/(3+m)>m/(3+1/N)². Q begrenzt das Mittel, V den Fehler seiner Umrechnung. Ein Abzug von einer bereits direkt maximierten exakten Korrektursumme wäre unbegründet.

**Ganzzahliger Vergleich, keine absolute Rekordgrenze.** N=792225515, k=94936, A=150470, H=53030 Hochstellen. Der R47-Preis L=5H/16 folgt direkt. Zwischen 2N und 3N kostet eine Stelle mindestens 1/3, ab 4N mindestens 3/8. Für 3N<x<4N liegt der Vorgänger bei Tiefe eins zwischen 2N und 8N/3, sonst über 4N. Er kostet mindestens 3/8 und bildet mit x ein Paar vom Preis mindestens 5/8. Diese Paare sind disjunkt. D₀ ist das Mittel der 665 Werte min(1,1.0001·2^(−j/665)) für 0≤j<665. Wir vergleichen nur diese Projektion. H wird vorgegeben. Schon der echte Hinweg 792225515→1188338273→891253705→668440279 unterschreitet N.

|Stufe|Test mit derselben Last L|
|---|---|
|R47/48 mit älterer Hülle 480/665|lineare Kapazität reicht, auch bei Übernahme von L|
|R49 mit D₀|lineare Kapazität reicht|
|R50 mit D₀|k ln(1+m/3)−K>7.05·10⁻¹⁷|
|Beratungskoeffizient|Rest >6.8·10⁻¹⁹|
|Kantenformel|Rest <−1.31·10⁻¹⁸|
|Fensterformel|noch kleiner|

Die ersten beiden Vergleiche folgen auch aus ln(1+t)<t und 480/665>D₀. Die letzte Trennung ist exakt rational zertifiziert. Sie betrifft einen ganzzahligen Punkt in der reduzierten Parameterprüfung. Insbesondere erzwingt H allein durch Cauchy auf zwei Gruppen bei μ>1/(2N) bereits V≥Hk(μ−1/(2N))²/(k−H). Weitere Rang-, Last- und Abstiegstests wurden hier nicht als überstanden vorausgesetzt. Kein neuer offener Periodenbereich ist damit erledigt.

[Zertifikat](research/round51/budget.json) · [Intervalltest](tools51/budget.py)
