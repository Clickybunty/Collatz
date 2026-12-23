# S03 · Gemeinsamer Kandidatenraum

Ω sei die disjunkte Vereinigung über k≥2, k<A<2k und primitive positive zyklisch markierte Kompositionen von A. Zu jeder gehören die festen Wortdaten und freie ganzzahlige Zustands-, Höhen-, Belegungs- und Multiplikatorvariablen. D>0 und alle Bᵢ>D sind zulässige Vorfilter. Die obere Schranke A<2k folgt im Zusatzzyklus aus ∏(3+1/xᵢ)<4^k. Länge eins ist separat durch (2^a−3)x=1 entschieden.

|Gruppe|Variablen und erforderliche Bedingungen|
|---|---|
|Zustände|xᵢ>1 ganz, ungerade, dreierfrei, paarweise verschieden. N=min xᵢ, markiert an null. Indizes modulo k.|
|Kanten|2^aᵢ xᵢ₊₁=3xᵢ+1 mit ungeradem Ziel. Gleichheit der Quellen- und Zielmultimengen, auch bei gemeinsamer Verschiebung. Keine globale Injektivität von U erforderlich.|
|Wort|Sᵢ(j), rückwärtige Tiefensummen, binäre Paritätsfolge 1 gefolgt von aᵢ−1 Nullen, ternäre Rückwärtsreste, weitere Primzahlregister, zyklische Konsistenz.|
|Arithmetik|Bᵢ aus dem Wort, D gemeinsam, g=ggT(B₀,D), q=D/g, zᵢ=Bᵢ/g. Die tatsächliche Schließung fordert Dxᵢ=Bᵢ. Nullrest und q=1 sind äquivalente Endprüfungen.|
|Höhen|Gemeinsame Intervalle für xᵢ und U^j(xᵢ), binäre Besuchsindikatoren für R47 virtualVisit und realVisit, missed als virtuell ohne tatsächlichen Niedrigtreffer. R48-Fenster und Hall-Schranken nur bei vollständiger Niedrigliste.|
|Streuung und Kosten|Die gerichteten Zuwächse sind (3xᵢ+1−2^aᵢ xᵢ)/2^aᵢ. Die positiven und negativen Gesamtbeträge stimmen überein. Jede Eins liefert mindestens (N+1)/2 Zuwachs. Die Summe log(1+1/(3xᵢ)) ist A log 2−k log 3, äquivalent zur exakten Produktgleichung ∏(3xᵢ+1)=2^A∏xᵢ.|
|Formen|Für jede ausgewählte Zeile eigene Vorzeichen, e,p,H,m, bei null eigener Zweig. Paarsummen als Werte mit Darstellungsmengen. Mindestabstände, Multiplikatorintervalle, erzwungene Produkte und Bildgitter gemeinsam prüfen.|

Jede Tabellenzeile bestimmt eine Teilmenge. Mit vollständigen Kanten ist deren Schnitt genau das gesuchte Zyklusproblem. Daher werden für echte Vorprüfungen bewusst nur Teilbedingungen verarbeitet. Für feste Tiefen, Bänder und Vorzeichen sind lineare Gleichungen, Ungleichungen und Kongruenzen ganzzahlig lösbar. Die variable Exponentialgleichung gehört nicht zur Presburger-Arithmetik. Eine branchensichere Reihenfolge ist Wortfenster, CRT, Höhenhülle, Konfliktgraph, gemeinsame Gitterprüfung, exakte Schließung. Jeder verworfene Zweig braucht einen unabhängig prüfbaren Widerspruch. Keine globale SAT-Entscheidung wird beansprucht.

Die [zwei Gitterzeilen](COLLATZ_S03_GEMEINSAME_MULTIPLIKATOREN.md) bilden in der dort definierten Relaxation einen inklusionsminimalen unerfüllbaren Kern. Im vollständigen Problem wäre die zusätzliche Nullrestbedingung allein schon entscheidend. Ein stärkeres Vorfilterresultat ist die [Höhenfamilie](COLLATZ_S03_UNENDLICHE_FAMILIEN.md), die ohne Berechnung des Gesamtzählers auskommt.
