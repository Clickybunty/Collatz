# P2 und P13 · Wie viele niedrige Zustände sind möglich?

Alle Indizes zählen ungerade Zustände. Schreibe x₀=N für das Minimum einer primitiven Zusatzperiode, xₖ=N, aᵢ=v₂(3xᵢ+1), Sⱼ=∑_{i<j}aᵢ und A=Sₖ. Ein Besuch ist ein Index i<k mit 20xᵢ≤21N. Liste diese m≥1 Indizes ab 0 und füge k als Endpunkt an. Jedes Segment zählt seine linke Quelle genau einmal, auch beim einzigen Besuch. Rechnungen über die Naht verwenden die periodische Fortsetzung. Alle Potenzvergleiche unten sind ganzzahlig nach Kreuzmultiplikation.

## B1 · Das Gitter

Für jeden Abschnitt von x nach y mit d>0 und Summe S gilt durch Multiplikation der Schrittgleichungen

    3^d < 2^S y/x = ∏ (3+1/xᵢ) ≤ (3+1/N)^d.

Für x im Band und y≥N, N≥7000, d=1,…,7 gilt 21·21001^d < 20·7000^d·2^bit(3^d). Also liegen alle sieben Präfixsummen unter bit(3^d), der Bitlänge. Umgekehrt sichern diese Präfixe y>x für diese sieben Schritte. Positive Tiefen mit Summe s bestimmen durch die affine Endgleichung und ungerades Ende genau einen Startrest modulo 2^(s+1). Rückwärts ist jede Zwischenzahl ganzzahlig, da der Endzähler modulo der jeweils benötigten Dreierpotenz stimmt. Die rückgerechneten Quellen sind ungerade. Siehe auch RESTKLASSEN.

Die 85 Wörter liefern 226 binäre Reste modulo 4096. Jeder Umlaufpunkt ist U-Bild und damit dreierfrei. CRT liefert genau 452 Gitterreste Z modulo 12288. Die unabhängige Aufzählung steht in Z.json. Der nächste positive Abstand g vom Rest von N ist 4 bis 108, genau 30-mal 4 und zweimal 108 (2543 und 9775). Außerhalb des Bandes ist der Abstand mindestens floor(N/20)+1>108. Somit gilt y−N≥g für jeden anderen ungeraden Umlaufwert. Das Gitter bleibt eine lokale Obermenge.

## B2 · Ganzzahlige Abstände

Für zwei Bandenden gilt zusätzlich 20/21≤y/x≤21/20. Setze R=3+1/N. Für d=1,2,3 liegt zwischen 20·3^d/21 und 21R^d/20 keine Zweierpotenz. Für d≥4 ist (21/20)^17 R^(17d)<2^(27d+1), denn dies gilt bei d=4, N=7000 und R^17<2^27. Also 17S≤27d. Aus 2^(12S)>(20/21)^12·3^(12d)>2^(19d−1) folgt 12S≥19d. Diese Argumente enthalten den additiven Term. Lean verwendet N≥20000, separat für jeden Zyklus bewiesen.

Die inverse ganzzahlige Matrix liefert p=27d−17S, q=12S−19d, d=12p+17q, S=19p+27q. Beide Koeffizienten sind nichtnegativ, L=p+q=8d−5S≥1. Das zerlegt Zahlenpaare. Eine innere Besuchsstelle folgt daraus nicht. Durch Addition erhält man

    T=8k−5A=∑L,   E=T−m=∑(L−1)≥0.

Aus 3^k<2^A folgt m/k≤T/k<8−5 log₂3. Die strikte Verbesserung m<T folgt aus dem Viererargument im Begleitbericht 12_17_STRUKTUREN. Für geordnete Nachbarbrüche a/b<c/h mit bc−ah=1 gilt entsprechend L=(c−a)d+(b−h)S, falls hS≤cd und ad≤bS für jeden Abstand separat nachgewiesen sind. Engere Brüche ohne Randprüfung sind unzulässig, etwa 1054/665 als untere Grenze beim Segment 12/19 (S/d=19/12).

## B3 · Erster Schnitt

Mit B₀=0, Bᵢ₊₁=3Bᵢ+2^Sᵢ, Dᵢ=2^Sᵢ−3^i, c=Bᵢ/3^i, e=Dᵢ/3^i gilt am ersten i mit Dᵢ>0 genau c=eN+(1+e)(xᵢ−N). Bei i<k daher c≥eN+(1+e)g, bei i=k nur c=eN. Diese Verstärkung der inneren Mindesthöhe in Cut41 darf nicht auf die Rückkehr übertragen werden.

## Quantitativer Satz über 665 Schritte

**Unabhängig von der Periodenlänge** enthält jedes Fenster aus 665 Quellen oberhalb oder auf H=4 000 000 höchstens 47 Punkte in einem beliebigen gemeinsamen Intervall [Y,21Y/20], Y>0. Alle dazwischenliegenden Quellen müssen ebenfalls ≥H sein. Setze R=3+1/H und hᵢ=1054i−665Sᵢ relativ zum Fensteranfang. Die hᵢ sind modulo 665 paarweise verschieden wegen ggT(1054,665)=1. Zwischen zwei Treffern mit Abstand d≤664 ist

    2^((hⱼ−hᵢ)/665) < xⱼ/xᵢ ≤ 2^((hⱼ−hᵢ)/665) · (R^665/2^1054)^(d/665).

Dabei gilt 3^665>2^1054 und (21/20)^665·(R^665/2^1054)^664<2^47. Daher −47<hⱼ−hᵢ<47. Alle Treffer liegen in höchstens 47 ganzzahligen Positionen. Summieren über k zyklische Fenster ergibt 665m≤47k. Gleiches gilt für jedes andere Band derselben relativen Breite, auch weit über dem Minimum. Dies ist ein Schubfachargument für dieselbe Folge.

Das Zertifikat tools46/cert.py prüft für alle 4i+3<H einen Abstieg spätestens im 141. U-Schritt. Für 4i+1>1 genügt ein Schritt. Damit N≥H. Nun 1054/665<A/k<11025/6956 wegen R^6956<2^11025. Die Determinante ist 1. Somit k=665(11025k−6956A)+6956(665A−1054k)≥7621. Es folgt

    E/k > 8−5·11025/6956−47/665 = 20863/4625740,
    E ≥ 35.

Mit der [Doppelprüfung aus Runde 41](COLLATZ_RUNDE41_KOEFFIZIENTENSCHNITT.md) gilt zusätzlich k≥ℓ>20000, also E≥91. Diese letzte Folgerung importiert die historische endliche Rechnung. Der 665-Satz und die Zahlen ab H sind Papierbeweis mit exakten Python-Zertifikaten. Der formale Satz cycleBudget braucht diese Rechnung nicht. Keine obere Schranke für E folgt aus dem Argument.

### Verstärkung mit dem historischen Startbereich

Mit N>J=206178386 und k>20000 prüft cert.py für jedes 20001≤k≤31201 die strikte Ungleichung 3J·3^k < (3J−k)·2^bit(3^k). Bernoulli liefert (1+1/(3J))^k ≤ 1/(1−k/(3J)), etwa durch Potenzieren von 1−1/(3J) und Invertieren. Somit liegt keine Zweierpotenz im notwendigen Intervall. Daher k≥31202 und **E≥141**. Dies ist eine interne Konsequenz der Projektdaten und keine Rekordbehauptung zur Periodenlänge.
