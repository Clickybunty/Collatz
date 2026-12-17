# M5 · Sprünge der dekodierten Startwerte

Für t T-Eingabebits mit b Einsen an Positionen $d_i$ ist
$$m_t\equiv-\sum_{i<b}2^{d_i}3^{-i-1}\pmod{2^t},\qquad 0\le m_t<2^t.$$
Die affine Gleichung erhält man beim Anhängen einer Eins durch Multiplikation des additiven Zählers mit drei und Addition von $2^t$. Zwei Hebungen des Eingangs unterscheiden sich nach t Schritten um das ungerade $3^b$. Genau eine hat das nächste verlangte Bit. Daher ist die Klasse eindeutig und $m_{t+1}=m_t$ oder $m_t+2^t$. Für die kleinsten **positiven** Vertreter ersetzt man Rest null durch $2^t$. Auch dann lauten die Möglichkeiten Stehenbleiben und Addition von $2^t$, da beide positive Hebungen so geordnet sind.

Ein Zweig stammt genau dann von einem positiven natürlichen Start, wenn die positiven Vertreter schließlich konstant sind. Ein fester Start ist spätestens bei größerem Modul der kleinste Vertreter. Umgekehrt realisiert der stabile Wert wegen Verschachtelung sämtliche Präfixe. Also genügt für jeden Zweig eine Folge unbeschränkt wachsender Schichten mit mindestens einem Sprung in jedem Zwischenraum. Die Schichten dürfen vom Zweig abhängen. [jumpCut](formal/lean/CollatzFormal/Memory37.lean) beweist dies für U-Folgen auf Basis von [Lifts](formal/lean/CollatzFormal/Lifts.lean). Es genügt nicht, dass zu jeder Tiefe irgendwo ein Zweig springt.

## Kontrollen und eine neue hinreichende Wachstumsbedingung

Nur Einsen in T liefern $2^t-1$ für t≥1 und den 2-adischen Wert −1. Nur Nullen liefern positive Vertreter $2^t$. Die Wiederholung von 10 stabilisiert bei 1. Für einen beliebigen natürlichen Start, etwa 7, stabilisiert die Dekodierung spätestens ab t=3. Das ist keine Aussage über spätere Höhen der Bahn.

Beginnen an T-Stellen j Läufe mit mindestens r Einsen, verlangt die Binärklasse $T^j(n)\ge2^r-1$. Für b Einsen vor j gilt bei jedem Schritt für den um eins vergrößerten Zustand ein Faktor höchstens 3/2 bei Eins und höchstens eins bei Null. Daher
$$n+1\ge 2^r(2/3)^b.$$
Wächst diese rechte Seite entlang eines Zweiges unbeschränkt, sind unendlich viele Sprünge erzwungen. Dieselbe Aussage gilt mit jeder unabhängig bewiesenen kleineren oberen Wachstumsgrenze anstelle von $(3/2)^b$. Für einen ganzen Teilbaum genügt, dass auf jedem Zweig für jedes ganze M ein Paar j,r mit $2^{r+b}>M3^b$ auftritt. Beispiel sind aufeinanderfolgende Läufe von $2^i$ Einsen mit je einer Null dazwischen. Die vorangehende Einsenzahl ist $2^i-1$, somit wächst die Untergrenze geometrisch. Das Kriterium verlangt hier keine unendliche reine Einsfolge.

## Zwei verschiedene Vollständigkeitsfragen

Ein positiver Zusatzzyklus liefert in Minimumsrotation einen periodischen T-Zweig. Periodische Tiefen haben beschränkte Läufe, die neue Laufbedingung allein kann diese Klasse nicht abdecken. Erforderlich wäre etwa eine ausgeschlossene Randphase oder ein unzulässiges Restprodukt für jede primitive Periode. Die [endliche Prüfung](COLLATZ_RUNDE37_HYPOTHESE_H.md) deckt nur die angegebenen Längen.

Eine unbeschränkte positive Bahn kann keinen Zustand wiederholen und besucht deshalb jede beschränkte Menge endlich oft. Sie besitzt strikte Minima der verbleibenden Bahn auf beliebig späten Abschnitten. Ab jedem solchen Minimum gelten die Mindesthöhenargumente, aber kein frei erfundener Rückkehranker. Für U-Abschnitte gilt $x_k/x_0=3^k2^{-S_k}\prod(1+1/(3x_i))$. Bei summierbaren Kehrwerten ist die Korrektur beschränkt, also muss der multiplikative Faktor divergieren. Ohne diese Zusatzannahme bleibt die Korrektur zu kontrollieren. Die frühere Linie der Runden 21–25 zu Realisierung, [Blockverkettung](COLLATZ_BLOCKVERKETTUNG_RUNDE_24.md), [Flucht](COLLATZ_FLUCHT_100_PROZENT_RUNDE_25.md) und [kritischen Masken](formal/lean/CollatzFormal/GrowthMasks.lean) liefert keine allgemeine Sprungerzwingung für diesen Rest. Insbesondere wäre die unbedingte Verwendung der rechten Seite von lowJumps zirkulär.
