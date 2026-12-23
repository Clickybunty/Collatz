# S02 · Zwei konstante Läufe

Für a≠b, r,s≥1 setze X=2^a, Y=2^b, H=X−3, J=Y−3, F=(X^r−3^r)/H und G=(Y^s−3^s)/J. Geometrische Summation und Verkettung liefern B=3^s F+X^r G, D=X^r Y^s−3^(r+s). Beim Vorziehen des letzten b gilt B'−B=3^(s−1)(Y−X)F durch Summation der r geänderten Präfixe. Außerdem YB=3B'+D.

Exakt gilt mit c=ggT(H,J), T=|D|
   
    g = ggT(cT, D+X^r(H−J)G, D+3^s(J−H)F) / c.

Denn die beiden letzten Argumente sind HB und JB. Für c=1 vereinfacht sich dies zu ggT(T, |X−Y| ggT(F,G)), da T zu 6 teilerfremd ist. Bei c>1 darf man D in der ersten Formel nicht einfach aus den letzten beiden Argumenten streichen. Die unskalierte vereinfachte Formel berechnet dann ggT(T,cB). Diese Unterscheidung ist für gemeinsame ungerade Faktoren wesentlich.

Bei (1,2) ist J=1 und F=3^r−2^r. Damit g=ggT(T,F) und B'−B=2·3^(s−1)F. Für D>0 folgt qF≥D. verify.py prüft beide Identitäten über alle 10000 Paare bis 100 einschließlich D<0. Bei r=6 ist F=729−64=665. R48 zählt Phasen in einem Fenster von 665 Quellen. Die Gleichheit der Zahl liefert keine Abbildung der jeweiligen Voraussetzungen. Ein zusammenhängender Aufstieg und Abstieg entspricht nur einem lokalen Minimum.
