# Runde 22 · Kleinste Vertreter und genaue Fortsetzungsregel

Für eine beliebige Folge positiver Exponenten a seien $S_k=\sum_{i<k}a_i$, $M_k=2^{S_k+1}$, $B_0=0$ und $B_{k+1}=3B_k+2^{S_k}$. Hier ist $M_k$ ein Modul. Die ungeraden Extrema einer Periode heißen N und M ohne Index. Das leere Wort hat $m_0=1$, $M_0=2$.

## Die ganze Klasse

`patternClass` aus [Runde 21](formal/lean/CollatzFormal/Distribution.lean) bestimmt auf der Indexmenge der ungeraden Zahlen $2j+1$ einen Rest $r_k<2^{S_k}$. Daher
$$
m_k=2r_k+1,\qquad
\{n>0\text{ ungerade mit Präfix }a_{[0,k)}\}
=\{m_k+tM_k:t\in\mathbb N_0\}.
$$
Dabei ist $m_k$ selbst zulässig und $0<m_k<M_k$. Äquivalent ist $3^kn+B_k\equiv2^{S_k}\bmod M_k$. Die Kongruenz enthält die Ungeradheit des letzten Quotienten. Die Bedingung $2^{S_k}\mid3^kn+B_k$ allein würde die exakte letzte Bewertung verlieren.

**FORMAL VERIFIZIERT** in [Lifts](formal/lean/CollatzFormal/Lifts.lean). Jedes längere Präfix realisiert jedes kürzere. Also gilt für $l\ge k$ die Darstellung $m_l=m_k+tM_k$ mit $t\ge0$. Insbesondere ist die Folge monoton und
$$
m_{k+1}=m_k+M_k t_k,\qquad 0\le t_k<2^{a_k}.
$$
Die Schranke folgt aus $m_{k+1}<M_{k+1}=2^{a_k}M_k$. Ein Sprung überspringt mindestens den gesamten alten Modul. Der Parameter ist durch die Gleichung eindeutig. `stay` prüft
$$
t_k=0\iff v_2(3U^k(m_k)+1)=a_k.
$$

## Bestimmung der Hebungsziffer ohne Suche

**MATHEMATISCH BEWIESEN.** Setze $y_k=U^k(m_k)$. Auf der ganzen Klasse lautet die offene affine Gleichung
$$
U^k(m_k+M_k t)=y_k+2\cdot3^k t.
$$
Für den nächsten gewünschten Exponenten r entscheidet deshalb die einzige Kongruenz
$$
t_k\equiv (3^{k+1})^{-1}
\left(2^{r-1}-\frac{3y_k+1}{2}\right)\pmod{2^r}.
$$
Das Inverse existiert, weil 3 ungerade ist. Wähle den nichtnegativen Rest. Anschließend gilt
$$
y_{k+1}=\frac{3y_k+1+2\cdot3^{k+1}t_k}{2^r}.
$$
Beide Gleichungen folgen aus der exakten Bewertung der linken Zählerseite. Für r gleich 1 entscheidet nur die Parität von $(3y_k+1)/2$. Bei größerem r entscheiden weitere Bits. Der neue Endzustand hängt über die Hebung vom ganzen Präfix ab.

Bei vorgegebenem Budget $S_j\le\beta j$ bis k sind genau die Kinder $1\le r\le b_k=\lfloor\beta(k+1)\rfloor-S_k$ erlaubt. Es gilt $b_k\ge1$. Höchstens eines behält den alten Vertreter. **Jedes** Kind hebt genau dann echt, wenn $v_2(3y_k+1)>b_k$, also $3y_k+1\equiv0\bmod2^{b_k+1}$. Das ist die lokale Form der offenen Frage. Ein Beweis, dass diese Sperre auf jedem ansonsten konstant fortgesetzten zulässigen Ast irgendwann greift, wäre hinreichend. Auf beliebigen Ästen sind auch freiwillige Sprünge möglich.

## Größenbezug

Für jeden festen realisierenden Start n ist $m_k$ sein kleinster positiver Rest modulo $M_k$. Also ist $m_k=n$ genau dann, wenn $M_k>n$. Der erste solche Index liegt spätestens bei $\lfloor\log_2 n\rfloor$, weil $S_k\ge k$. Diese Schranke begrenzt die Zeit bis zur Identifikation eines **bereits gegebenen** Starts. Sie begrenzt keine Zeit bis zum Verlassen der Budgetbedingung. Für einen festen Zahlenbereich bis X scheidet ein Ast genau dann dauerhaft aus diesem Bereich aus, wenn $m_k>X$ an einer Stelle gilt.

Die Summe $m_l=1+\sum_{j<l}2^{S_j+1}t_j$ ordnet den Hebungsziffern disjunkte binäre Stellenblöcke zu. Jede echte Hebung setzt mindestens ein neues Bit. Das erklärt den Zusammenhang mit [2-adischer Stabilisierung](COLLATZ_ZWEIADISCHE_HEBUNGEN_RUNDE_22.md).
