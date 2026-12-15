# Wann die Eins einen Wechsel des Startvertreters sichtbar macht

Für ein festes positives Tiefenwort bis k sei $m_k$ sein kleinster positiver ungerader Vertreter modulo $M_k=2^{A_k+1}$. Die [Verschachtelung](COLLATZ_BLOCKVERKETTUNG_RUNDE_24.md) ergibt $m_{k+1}=m_k+M_kt$ mit ganzem $t\ge0$. Alle Wörter dieses Berichts haben positive ganzzahlige Tiefen. Unterscheide die wechselnden Vertreter ausdrücklich von einer festgehaltenen Zahl n.

## Größenbeitrag und Steuerung

Der relative Summand $1/(3x)$ geht gegen null, zugleich entscheidet $3x+1\pmod{2^{r+1}}$ über die Tiefe r. Für $x=(4^j-1)/3$ ist die Tiefe genau $2j$ und $U(x)=1$, obwohl der relative Summand gegen null geht. Nach k Schritten ist die gesamte additive Korrektur relativ zum Hauptfaktor
$$
C_k=\frac{B_k}{3^k}=\frac13\sum_{i<k}\frac{2^{A_i}}{3^i},\qquad
\frac{Q_k(n)}{L_k}-1=\frac{C_k}{n}.
$$
Die Summanden bleiben positiv. Die Zweierklasse folgt aus $3^kn+B_k\equiv2^{A_k}\bmod 2^{A_k+1}$. Das Ende hat Rest $B_k2^{-A_k}\bmod 3^k$. Die Teilbarkeit wirkt also auch dann weiter, wenn die Größe des neuen Summanden klein ist.

## A, B, C · Ein quantitativer Test an allen Präfixen

Es gelte $2^{A_i}\le3^i$ für jedes i. Diese Voraussetzung gilt ab einer kritischen Stelle. Setze
$$
H_k=\frac{Q_k(m_k)}{L_k}-1=\frac{C_k}{m_k}.
$$
Für jedes $k\ge2$ gilt die Alternative
$$
\begin{aligned}
m_{k+1}=m_k &\ \Longrightarrow\ H_{k+1}>H_k,\\
m_{k+1}>m_k &\ \Longrightarrow\ H_{k+1}<\tfrac45H_k.
\end{aligned}
$$
Im ersten Fall wächst der Zähler strikt. Im zweiten ist $m_{k+1}\ge m_k+M_k>2m_k$, weil $m_k<M_k$. Aus den ersten zwei Summanden folgt $C_k\ge1/3+2/9=5/9$. Der nächste Zuwachs beträgt höchstens $1/3$, also $C_{k+1}/C_k\le8/5$. Zusammen ergibt dies die strikte Schranke. Der Bereich $[4H_k/5,H_k]$ ist für den nächsten Wert gesperrt. Die Beweise `jumpDrop` und `premiumRise` verwenden ganze Kreuzprodukte.

Genauer gilt $C_k\ge1-(2/3)^k$ wegen $A_i\ge i$. Damit ist bei Sprung $H_{k+1}/H_k<(1+1/(3(1-(2/3)^k)))/2$. Die obere Schranke tendiert gegen $2/3$. Diese letzte Verschärfung ist algebraisch hergeleitet.

**Folge.** Ein einziger positiver Start realisiert das Wort genau dann, wenn H schließlich bei jedem Schritt strikt steigt. Das ist der in Lean bewiesene Stabilisierungstest zusammen mit `Schedule.stableIff`. Er liefert eine sichtbare Schwelle, logisch bleibt er der Hebungsfrage äquivalent. Für festes n steigt $C_k/n$ ohnehin. Dieser triviale Anstieg bei festem n kann die Realisierung nicht prüfen.

## Reelle und 2-adische Grenze

Im 2-adischen Sinn erzwingt die Maskenformel den Grenzwert $-\sum_{i\ge0}2^{A_i}/3^{i+1}$. Er existiert wegen $A_i\ge i$. Für Wörter mit reell summierbarem $2^{A_i}/3^i$ gilt außerdem $0<C_\infty<\infty$. Dann hat H genau zwei mögliche Grenztypen. Bei positivem Start n gilt $H_k\to C_\infty/n>0$. Andernfalls wachsen die monotonen Vertreter unbegrenzt, also $H_k\to0$. Die reelle und 2-adische Summe werden dabei nicht identifiziert.

[Beispiel mit exakten Vertretern](research/visualizations/round25/model.csv) · [Ausschluss für geringe Wortvielfalt](COLLATZ_STRUKTURELLE_KOMPENSATION_RUNDE_25.md)
